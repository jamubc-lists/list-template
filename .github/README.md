# My Lists Template

A starter kit for publishing **awesome lists**: curated, opinionated lists of the best tools, apps and services for one use case. It's built for "I just tested five alternatives to X, so I might as well share what I found."

The layout follows the [awesome manifesto](https://github.com/sindresorhus/awesome/blob/main/awesome.md) and the [submission checklist](https://github.com/sindresorhus/awesome/blob/main/pull_request_template.md) used by [sindresorhus/awesome](https://github.com/sindresorhus/awesome), and it is checked by [awesome-lint](https://github.com/sindresorhus/awesome-lint). A list made from it can be submitted to the main Awesome list once it's 30 days old.

## Quick Start with AI

Copy-paste this to your agent to get started. Fill in the title, then copy the Item block once for each thing you want on the list (the same prompt is in [PROMPT.md](../PROMPT.md)):

````md
# New List

**Title:** ____________
**Description (optional):** ____________

### Item
- **Name:** ____________
- **Link:** ____________
- **Notes:** ____________

---

Turn the list above into an awesome list using the template at https://github.com/jamubc/my-lists-template. Copy the "Item" block once per item; every field except Name is optional.

1. Clone the template and run `scripts/new-list.sh -y -t "<Title>" -d "<Description>"` from it. If no description is given, write a one-sentence, objective description of the topic (not of the list) and use that.
2. In the new list's `readme.md`, replace all the example content with the items:
   - Sort the items into a few sensible categories. Use a single category if there are only a few items. Keep `Contents` in sync with the headings.
   - Write each entry as `- [Name](Link) - Description.`. Base the description on the notes, keep it short and objective, start it uppercase and end it with a period. If an item has no link, find its official page. If you can't find one, ask.
   - Include the Comparison section only if the notes give comparable details for several items. Choose columns that fit the topic, add a final Verdict column for the author's opinions from the notes, and mark the clear favourite, if any, with **My pick.** Otherwise delete the section and its `Contents` link.
   - If the notes say how the items were tested or chosen, say so in one line under the description.
3. Remove the leftover `<!-- -->` hint comments and anything left from the examples.
4. Run `npx awesome-lint` and fix every error.
5. Never invent facts, prices or links. If the notes don't say something, leave it out.
6. Show the final `readme.md` and say where the list was created. Ask the user for feedback, and offer to publish it for them.
````

> You're reading `.github/README.md`, the template's guide. GitHub shows it in place of `readme.md` on this repository. The bootstrap script deletes it, and from then on `readme.md` (the list itself) is the front page.

## Quick Start

Clone this template once, then create a new list whenever you need one:

```sh
git clone https://github.com/jamubc/my-lists-template.git
cd my-lists-template

# Prompts for the title, description, etc. and creates ../awesome-note-apps as a fresh git repo
scripts/new-list.sh -t "Note Apps" -d "Applications for writing and organizing personal notes."

# Or create the GitHub repo, push it and set the awesome topics in the same step (needs the gh CLI)
scripts/new-list.sh -t "Note Apps" -d "Applications for writing and organizing personal notes." --create
```

Other ways to start:

- **GitHub "Use this template" button**: click **Use this template → Create a new repository** at the top of this page and name the new repo `awesome-name-of-list`. Clone it, run `scripts/new-list.sh --in-place`, then commit and push the result. `--in-place` doesn't commit for you.
- **By hand**: copy the files, replace every `{{PLACEHOLDER}}`, move `scripts/workflows/*.yml` to `.github/workflows/`, and delete `.github/README.md`, `PROMPT.md` and `scripts/`.

Run `scripts/new-list.sh --help` to see every option.

## What's Inside

| File | Purpose |
| --- | --- |
| `readme.md` | The list: heading with the Awesome badge, description, Contents, categories, an optional Comparison table, Related, Contributing and Footnotes. |
| `contributing.md` | Contribution guidelines with the entry format. Required by the awesome guidelines. |
| `code-of-conduct.md` | Short code of conduct that adopts the Contributor Covenant. |
| `license` | CC0 1.0. The awesome guidelines strongly recommend it, and they don't accept code licenses like MIT. |
| `scripts/workflows/lint.yml` | Runs `awesome-lint` and checks for leftover placeholders on pushes and pull requests. |
| `scripts/workflows/links.yml` | Checks links on pull requests and weekly, and opens an issue when links break. |
| `.github/ISSUE_TEMPLATE/` | Forms for suggesting an entry and reporting an outdated entry. |
| `.github/pull_request_template.md` | Checklist for contributors. |
| `scripts/new-list.sh` | Bootstrap script. It is template-only and removed from new lists. |
| `PROMPT.md` | Fill-in prompt for creating a list with an AI agent. It is template-only and removed from new lists. |

The workflows live in `scripts/workflows/` so they don't run in the template repo. The bootstrap script copies them into `.github/workflows/` of each new list. If you set up a list by hand, move them there yourself. As a safeguard, they also skip themselves while `.github/README.md` exists.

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
