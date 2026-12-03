# New List

**Title:** ____________
**Description (optional):** ____________

### Item
- **Name:** ____________
- **Link:** ____________
- **Notes:** ____________

---

Turn the list above into an awesome list using the template at https://github.com/jamubc-lists/list-template. Copy the "Item" block once per item; every field except Name is optional.

1. Clone the template, or `git pull` an existing clone of it. If the user keeps repositories in one folder per owner, use the `jamubc-lists` folder (create it next to the other owner folders if it is missing); otherwise use the current directory. Then run `scripts/new-list.sh -y -t "<Title>" -d "<Description>" -k "<category>"` from it. If no description is given, write a one-sentence, objective description of the topic (not of the list) and use that. For the category, choose one short, broad, lowercase GitHub topic for the subject (such as `ai`, `self-hosted`, `productivity` or `dev-tools`), reusing a category from the index at https://github.com/jamubc-lists/lists when one fits.
2. In the new list's `readme.md`, replace all the example content with the items:
   - Sort the items into a few sensible categories. Use a single category if there are only a few items. Keep `Contents` in sync with the headings.
   - Write each entry as `- [Name](Link) - Description.`. Base the description on the notes, keep it short and objective, start it uppercase and end it with a period. If an item has no link, find its official page. If you can't find one, ask.
   - Include the Comparison section only if the notes give comparable details for several items. Write names in the table as plain text, since each entry is already linked above. Choose columns that fit the topic, add a final Verdict column for the author's opinions from the notes, and mark the clear favourite, if any, with **My pick.** Otherwise delete the section and its `Contents` link.
   - Include the Related section only for lists or resources the notes name that sit just outside this list's topic. Otherwise delete the section and its `Contents` link.
   - If the notes say how the items were tested or chosen, say so in one line under the description.
3. Remove the leftover `<!-- -->` hint comments and anything left from the examples.
4. Run `npx awesome-lint` in the new list and fix every error, then commit `readme.md`.
5. Never invent facts, prices or links. If the notes don't say something, leave it out.
6. Show the final `readme.md` and say where the list was created. Ask the user for feedback, and offer to publish it for them. To publish, use the `gh` commands the script printed, so the repository gets its description and topics. Then update the index and the organization page: for `build-index.yml -R jamubc-lists/lists` and for `build-profile.yml -R jamubc-lists/.github`, run `gh workflow enable` (GitHub pauses schedules in quiet repositories) and then `gh workflow run`. Wait for both with `gh run watch`, and check that the list appears in https://github.com/jamubc-lists/lists and at the top of https://github.com/jamubc-lists.
