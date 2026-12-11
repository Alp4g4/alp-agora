---
name: find-existing-solution
description: How to search a project for what already answers a functional need before planning new work - existing features, configuration, data already available, open or closed GitHub issues and pull requests on the same subject - and how to report it (covered, partly covered, workaround, nothing). Use after the need is understood and before planning a delivery, or whenever someone asks whether a project already does something.
---

# Find an existing solution

The cheapest feature is the one that already exists. Before planning, search the project for what already answers the need, fully or partly. Read only: never change anything.

## Where to search

1. **The documentation**: `README.md`, `CLAUDE.md`, a `docs/` folder. They say what the product does, in words close to the need.
2. **GitHub issues and pull requests**, open and closed. The need may already be planned, in progress, or refused for a reason.
   ```sh
   gh issue list --state all --search "<keywords>" --limit 20
   gh pr list --state all --search "<keywords>" --limit 20
   ```
3. **The code**, by the words of the domain: the nouns of the need (invoice, export, user...), the routes or pages, the commands, the configuration options. Search with several synonyms.
4. **The data**: the database schema or models. If the data the need asks for is already stored, the feature may only need to show it.

Use the words of the need summary as keywords, then the words you discover in the project.

## What to report

Give one of these verdicts, with the files, issues or PRs that prove it:

| Verdict | Meaning | What to propose |
|---|---|---|
| **Covered** | A feature already does it | Explain how to use it; ask whether to stop |
| **Workaround** | Not designed for it, but something can be used today | Describe the workaround, and whether it is enough for now or only until v1 |
| **Partly covered** | Part of the need exists (data, a page, an API) | Plan only what is missing, and reuse the rest |
| **Already planned** | An open issue or PR covers it | Link it; ask whether to complete it rather than create new issues |
| **Refused before** | A closed issue or PR refused it | Give the reason; ask whether something changed |
| **Nothing** | No trace in the project | Continue to the plan |

Say what you searched for, so the human can tell you where to look if you missed something.
