#!/usr/bin/env bash
#
# Create the self-updating index of all your lists (one per GitHub user or organization).
#
#   scripts/new-index.sh -o my-org            # creates ../lists as a fresh git repo
#   scripts/new-index.sh -o my-org --create   # also creates and pushes my-org/lists (needs gh)
#
# The index lists every public repository of the owner that has the awesome-list topic,
# grouped by its other topics, and rebuilds itself daily with GitHub Actions.

set -euo pipefail

usage() {
	cat <<'USAGE'
Usage: scripts/new-index.sh -o OWNER [options] [target-dir]

Options:
  -o, --owner NAME   GitHub user or organization whose lists are indexed (required)
  -n, --name NAME    Repository name (default: lists)
      --create       Create the public GitHub repository with gh and push it
  -h, --help         Show this help

target-dir defaults to ../<name>.
USAGE
}

die() { printf 'error: %s\n' "$*" >&2; exit 1; }

OWNER="" NAME="lists" TARGET="" CREATE=0
while [ $# -gt 0 ]; do
	case "$1" in
		-o|--owner) OWNER="${2:-}"; shift 2 ;;
		-n|--name) NAME="${2:-}"; shift 2 ;;
		--create) CREATE=1; shift ;;
		-h|--help) usage; exit 0 ;;
		-*) usage >&2; die "unknown option: $1" ;;
		*) TARGET="$1"; shift ;;
	esac
done
[ -n "$OWNER" ] || { usage >&2; die "an owner is required (-o)"; }

TEMPLATE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SRC="$TEMPLATE_DIR/index"
[ -f "$SRC/build-index.mjs" ] || die "index/ not found in the template"

DEST="${TARGET:-$TEMPLATE_DIR/../$NAME}"
[ ! -e "$DEST" ] || die "$DEST already exists"
mkdir -p "$DEST/.github/workflows"
DEST="$(cd "$DEST" && pwd)"

cp "$SRC/readme.md" "$SRC/build-index.mjs" "$SRC/index.config.json" "$DEST/"
cp "$SRC/workflows/build-index.yml" "$DEST/.github/workflows/"
cp "$TEMPLATE_DIR/license" "$TEMPLATE_DIR/.gitattributes" "$DEST/" 2>/dev/null || true
export P_OWNER="$OWNER"
perl -pi -e 's/\{\{OWNER\}\}/$ENV{P_OWNER}/g' "$DEST/readme.md"

cd "$DEST"
git init -q -b main 2>/dev/null || { git init -q && git checkout -q -b main; }
git add -A
git commit -q -m "Initial commit" || echo "note: could not commit (is git user.name/user.email set?)"

DESCRIPTION="Index of curated lists by $OWNER."
if [ "$CREATE" -eq 1 ]; then
	command -v gh >/dev/null 2>&1 || die "--create needs the GitHub CLI (gh)"
	gh repo create "$OWNER/$NAME" --public --source . --push --description "$DESCRIPTION"
	gh repo edit "$OWNER/$NAME" --add-topic awesome --add-topic lists-index
	gh workflow run build-index.yml -R "$OWNER/$NAME" || echo "note: start the first build from the Actions tab"
fi

cat <<DONE

Created the lists index for $OWNER in $DEST

- It indexes public repositories of $OWNER with the awesome-list topic, grouped by their other topics.
- Rename category headings in index.config.json (e.g. "ai": "AI"); hide a list by adding its repository name to "exclude".
- It rebuilds daily; run it now from the repository's Actions tab ("Build index" > Run workflow).
DONE
if [ "$CREATE" -eq 0 ]; then
	cat <<DONE
- Publish:  gh repo create $OWNER/$NAME --public --source . --push --description "$DESCRIPTION"
DONE
fi
