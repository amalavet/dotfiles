---
name: new-prs
description: Rules for GitHub branches and pull requests (PRs). Covers branch names, the PR template, the title and description, stacked PRs, and the footer. Use when you create a branch, or create or edit a PR.
---

# new-prs

## Branch

- Start each branch name with `ale/`. Example: `ale/fix-login-timeout`.

## Description

- If `.github/pull_request_template.md` exists, fill in that template.
- Keep the description high-level and short. Ask before you add detail.
- Give context only: the problem, the scope, and decisions that are not obvious.
- Do not walk through the diff. Do not tell the story of the session.
- Use plain words. If you must use a technical term, explain it the first time.
- In a stack of PRs, do not write "stacked on X". Reference another PR only when the reader needs it.
- For public OSS PRs, do not mention/link to private repositories/PRs/issues in the description unless I explicity ask
- End the description with this comment: `<!-- PR involved assistance from {PROVIDER}:{MODEL} -->`. Get the values from `PI_PROVIDER` and `PI_MODEL` (`env | rg '^PI_.*(MODEL|PROVIDER)'`).

## Reply

- In your reply to me, link each PR that you create or edit.
