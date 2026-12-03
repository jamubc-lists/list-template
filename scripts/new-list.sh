#!/usr/bin/env bash
#
# Bootstrap a new awesome list from this template.
#
#   scripts/new-list.sh                          # asks for everything, creates ../awesome-<slug>
#   scripts/new-list.sh -t "Note Apps" -d "Applications for writing and organizing notes."
#   scripts/new-list.sh -t "Note Apps" --in-place   # turn this checkout into the list
#   scripts/new-list.sh -t "Note Apps" -k "productivity, writing" --create   # also create + push the GitHub repo (needs gh)
#
# Works on Linux and macOS (bash 3.2+, perl, git).

set -euo pipefail

usage() {
	cat <<'USAGE'
Usage: scripts/new-list.sh [options] [target-dir]

Options:
  -t, --title TEXT        List topic in Title Case, without "Awesome" (e.g. "Note Apps")
  -d, --description TEXT  One objective sentence describing the topic (not the list)
  -i, --intro TEXT        Optional extra line under the description (how entries were tested, etc.)
  -k, --topics LIST       Category topics for grouping lists, comma-separated (e.g. "ai, self-hosted").
                          The repo always also gets the topics "awesome" and "awesome-list".
  -o, --owner NAME        GitHub user or organization (default: detected from gh or git)
  -n, --name NAME         Repository name (default: awesome-<title-slug>)
  -c, --contact TEXT      How to reach the maintainer, used in code-of-conduct.md
                          (default: https://github.com/<owner>)
      --in-place          Initialize this checkout instead of copying to a new directory
      --create            Create the GitHub repository with gh, push, and set the topics
  -y, --yes               Don't prompt; use defaults for anything not given
  -h, --help              Show this help

target-dir defaults to ../<name>.
USAGE
}

die() { printf 'error: %s\n' "$*" >&2; exit 1; }

TITLE="" DESCRIPTION="" INTRO="" TOPICS="" OWNER="" NAME="" CONTACT="" TARGET=""
IN_PLACE=0 CREATE=0 YES=0

while [ $# -gt 0 ]; do
	case "$1" in
		-t|--title) TITLE="${2:-}"; shift 2 ;;
		-d|--description) DESCRIPTION="${2:-}"; shift 2 ;;
		-i|--intro) INTRO="${2:-}"; shift 2 ;;
		-k|--topics) TOPICS="${2:-}"; shift 2 ;;
		-o|--owner) OWNER="${2:-}"; shift 2 ;;
		-n|--name) NAME="${2:-}"; shift 2 ;;
		-c|--contact) CONTACT="${2:-}"; shift 2 ;;
		--in-place) IN_PLACE=1; shift ;;
		--create) CREATE=1; shift ;;
		-y|--yes) YES=1; shift ;;
		-h|--help) usage; exit 0 ;;
		-*) usage >&2; die "unknown option: $1" ;;
		*) TARGET="$1"; shift ;;
	esac
done

TEMPLATE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[ -f "$TEMPLATE_DIR/.github/README.md" ] || die ".github/README.md (the template guide) not found; this doesn't look like an uninitialized template"

ask() { # ask VAR "Prompt" "default"
	local var="$1" prompt="$2" default="${3:-}" reply
	if [ -n "${!var}" ] || [ "$YES" -eq 1 ]; then
		[ -n "${!var}" ] || printf -v "$var" '%s' "$default"
		return
	fi
	if [ -n "$default" ]; then
		read -r -p "$prompt [$default]: " reply
	else
		read -r -p "$prompt: " reply
	fi
	printf -v "$var" '%s' "${reply:-$default}"
}

slugify() {
	printf '%s' "$1" | tr '[:upper:]' '[:lower:]' | perl -pe 's/[^a-z0-9]+/-/g; s/^-+|-+$//g'
}

detect_owner() {
	local o=""
	o="$(git -C "$TEMPLATE_DIR" remote get-url origin 2>/dev/null | perl -ne 'print $1 if m{github\.com[:/]([^/]+)/}' || true)"
	if [ -z "$o" ] && command -v gh >/dev/null 2>&1; then
		o="$(gh api user --jq .login 2>/dev/null || true)"
	fi
	printf '%s' "$o"
}

ask TITLE "List topic in Title Case, without \"Awesome\" (e.g. Note Apps)"
[ -n "$TITLE" ] || die "a title is required (-t)"
# Drop a leading "Awesome" and title-case all-lowercase words: "note apps for macOS" -> "Note Apps for macOS".
TITLE="$(printf '%s' "$TITLE" | perl -pe 's/^\s*awesome\s+//i; my $i = 0; s{(\S+)}{ my $w = $1; ($w =~ /^[a-z]+$/ && ($i++ == 0 || $w !~ /^(a|an|and|as|at|but|by|for|in|nor|of|on|or|the|to|vs|with)$/)) ? ucfirst $w : do { $i++; $w } }ge')"

ask DESCRIPTION "One-sentence objective description of the topic" "{{DESCRIPTION}}"
case "$DESCRIPTION" in
	*[.!?]|"{{DESCRIPTION}}") ;;
	*) DESCRIPTION="$DESCRIPTION." ;;
esac

ask INTRO "Optional intro line (enter to skip)" ""
ask TOPICS "Category topics, comma-separated (e.g. ai, self-hosted)" ""
# Normalize to valid GitHub topics: lowercase, letters/digits/hyphens, at most 50 characters, no duplicates.
CATEGORY_TOPICS=()
for t in $(printf '%s' "$TOPICS" | tr ',' ' '); do
	t="$(slugify "$t" | cut -c1-50)"
	case " awesome awesome-list ${CATEGORY_TOPICS[*]:-} " in *" $t "*) continue ;; esac
	[ -n "$t" ] && CATEGORY_TOPICS+=("$t")
done
ALL_TOPICS=(awesome awesome-list ${CATEGORY_TOPICS[@]+"${CATEGORY_TOPICS[@]}"})
TOPIC_FLAGS=""
for t in "${ALL_TOPICS[@]}"; do TOPIC_FLAGS="$TOPIC_FLAGS --add-topic $t"; done
ask OWNER "GitHub owner" "$(detect_owner)"
[ -n "$OWNER" ] || OWNER="{{OWNER}}"
ask NAME "Repository name" "awesome-$(slugify "$TITLE")"
ask CONTACT "Maintainer contact for the code of conduct" "https://github.com/$OWNER"

if [ "$IN_PLACE" -eq 1 ]; then
	DEST="$TEMPLATE_DIR"
else
	DEST="${TARGET:-$TEMPLATE_DIR/../$NAME}"
	[ ! -e "$DEST" ] || die "$DEST already exists"
	mkdir -p "$DEST"
	DEST="$(cd "$DEST" && pwd)"
	# Copy the template's tracked files (falls back to everything but .git outside a git checkout).
	if git -C "$TEMPLATE_DIR" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
		(cd "$TEMPLATE_DIR" && git ls-files -z | xargs -0 -I{} sh -c 'mkdir -p "$1/$(dirname "$2")" && cp -p "$2" "$1/$2"' _ "$DEST" {})
	else
		(cd "$TEMPLATE_DIR" && tar cf - --exclude=.git . | tar xf - -C "$DEST")
	fi
fi

# Install the GitHub Actions workflows (kept outside .github/ in the template), then remove template-only files.
mkdir -p "$DEST/.github/workflows"
cp "$TEMPLATE_DIR"/scripts/workflows/*.yml "$DEST/.github/workflows/"
rm -f "$DEST/.github/README.md" "$DEST/PROMPT.md"
rm -rf "$DEST/scripts" "$DEST/index"

# Fill in placeholders. Values are passed through the environment so any characters are safe.
export P_TITLE="$TITLE" P_DESCRIPTION="$DESCRIPTION" P_INTRO="$INTRO" P_OWNER="$OWNER" \
	P_REPO="$NAME" P_CONTACT="$CONTACT" P_MONTH_YEAR="$(LC_ALL=C date +'%B %Y')"
for f in readme.md contributing.md code-of-conduct.md; do
	[ -f "$DEST/$f" ] || continue
	perl -0pi -e '
		s/^<!-- Optional: why this list exists[^\n]*\n(?=\{\{INTRO\}\})//m;
		s/^\{\{INTRO\}\}\n\n//m unless length $ENV{P_INTRO};
		s/\{\{(TITLE|DESCRIPTION|INTRO|OWNER|REPO|CONTACT|MONTH_YEAR)\}\}/$ENV{"P_$1"}/g;
		s/\{\{MAINTAINER_CONTACT\}\}/$ENV{P_CONTACT}/g;
	' "$DEST/$f"
done

cd "$DEST"
if [ "$IN_PLACE" -eq 0 ]; then
	git init -q -b main 2>/dev/null || { git init -q && git checkout -q -b main; }
	git add -A
	git commit -q -m "Initial commit" || echo "note: could not commit (is git user.name/user.email set?)"
	# awesome-lint needs a GitHub remote that main tracks, even before the repository is published.
	git remote add origin "https://github.com/$OWNER/$NAME.git"
	git config branch.main.remote origin
	git config branch.main.merge refs/heads/main
fi

if [ "$CREATE" -eq 1 ]; then
	command -v gh >/dev/null 2>&1 || die "--create needs the GitHub CLI (gh)"
	[ "$IN_PLACE" -eq 0 ] || die "--create only works when copying to a new directory"
	gh repo create "$OWNER/$NAME" --public \
		--description "$DESCRIPTION" --homepage "https://github.com/$OWNER/$NAME#readme"
	# shellcheck disable=SC2086 # TOPIC_FLAGS is a list of flags
	gh repo edit "$OWNER/$NAME" $TOPIC_FLAGS
	git push -q -u origin main
fi

remaining="$(grep -rnE '\{\{[A-Z_]+\}\}' --include='*.md' . 2>/dev/null || true)"

cat <<DONE

Created "Awesome $TITLE" in $DEST

Next steps:
  1. Replace the example categories and entries in readme.md (keep the Contents section in sync).
  2. Delete the HTML comments you don't need, and the Comparison section if it doesn't fit.
  3. Lint it:  npx awesome-lint
DONE
if [ "$CREATE" -eq 0 ]; then
	cat <<DONE
  4. Publish (the description and topics are what the lists index uses):
       gh repo create $OWNER/$NAME --public --description "$DESCRIPTION" --homepage "https://github.com/$OWNER/$NAME#readme"
       gh repo edit $OWNER/$NAME$TOPIC_FLAGS
       git push -u origin main
DONE
fi
if [ ${#CATEGORY_TOPICS[@]} -eq 0 ]; then
	printf '\nNo category topics given: add some with gh repo edit --add-topic so the index can group this list.\n'
fi
if [ -n "$remaining" ]; then
	printf '\nPlaceholders still to fill in:\n%s\n' "$remaining"
fi
