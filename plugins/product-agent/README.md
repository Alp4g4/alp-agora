# product-agent

An agent that turns a functional need into GitHub issues ready for development. It works with you, interactively, in 3 phases, and loads the skill of each phase.

```
agents/product-agent.md                 the agent: product-agent:product-agent
skills/discover-need/SKILL.md           phase 1: grill the need until the problem and the why are clear
skills/find-existing-solution/SKILL.md  phase 2: search the project for an existing feature or workaround
skills/plan-delivery/SKILL.md           phase 3: split into stories and versions v1, v2, ...
skills/write-issues/SKILL.md            end: the issue format, and creating the issues with gh
```

## Phases

1. **Understand the need.** The agent asks why, for facts and examples, until it can write a need summary (who, problem, why it matters, today's workaround, done when, constraints). You confirm it.
2. **Look for what exists.** It searches the docs, the code, and the GitHub issues and PRs, and gives a verdict: covered, workaround, partly covered, already planned, refused before, or nothing.
3. **Plan the delivery.** It splits the need into vertical slices and groups them into versions, v1 being the smallest thing that solves the core problem. You approve the plan.
4. **Write the issues.** It shows every draft, and after your approval creates one issue per story, with the version as a milestone.

## Issue format

```markdown
## Context
## User story
## Acceptance criteria
## Out of scope
## Delivery
## Open questions      only in a status:draft issue
```

Each issue gets one status label: `status:draft` when the agent still has open questions (with the `input_needed` label too), `status:to-validate` when it is complete and waits for your validation. To validate an issue, replace its label with `status:ready`: it is the only status `dev-agent:techlead` splits.

The full format and its rules are in `skills/write-issues/SKILL.md`. The sections match what `dev-agent:senior-dev` reads when it implements an issue.

## Setup

1. Install `gh` and log in with `gh auth login`.
2. Install the plugin:
   ```
   /plugin install product-agent@alp-agora
   ```

## Run it

The agent talks with you, so run it interactively, from the root of the repository the issues are for:

```sh
claude --agent product-agent:product-agent "Accountants need to get their invoices into their accounting tool"
```

It never changes the repository's files, and creates issues only after you approve them.

## Before senior-dev takes an issue

`senior-dev` loads its skills from the issue's labels (`skill:go`, `skill:go-sql`, ...). The product agent stays functional and adds no skill label: add them yourself when an issue is ready for development.
