# dev-agent: techlead and senior-dev

Two agents that take a functional issue to merged-ready code. `techlead` splits the issue into technical sub-issues; `senior-dev` implements each sub-issue as a pull request.

## techlead

Takes a functional issue (the format of `product-agent:write-issues`: Context, User story, Acceptance criteria, Out of scope), explores the code, loads the skills of the stack, designs the solution, and creates ordered sub-issues under it. Each sub-issue is one pull request for `senior-dev`, with Context, Acceptance criteria, Technical notes, Out of scope, Depends on, and the skill labels (`skill:go`, `skill:go-sql`, `skill:go-ssr`, `skill:ui-ux-design`) `senior-dev` loads its skills from. Every sub-issue is created with `status:to-validate`: review each spec and move it to `status:ready` when you approve it: `senior-dev` only implements `status:ready` sub-issues. It ends with a comment on the issue summarizing the plan.

```sh
claude -p --agent dev-agent:techlead "split https://github.com/org/repo/issues/12"
```

It only splits issues labelled `status:ready`, the label you set once you have validated a functional issue; on any other issue it comments and stops. It never edits files, commits or opens pull requests. If the issue is unclear, already split, or too big, it comments on it, adds the `input-needed` label, and stops. Read the sub-issues before giving them to `senior-dev`: close or edit any you disagree with. Its permissions in the target repo's `.claude/settings.json`: `Bash(gh issue view:*)`, `Bash(gh issue create:*)`, `Bash(gh issue comment:*)`, `Bash(gh issue edit:*)`, `Bash(gh label:*)`, `Bash(gh repo view:*)`, `Bash(gh api:*)`.

## senior-dev

An agent that takes a tech spec, implements it, verifies it, opens a PR and handles review rounds until you approve. It never merges.

```
agents/senior-dev.md     the agent: dev-agent:senior-dev
hooks/hooks.json         registers the guard on every Bash call
hooks/guard-bash.sh      inside senior-dev only: blocks push to main/master, plain --force, gh pr merge
(validate-tech-spec.sh    comes from the specs plugin: format checker + format doc and example, --help)
```

## What runs where

You prepare the repository: the right clone, up to date, checked out on the tech spec's branch. The branch name must contain the tech spec's `id` (`fnd-111`, `feat/FND-111-healthz`).

The agent then does the rest, in order: validates the tech spec with `validate-tech-spec.sh` and reads its metadata (`id`, `project_name`, `url`, `base`, `stack`, `type`, `story`, `depends_on`), checks that `origin` is the spec's `url` and that the current branch contains its `id`, reads the whole file, and does the work. If the spec is invalid or the repository or branch is wrong, it stops and tells you. It never clones, switches branches or rebases.

## One-time setup

1. Install the tools you need: `gh` (logged in with `gh auth login`), `jq`, `git`, and your stack toolchains.
2. **Install the plugin at user scope**, so the agent is available in every repo. The agent works *inside the target repo*, so that the repo's `CLAUDE.md` loads and the checks run on the right code:
   ```
   /plugin install dev-agent --marketplace Alp4g4/alp-agora
   ```
   Install the `specs` plugin too: it holds the tech spec format and its validator (`validate-tech-spec.sh`), which the agent calls.
   ```
   /plugin install specs --marketplace Alp4g4/alp-agora
   ```
   Install the plugins of the stack too (`go`, and `web-design` for `go-ssr`): the agent loads their skills in Step 2.
3. On GitHub, enable **branch protection** on `main`: require a PR and an approval. The hooks are only a guardrail.
4. Add a `CLAUDE.md` to each target repo saying how to run, test and lint it, plus any project-specific conventions.
5. Add the agent's permissions to each target repo's `.claude/settings.json`. The agent runs non-interactively, so nobody can accept a permission prompt: a tool call that isn't allowed is denied. Start from the commands the agent runs, and add your stack's toolchain:
   ```json
   {
     "permissions": {
       "allow": [
         "Edit", "Write",
         "Bash(validate-tech-spec.sh:*)",
         "Bash(git remote get-url:*)", "Bash(git branch --show-current)",
         "Bash(git status:*)", "Bash(git log:*)", "Bash(git diff:*)",
         "Bash(git add:*)", "Bash(git commit:*)", "Bash(git push:*)",
         "Bash(gh repo view:*)", "Bash(gh pr view:*)", "Bash(gh pr create:*)", "Bash(gh api:*)",
         "Bash(make check)",
         "Bash(go test:*)", "Bash(go build:*)", "Bash(go vet:*)"
       ]
     }
   }
   ```
   The guard hook still blocks pushing to `main`/`master`, plain force-push and `gh pr merge`, even when `git push` and `gh` are allowed.

## Run it

The agent runs without you, in non-interactive mode. From the root of the target repo, on the tech spec's branch:

```sh
claude -p --agent dev-agent:senior-dev --output-format json "implement tech-specs/FND-111.md"
claude -p --agent dev-agent:senior-dev --output-format json "review https://github.com/org/repo/pull/12"   # on the PR's branch
```

Every run ends with one JSON object as the agent's final message (the `result` field of the JSON output, next to `session_id`):

```json
{"status": "need_inputs", "mode": "implement", "id": "FND-111",
 "summary": "Plan written in PLAN.md: ...", "questions": ["Do you approve the plan in PLAN.md?"],
 "plan": "PLAN.md", "pr_url": null, "error": null}
```

| `status`      | Meaning | What you do |
|---------------|---------|-------------|
| `succeeded`   | PR opened (implement) or review round pushed (review): `pr_url` | review the PR |
| `need_inputs` | the agent needs an answer: invalid or unclear tech spec, dependency not merged, plan approval: `questions` | answer by resuming the session |
| `failed`      | the agent can't do the job: wrong repository or branch, missing plugin or skill, stuck: `error` | fix the cause, run it again |

To answer a `need_inputs`, resume the same session:

```sh
claude -p --agent dev-agent:senior-dev --output-format json --resume <session_id> "Plan approved."
```

Tech specs live in the `tech-specs/` folder of each project. Format, the purpose of each field, and an example: `validate-tech-spec.sh --help`. To check a tech spec by hand: `validate-tech-spec.sh tech-specs/FND-111.md`.

The agent never commits `PLAN.md` (where it writes its plan) or anything in `tech-specs/`. Adding `PLAN.md` to the repo's `.gitignore` or `.git/info/exclude` keeps it out of `git status` too.

## Tuning as trust grows

- Remove the "Plan approval" paragraph in `senior-dev.md` to let it run end to end.
- When a run ends in `failed` because a command was denied, add that command to the repo's `.claude/settings.json` (setup step 5). A `permissionMode` or tools list in the agent's frontmatter would not replace it: plugin agents ignore `permissionMode`.
- Track the number of review rounds per PR. That's your quality metric.
