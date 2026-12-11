---
name: plan-delivery
description: How to turn an understood need into a delivery plan - split it into small user stories that each deliver value end to end (vertical slices), check each one with INVEST, and group them into versions where v1 is the smallest thing that solves the core problem and v2, v3 add the rest. Use when planning a feature, splitting a large need into stories, deciding what goes in a first version or MVP, or ordering work into releases.
---

# Plan the delivery

A small story is delivered fast, tested easily, and gives feedback early. The plan is the list of stories, grouped into versions, with the reason for each cut.

## 1. Decide if it needs splitting

One story is enough when the need is small: one user, one action, a few acceptance criteria, and a developer could deliver it in a few days. Otherwise split.

## 2. Split into vertical slices

Each story delivers something a user can use, end to end (screen, logic, data), never a technical layer alone ("create the table", "write the API" are not stories). Ways to split, try them in this order:

| Split by | Example: "export invoices for the accountant" |
|---|---|
| **Steps of the workflow**: deliver the steps one by one | Select invoices → export them → send to the accountant |
| **Simple case first, variations later** | Export one month first; any date range later |
| **Business rules**: the main rule first, the exceptions after | Paid invoices first; credit notes and cancelled invoices later |
| **Data or formats**: one first | CSV first; PDF and the accounting tool's format later |
| **Manual first, automated later** | A download button first; a monthly automatic email later |
| **Happy path first, errors and edge cases after** | Export works; empty months and huge months later |
| **Performance later**: make it work, then fast | 200 invoices first; 100 000 later |

## 3. Check each story with INVEST

- **Independent**: it can be delivered without waiting for another, or the dependency is written down.
- **Negotiable**: it says what and why, not how to code it.
- **Valuable**: a user gets something from it alone.
- **Estimable**: a developer understands it enough to size it.
- **Small**: a few days of work at most.
- **Testable**: it has clear acceptance criteria.

A story that fails a letter is split again or rewritten.

## 4. Group into versions

- **v1 is the smallest version that solves the core problem** of the need summary, even partly or with a manual step. If v1 does not solve the problem at all, it is not a v1.
- **v2, v3...** add what makes it complete, comfortable, or automated, in the order of value for the user.
- **Out of the plan**: what was asked but brings too little value for its cost. Say it and why.
- A small need has only a v1 with one story: do not invent versions.

## Plan format

Show the plan like this, and change it with the human until they approve it:

```
## v1 - <what the user can do after this version>
1. <story title> - <one sentence: who can do what> (depends on: none)
2. <story title> - ... (depends on: 1)

## v2 - <what the user can do after this version>
3. ...

## Not planned
- <idea> - <why>
```

Each story becomes one issue (`write-issues`).
