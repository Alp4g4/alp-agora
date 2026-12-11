# dev-agent: techlead and senior-dev

Two agents that take a validated functional issue to a pull request ready to merge. `techlead` splits the issue into technical sub-issues; `senior-dev` implements each sub-issue as a pull request.

## techlead

Takes a functional issue (the format of `product-agent:write-issues`: Context, User story, Acceptance criteria, Out of scope), explores the code, loads the skills of the stack, designs the solution, and creates ordered sub-issues under it. Each sub-issue is one pull request for `senior-dev`, with Context, Acceptance criteria, Technical notes, Out of scope, Depends on, and the skill labels (`skill:go`, `skill:go-sql`, `skill:go-ssr`, `skill:ui-ux-design`) `senior-dev` loads its skills from. Every sub-issue is created with `status:to-validate`: review each spec and move it to `status:ready` when you approve it: `senior-dev` only implements `status:ready` sub-issues. It ends with a comment on the issue summarizing the plan.

```sh
claude -p --agent dev-agent:techlead "split https://github.com/org/repo/issues/12"
```

It only splits issues labelled `status:ready`, the label you set once you have validated a functional issue; on any other issue it comments and stops. It never edits files, commits or opens pull requests. If the issue is unclear, already split, or too big, it comments on it, adds the `input-needed` label, and stops. Read the sub-issues before giving them to `senior-dev`: close or edit any you disagree with. Its permissions in the target repo's `.claude/settings.json`: `Bash(gh issue view:*)`, `Bash(gh issue create:*)`, `Bash(gh issue comment:*)`, `Bash(gh issue edit:*)`, `Bash(gh label:*)`, `Bash(gh repo view:*)`, `Bash(gh api:*)`.

## senior-dev

Takes a technical sub-issue written by `techlead` and validated by you (`status:ready`), implements it, verifies it, opens a pull request, and handles the review rounds until you approve. It never merges.

```sh
claude -p --agent dev-agent:senior-dev "implement https://github.com/org/repo/issues/13"
claude -p --agent dev-agent:senior-dev "review https://github.com/org/repo/pull/21"
```

### What runs where

You prepare the repository: the right clone, up to date, checked out on a branch whose name contains the issue number (`13-invoices-export`, `feat/13`). For a review, check out the PR's branch.

The agent then does the rest:

- **implement**: checks the issue is open, labelled `status:ready`, and a sub-issue (it reads the parent story for the why), checks every issue in its `Depends on` is closed, loads `clean-coder` and the skills of its `skill:` labels, follows the Technical notes, covers each acceptance criterion with a test, runs the definition of done, commits `#13: <summary>`, opens a PR with `Closes #13` and `Part of #<parent>`, and moves the issue from `status:in-progress` to `status:in-review`.
- **review**: reads every comment of the PR, applies it or pushes back with a reason, verifies again, pushes one new commit per round (`#13: address review (round N)`), replies to each inline comment, and moves the issue back to `status:in-review`.

When it needs you (an unclear spec, a dependency still open, Technical notes that contradict the code, a wrong branch), it comments on the issue, adds `input-needed`, and stops. On an issue not labelled `status:ready`, it comments and stops without adding a label. It never clones, switches branches or rebases.

## Files

```
agents/techlead.md       the agent: dev-agent:techlead
agents/senior-dev.md     the agent: dev-agent:senior-dev
hooks/hooks.json         registers the guard on every Bash call
hooks/guard-bash.sh      inside techlead and senior-dev only: blocks push to main/master, plain --force, gh pr merge
```

## One-time setup

1. Install the tools: `gh` (logged in with `gh auth login`), `jq`, `git`, and your stack toolchains.
2. **Install the plugins**: `dev-agent`, `clean-coder` (both agents load it), and the plugins of your stack (`go`, and `web-design` for `skill:ui-ux-design`):
   ```
   /plugin install dev-agent@alp-agora
   /plugin install clean-coder@alp-agora
   /plugin install go@alp-agora
   ```
3. **Create the labels** on each target repo once, with the `factory:sync-labels` skill. The agents move issues through `status:*` labels and expect them to exist.
4. On GitHub, enable **branch protection** on `main`: require a PR and an approval. The hook is only a guardrail.
5. Add a `CLAUDE.md` to each target repo saying how to run, test and lint it, plus any project-specific conventions.
6. Add the agents' permissions to each target repo's `.claude/settings.json`. They run non-interactively, so nobody can accept a permission prompt: a tool call that isn't allowed is denied. Start from the commands they run, and add your stack's toolchain:
   ```json
   {
     "permissions": {
       "allow": [
         "Edit", "Write",
         "Bash(git remote get-url:*)", "Bash(git branch --show-current)", "Bash(git fetch:*)",
         "Bash(git status:*)", "Bash(git log:*)", "Bash(git diff:*)",
         "Bash(git add:*)", "Bash(git commit:*)", "Bash(git push:*)",
         "Bash(gh repo view:*)", "Bash(gh issue view:*)", "Bash(gh issue create:*)",
         "Bash(gh issue edit:*)", "Bash(gh issue comment:*)", "Bash(gh label:*)",
         "Bash(gh pr view:*)", "Bash(gh pr create:*)", "Bash(gh api:*)",
         "Bash(make check)",
         "Bash(go test:*)", "Bash(go build:*)", "Bash(go vet:*)"
       ]
     }
   }
   ```
   The guard hook still blocks pushing to `main`/`master`, plain force-push and `gh pr merge`, even when `git push` and `gh` are allowed.

## Tuning as trust grows

- When a run stops because a command was denied, add that command to the repo's `.claude/settings.json` (setup step 6). A `permissionMode` or tools list in the agent's frontmatter would not replace it: plugin agents ignore `permissionMode`.
- Track the number of review rounds per PR. That's your quality metric.
