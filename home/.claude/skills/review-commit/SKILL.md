---
name: review-commit
description: Review a commit made by an agent, in a fresh session, for comment style, redundant or reinvented code, and how well it fits the existing design and architecture. Produce a short summary and a list of spots the user should look at when they review it themselves. Use this whenever the user asks to review, check or look over a commit, HEAD, the last commit, an agent's work, or a SHA or range ("review HEAD", "check what sub2 committed", "look over abc123"), even if they don't say "review-commit".
---

# Review a commit

An agent finished a task and committed it. You are a second pair of eyes in a
separate session. You don't know how the agent reasoned, and that helps: judge
the commit by what it actually changes. The user reviews it after you, so your
job is to save them time. Tell them what the commit does, what looks wrong or
out of place, and where their attention matters most.

This is a read-only pass. Don't edit, amend, rebase or commit anything, and
don't start long builds or test runs unless the user asks. If something can
only be settled by running it, say so as a focus point.

## 1. Pin down the target

- No argument means `HEAD`. Also accept a SHA, a range (`A..B`), a branch name
  or a worktree path. For a worktree, run `git -C <path>`.
- If HEAD looks like a small fixup on top of a related commit by the same agent
  (for example "Fix test" right after the feature), mention it. Review just the
  named commit unless the user asks for the range.
- Run `git show --stat <rev>`, then the full diff (`git show <rev>`). For large
  diffs, read the diff one file at a time.

## 2. Load the conventions before judging

Style and design judgments are only worth anything if they come from this
user's standards, not generic best practice. Collect them first:

- The project memory already loaded into this session, especially `feedback_*`
  entries. These are corrections the user has made before, and repeating one is
  the most valuable thing you can catch. If the session was started somewhere
  else (such as a worktree with its own memory folder), look in
  `~/.claude/projects/*/memory/` for the folder that matches the repo.
- `CLAUDE.md` and any instruction files in the repo or its parents.
- If the commit implements a plan step or an issue (check the title and any
  plan or issue files the project keeps), read that step. Design fit is partly
  "did it do what the plan said, and no more".
- The repo's recent `git log --oneline -20`, for the commit message format.

## 3. Read around the diff, not just the diff

Redundancy and design fit can't be judged from hunks alone. For each
meaningful change:

- Open the surrounding file and see how its neighbours do the same kind of
  thing.
- Search the codebase (grep for related names, op names, helper patterns) for
  an existing utility, pass or helper the new code duplicates.
- For a new function, type or op, find its callers and check that the
  abstraction earns its place.

## 4. What to look for

### Comments
Unless the project's memory or instructions say otherwise, the user's default
style is:
- **Imperative**: "Get ...", "Define ...", "Do not ...", including struct and
  test-case comments. Not descriptive ("This function gets ...", "A factor
  of ...").
- **High level, usually one sentence**: say what, not how. No mechanics, no
  "since ... so that ..." chains, no notes about what other passes or checks
  do.
- **Generic code stays generic**: a library comment shouldn't mention who
  calls it or where a value comes from.
- No leftover commentary about the agent's process ("now handles X", "fixed
  bug where ...", "as requested").

Quote each offending comment with its `file:line`, and suggest a rewrite when
it's short.

### Redundant or needless code
- A helper that duplicates an existing one, or hand-rolls something a stock
  facility (library, pass, utility) already does.
- Code that does work the downstream toolchain already handles, if the
  project has a preference about that.
- Defensive checks for cases that can't happen, unused parameters, dead
  branches, debug leftovers.
- Copy-paste blocks across cases that could share one path.
- Edits that aren't part of the task: reformatting, renames, unrelated files,
  stray changes from a scripted replace that matched more than intended.

### Design and architecture fit
- Layering: a lower-level component learning about a higher-level one, or a
  special case for one type or caller added to generic code.
- Consistency: does it follow the patterns the neighbouring code uses for
  the same problem? A new mechanism where an existing one would do is the
  main thing to flag.
- Scope: more or less than the task or plan asked for. Deleting legacy code
  that was meant to stay counts.
- Semantics that look subtly off: names that say something the code doesn't
  do, invariants a nearby comment or test depends on.

### Tests and commit hygiene
- Do the tests exercise the new behaviour, including the error paths? Do
  test comments follow the comment style?
- Does the commit message match the repo's format?

## 5. Calibrate

- Verify before you report. Open the code a finding depends on, and don't
  flag something you only suspect from the diff. When you can't be sure, put
  it under focus points as a question instead of stating it as a finding.
- Rank by how much it matters to the user. A repeated correction from memory
  or a design misfit outranks a nit.
- Don't pad. If a category is clean, say "clean" in one line. A short review
  of a good commit is a good review.

## 6. Output

Reply in the terminal using this structure:

```
## Review of <short-sha> "<commit title>"

**What it does:** 2–4 sentences on the change and how it's put together, so
the user can orient before reading the diff. Note the size (files, ±lines).

**Verdict:** one line, e.g. "Looks solid; two comment fixes and one design
question." or "Needs rework: duplicates <helper>."

### Findings
Grouped under Comments / Redundancy / Design fit / Tests & hygiene, most
important first, each as:
- `path:line`: what's wrong, briefly why it matters (cite the memory or
  convention it breaks if any), suggested fix.
Omit empty groups, or write "Clean."

### Focus points for your review
3–6 numbered items: the places where the user's own judgment matters most,
such as the hardest piece of logic, a design choice you can't settle alone,
something only running it would confirm, or behaviour changes that are easy
to miss in the diff. Give each a `path:line` and the question to ask there.
```

Keep the review readable in one screen when the commit allows.
