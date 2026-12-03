# My Lists Template

A starter kit for publishing **awesome lists**: curated, opinionated lists of the best tools, apps and services for one use case. It's built for "I just tested five alternatives to X, so I might as well share what I found."

The layout follows the [awesome manifesto](https://github.com/sindresorhus/awesome/blob/main/awesome.md) and the [submission checklist](https://github.com/sindresorhus/awesome/blob/main/pull_request_template.md) used by [sindresorhus/awesome](https://github.com/sindresorhus/awesome), and it is checked by [awesome-lint](https://github.com/sindresorhus/awesome-lint). A list made from it can be submitted to the main Awesome list once it's 30 days old.

## Quick Start with AI

Copy-paste this to your agent to get started:

```text
Help me make an awesome list with the template at https://github.com/jamubc-lists/list-template: read its PROMPT.md, give me the fill-in part above the divider to complete, then follow the instructions below it.
```

> You're reading `.github/README.md`, the template's guide. GitHub shows it in place of `readme.md` on this repository. The bootstrap script deletes it, and from then on `readme.md` (the list itself) is the front page.

## Quick Start

Clone this template once, then create a new list whenever you need one:

```sh
git clone https://github.com/jamubc-lists/list-template.git
cd list-template

# Prompts for the title, description, etc. and creates ../awesome-note-apps as a fresh git repo
scripts/new-list.sh -t "Note Apps" -d "Applications for writing and organizing personal notes."

# Or also file it under category topics, create the GitHub repo and push it (needs the gh CLI)
scripts/new-list.sh -t "Note Apps" -d "Applications for writing and organizing personal notes." -k "productivity, writing" --create
```

Other ways to start:

- **GitHub "Use this template" button**: click **Use this template → Create a new repository** at the top of this page and name the new repo `awesome-name-of-list`. Clone it, run `scripts/new-list.sh --in-place`, then commit and push the result. `--in-place` doesn't commit for you.
- **By hand**: copy the files, replace every `{{PLACEHOLDER}}`, move `scripts/workflows/*.yml` to `.github/workflows/`, and delete `.github/README.md`, `PROMPT.md`, `scripts/` and `index/`.

Run `scripts/new-list.sh --help` to see every option.

## What's Inside

| File | Purpose |
| --- | --- |
| `readme.md` | The list: heading with the Awesome badge, description, Contents, categories, an optional Comparison table, an optional Related section, Contributing and Footnotes. |
| `contributing.md` | Contribution guidelines with the entry format. Required by the awesome guidelines. |
| `code-of-conduct.md` | Short code of conduct that adopts the Contributor Covenant. |
| `license` | CC0 1.0. The awesome guidelines strongly recommend it, and they don't accept code licenses like MIT. |
| `scripts/workflows/lint.yml` | Runs `awesome-lint` and checks for leftover placeholders on pushes and pull requests. |
| `scripts/workflows/links.yml` | Checks links on pull requests and weekly, and opens an issue when links break. |
| `.github/ISSUE_TEMPLATE/` | Forms for suggesting an entry and reporting an outdated entry. |
| `.github/pull_request_template.md` | Checklist for contributors. |
| `scripts/new-list.sh` | Bootstrap script for a new list. It is template-only and removed from new lists. |
| `scripts/new-index.sh`, `index/` | Bootstrap script and files for the self-updating index of all your lists. See [Organizing Many Lists](#organizing-many-lists). Template-only. |
| `PROMPT.md` | Fill-in prompt for creating a list with an AI agent. It is template-only and removed from new lists. |

The workflows live in `scripts/workflows/` so they don't run in the template repo. The bootstrap script copies them into `.github/workflows/` of each new list. If you set up a list by hand, move them there yourself. As a safeguard, they also skip themselves while `.github/README.md` exists.

## Organizing Many Lists

Each list is its own repository, named `awesome-<topic>`, and lists are grouped with **GitHub topics**, not folders. Keeping them all under one GitHub user or organization (a dedicated organization works well) lets one index cover them.

**Topics are set automatically.** `scripts/new-list.sh -k "ai, chatbots" --create` gives the repository the topics `awesome`, `awesome-list`, `ai` and `chatbots`, and sets its description to the list's description. Without `--create`, the script prints the exact `gh` commands that do the same. The lint workflow warns if a published list is missing its description, the `awesome-list` topic or a category topic.

- `awesome-list` marks the repository as a list.
- Every other topic except `awesome` is a **category**. Use one for a tidy index; a list with several category topics appears in several sections.
- To re-file a list, change its topics on GitHub. No files move.

**The index builds itself.** Run this once per user or organization:

```sh
scripts/new-index.sh -o your-org --create
```

That creates `your-org/lists`, whose readme is generated every day by a GitHub Action:

- Each public `awesome-list` repository appears as `- [Awesome Name](link#readme) - Description.`, with the name taken from the list's own heading and the description from the repository.
- Lists are grouped into one section per category topic, alphabetically, with `Other` (no category topic) and `Archived` (archived repositories) at the end.
- Forks, template repositories, private repositories and the index itself are skipped.
- `index.config.json` renames headings (`"ai": "AI"`) and hides lists (`"exclude": ["awesome-old-list"]`).
- Everything in the index readme outside the `<!-- index:start -->` and `<!-- index:end -->` markers is yours to edit.
- `node build-index.mjs --recent --readme <file>` writes one list, most recently pushed first, into the markers of another readme. The organization profile (`<owner>/.github`, `profile/README.md`) can use it from an hourly workflow to show the newest lists on the organization page.

Because every list is created the same way, every entry in the index has the same shape, with no extra work.

## Placeholders

| Placeholder | Example | Used in |
| --- | --- | --- |
| `{{TITLE}}` | `Note Apps` (Title Case; the heading becomes `Awesome Note Apps`) | readme, contributing |
| `{{DESCRIPTION}}` | `Applications for writing and organizing personal notes.` | readme, contributing |
| `{{INTRO}}` | `Every entry was used daily for at least a week.` (optional) | readme |
| `{{OWNER}}` / `{{REPO}}` | `your-user` / `awesome-note-apps` | contributing, code of conduct |
| `{{MAINTAINER_CONTACT}}` | `https://github.com/your-user` or an email address | code of conduct |
| `{{MONTH_YEAR}}` | `December 2026` (filled in automatically) | readme footnotes |

## Writing a Good List

These are the rules that awesome-lint and the Awesome reviewers check, distilled.

**Repository**

- Name it `awesome-name-of-list`, lowercase, and use `main` as the default branch.
- Add the topics `awesome` and `awesome-list`, plus one or two about the subject.
- Use the repository description to describe the topic (`Applications for writing and organizing personal notes.`), not the list.

**Top of the readme**

- Heading: `# Awesome Name of List` in Title Case, with the badge right after it. Don't change the badge.
- Then one objective sentence about the *topic*, not the list. Write `Mobile operating system for Apple phones and tablets.`, not `A curated list of iOS resources.`
- No "inspired by" line (the badge covers it) and no CI badges.
- A logo is optional. If you add one, don't repeat "Awesome X" in both the heading and the logo.

**Contents**

- Call it exactly `Contents`, not `Table of Contents`, and make it the first section.
- Use at most one level of nesting.
- Never list `Contributing` or `Footnotes` in it.

**Entries**

```md
- [Name](https://link) - Description that starts uppercase and ends with a period.
```

- Use the project's own spelling and casing (`Node.js`, `GitHub`, `macOS`).
- Keep descriptions objective and short. Don't repeat the name, and leave out "the best" and marketing copy.
- Add new entries at the bottom of their category, or order by recommendation and say so in the intro. Be consistent.
- Only list things you'd recommend. If you must mention abandoned or deprecated items, mark them clearly or move them to a separate file.
- When you link to another awesome list, end the URL with `#readme`.

**Formatting**

- Don't hard-wrap lines.
- Use `-` for list markers, and no trailing whitespace or trailing slashes in URLs where they aren't needed.
- Don't put a license section in the readme. The `license` file is enough.

## Tips for "I Tested the Alternatives" Lists

- **Comparison table.** The optional `## Comparison` section is the place for what the entry format can't hold: pricing, open source, platforms, and your verdict. Keep extra markers (emoji, tags) out of the bullet entries. awesome-lint expects each description to end with a period, and trailing tags break that.
- **Say how you tested.** Put it in the `{{INTRO}}` line or in Footnotes, for example "used for two weeks on macOS and Android".
- **Date it.** Footnotes records when entries were last reviewed. Update it when you revisit the list.
- **Keep the scope narrow.** One use case per list. Link neighbouring lists under `## Related`.

## Submitting to Awesome

When the list is at least 30 days old and has enough good entries:

1. Run `npx awesome-lint` with no errors.
2. Read the [submission checklist](https://github.com/sindresorhus/awesome/blob/main/pull_request_template.md) and [create-list.md](https://github.com/sindresorhus/awesome/blob/main/create-list.md).
3. Review at least four other open pull requests there with real comments, as the checklist requires.
4. Open a pull request titled `Add Name of List` that adds your list at the bottom of the right category in the main Awesome readme.

## License

The template is released under [CC0 1.0](../license), and lists made from it start with the same license.
