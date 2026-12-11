---
name: write-issues
description: The format of a product issue on GitHub (Context, User story, Acceptance criteria in Given/When/Then, Out of scope, Delivery with version and dependencies, Open questions) with a status label (status:draft when questions remain, status:to-validate when complete and waiting for human validation) and how to create the issues of an approved delivery plan with gh - drafts shown first, versions as milestones, dependencies linked, created only after approval. Use when writing a user story, a feature request or a product issue on GitHub, or when turning a delivery plan into issues.
---

# Write the issues

One issue per story of the approved plan. The issue is what the developer works from: it must be understandable without the conversation that produced it.

## Format

**Title**: what the user can do, starting with the user: `Accountant exports a month of invoices as CSV`. No version or prefix in the title: the version is the milestone.

**Body**, with exactly these sections, in this order:

```markdown
## Context

<Who has the problem, what the problem is today, why it matters, and today's workaround,
from the need summary. Say what already exists in the project and should be reused
(find-existing-solution). 2 to 5 sentences.>

## User story

As a <role>, I want <capability>, so that <benefit>.

## Acceptance criteria

- [ ] Given <a situation>, when <the user does something>, then <the observable result>.
- [ ] Given ..., when ..., then ...

## Out of scope

- <What this story does not do, and in which version it comes if planned: "Credit notes (v2, #<number>)".>

## Delivery

- **Version:** v1
- **Depends on:** #<number>, or none

## Open questions

- [ ] <Only in a `status:draft` issue: each question still to answer, and who can answer it.>
```

## Labels

Every issue gets the `type:story` label, which marks it as a functional story, and exactly one status label, which tells the human what to do with it:

| Label | When | What the human does |
|---|---|---|
| `status:draft` | You still have questions: an answer the human did not know, an "unknown" in the need summary, a criterion you could not make precise | Answers the Open questions, completes the issue, then moves it to `status:to-validate` |
| `status:to-validate` | You have no open question: the issue is complete | Reviews it, and replaces the label with `status:ready` to send it to development (`dev-agent:techlead` only takes `status:ready` issues) |

A `status:to-validate` issue has no Open questions section. A `status:draft` issue always has one, with at least one question.

**A `status:draft` issue also gets the `input-needed` label**, the label every agent of this marketplace uses when it waits for an answer from the human. The human removes it once the Open questions are answered.

## Rules of each section

- **Context**: the why, in facts and numbers. A developer who reads only this knows why the story matters.
- **User story**: one role, one capability, one benefit. The benefit is the user's, not the system's ("so that I can close the month in minutes", not "so that the data is exported").
- **Acceptance criteria**: 2 to 6 per story. Each one is observable by a user or a test: no "fast", "easy", "user-friendly" without a number or a fact. They cover the main case and the errors that matter. They say what happens, never how it is coded. More than 6 means the story is too big: go back to `plan-delivery`.
- **Out of scope**: at least one item. It lists what a reader could expect but will not get, especially what was moved to a later version. This is what stops a story from growing.
- **Delivery**: the version, and the issues that must be done first.

## Create the issues

1. **Show every draft** (title and body) to the human, and wait for their approval. Change them as asked.
2. **Create a milestone per version** if it does not exist (`v1`, `v2`, ...):
   ```sh
   gh api repos/{owner}/{repo}/milestones --jq '.[].title'
   gh api repos/{owner}/{repo}/milestones -f title="v1"
   ```
3. **Create the labels** if they do not exist (the same names, colors and descriptions as the `factory:sync-labels` list):
   ```sh
   gh label list --json name --jq '.[].name'
   gh label create "type:story" --color 5319E7 --description "A product story: what is needed and why"
   gh label create "status:draft" --color CFD3D7 --description "Being defined or written"
   gh label create "status:to-validate" --color FBCA04 --description "Waiting for human approval"
   gh label create "input-needed" --color D93F0B --description "Blocked, waiting for a human answer"
   ```
4. **Create the issues in the plan's order**, so a dependency exists before the issue that depends on it. Write each body to a temporary file, then:
   ```sh
   gh issue create --title "<title>" --body-file <file> --milestone "v1" --label "type:story" --label "status:to-validate"
   ```
   When the issue has open questions, use `--label "status:draft" --label "input-needed"` instead of `status:to-validate`.
   Replace `#<number>` placeholders in Depends on and Out of scope with the numbers of the issues just created.
5. **Finish with the list**: version, status label, title and URL of every issue created, and the open questions of the drafts.

Never create an issue the human has not approved, and never edit or close existing issues.
