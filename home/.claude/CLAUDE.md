# Style

## Comments
- Write every comment as an imperative statement: "Define ...", "Multiply ...", "Do not ...", "Leave ...". Never descriptive ("A factor of ...", "X is multiplied once.").
- Keep comments to one concise sentence saying what the code does. Leave out mechanics, "since ..."/"so that ..." chains, and the behaviour of other components; they go stale and bury the point.
- In generic code (libraries other projects build on), do not mention where a value comes from or who uses it. Describe what the code does or requires, and put caller-specific notes at the caller.
- Check every new comment against these rules before committing.

## Commits
- Write the commit message as one imperative title line with no body. Explanations go in notes or plan files, not commit bodies.
- Start the title with a verb that names what the commit does to the code: "Add", "Fix", "Refactor", "Remove", "Update", "Consolidate", and so on. Do not start it with the behaviour the code gains ("Fold ...", "Return ...", "Cache ...").
- Start a bug fix's title with "Fix ...", naming the bug rather than describing the new mechanism.
- Match the repo's existing title format (check `git log`).

## Scripted edits
- When editing with sed/python replacements, assert the old string occurs exactly once, or anchor the match to its enclosing definition.
