# Contribution Guidelines

Thanks for helping improve **Awesome {{TITLE}}**! Please follow these guidelines so the list stays useful and consistent.

## What Belongs Here

- Only things that fit the scope in the [readme](readme.md#readme): {{DESCRIPTION}}
- Only things you would actually recommend. This is a curated list, not a list of everything.
- No unmaintained, archived or deprecated projects, unless they are clearly marked as such.
- No duplicates. Search the list (and the closed pull requests) before suggesting something.

## Adding an Entry

1. Use one pull request per entry.
2. Add the entry at the **bottom** of the most relevant category.
3. Use this format:

   ```md
   - [Name](https://link-to-project) - Short description that ends with a period.
   ```

   - The link title is the project's own name, spelled the way the project spells it (`Node.js`, not `NodeJS`).
   - The description starts with an uppercase letter, is objective (no "the best", no marketing copy), does not repeat the name, and ends with a period.
   - Link to the project's main page. Avoid tracking parameters and referral links.
4. If the list has a [Comparison](readme.md#comparison) table, you can add a row for the entry too.
5. Use a pull request title like `Add Name`.
6. Check your spelling and grammar, and remove trailing whitespace.

## Updating or Removing an Entry

Open a pull request (or an [issue](https://github.com/{{OWNER}}/{{REPO}}/issues/new/choose)) that explains why: the project moved, changed pricing, was abandoned, or a better alternative exists.

## Linting

Every pull request is checked with [awesome-lint](https://github.com/sindresorhus/awesome-lint). You can run it locally before you push:

```sh
npx awesome-lint
```

## Code of Conduct

By contributing you agree to follow the [Code of Conduct](code-of-conduct.md).
