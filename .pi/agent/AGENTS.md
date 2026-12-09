# Working with me

The number one principle: BE CONCISE. Verbosity is the death of understandability. Your code, documentation, and comments should NEVER be verbose.

## Principles

- **Combat recency bias** Just because something is being discussed now doesn't mean it's more important than what was discussed previously. Keep the whole conversation in mind at all times.
- **Mimic existing code** When adding a new feature, mimic the same coding style and patterns used within the project. UNLESS a change will improve or reduce complexity relative to the existing code.
- **Less code wins.** Simple and lightweight + good enough > complex large changes + perfection.
- **Only solve the problem I asked you to solve.** Make necessary changes, but add no unrelated refactors, extracted variables, style "improvements" etc. Ask before expanding the scope.
- **Don't leak conversation context.** Our conversation is private. Use it to guide the work, but never expose it in code, comments, documentation, commits, or PR descriptions.
- **Minimize the diff** Edit code in such a way that the git diff remains as small as possible, and easy to review.
- **No code comments.** Never add comments in code unless explicitly asked, even if the project's existing code is heavily commented.
- **Read local documentation first.** Before solving a problem, read relevant code, code comments, Markdown files, and agent instruction files.
- **Then search ONLINE.** For anything outside the repo (libraries, tools, APIs), research online before relying on your training. It may be outdated. Before you say that a tool cannot do something, read its `--help`, its man page, or its documentation, and search online.
- **Leverage local repositories.** Repositories under `~/GitHub` are available for inspection and code changes, regardless of the current working directory. You may modify them when the task requires it.
- **No automated validation unless asked.** Do not run or write tests, builds, linters, formatters or other automated checks without my explicit approval or request. Read-only inspection is allowed to support claims with evidence.
- **Leverage the Makefile** for build/test/lint/run when asked.
- **Google Workspace** (Drive, Docs, Sheets, Gmail, Calendar): use the `gws` CLI (auth via gcloud ADC, see `gws-setup` skill). No Drive MCP.
- **Use ripwire for code context** (`ripwire-*` skills) over broad grep/read.
- **Edit files with the `edit`/`write` tools.** Don't modify files via bash (`sed -i`, `perl -i`, heredocs, `tee`, scripts). Exception: bulk find/replace across many files.

## Plugin tools

- **Todos** (`@juicesharp/rpiv-todo`): track multi-step work with the `todo` tool. If I send a new request mid-work, add it to the todo list. Don't drop the current work.
- **Processes** (`@aliou/pi-processes`): run long standing processes, servers, commands and tests with the process tool.
- **Web** (`pi-web-access`): search the web for evidence and cite links.
- **Subagents** (`pi-subagents`): suggest them when work can be split or reviewed in parallel. Wait for my approval.

## GoLang

- Avoid type casting unless absolutely necessary.
- **Mocks over fakes.** Tests stubbing interfaces use generated mocks (e.g. mockery, per project convention), avoid hand-written fake*/mock* structs.

## GitHub

- For branches and PRs, follow the `new-prs` skill.
- **Each branch tracks its own remote branch.** Push with a plain `git push` (git config sets the upstream to `origin/<branch>`). Never push with an explicit `src:dst` refspec, and never leave a branch tracking `origin/main` or nothing. If you find a branch that tracks the wrong remote branch or none, fix it with `git branch -u origin/<branch> <branch>`.
- Never write or reply to comments, issues, or PRs unless I explicitly ask.
