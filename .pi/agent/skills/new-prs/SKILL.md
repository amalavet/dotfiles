---
name: new-prs
description: Every time you create or modify a PR, please follow these guidlines for title, description etc.
---

# new-prs

- Branch names should all be named with the prefix ale/*
- Implement the template if present at (`.github/pull_request_template.md`)
- High-level, concise. Ask before adding detail.
- Description = context (problem, scope, non-obvious decisions). Not a diff walkthrough. Not a session narrative.
- If creating/modifying a stack of PRs, do not write "this pr is stacked on X" in the description. If one of the PRs in the stack should require a reference, that is fine, but saying "stacked on X" is redundant.
- Whenever you make changes to and/or reference PRs, Commits, Alerts, Websites, etc. the reply should include a clickable link so I can easily access what you've worked on from the reply.
- Do not use jargon. If a technical term is necessary, explain it in plain words the first time you use it.
- Footer: End the description with "_<sub>PR involved assistance from {PROVIDER}:{MODEL}</sub>_" (derive MODEL PROVIDER with `env | rg '^PI_.*(MODEL|PROVIDER)'`).
