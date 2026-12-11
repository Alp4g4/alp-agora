---
name: discover-need
description: How to grill a functional need until the problem, the user, and the why are clear, before any solution is planned - ask about the problem not the solution, dig to the root cause with "why", ask about past facts rather than future opinions, find the user and the outcome, and end with a need summary the human confirms. Use when someone asks for a new feature, a change, or describes a need in a project, before planning or writing stories.
---

# Discover the need

People ask for a solution ("add an export button"). The job is to find the problem behind it ("the accountant re-types every invoice each month"). Only the problem lets you find a smaller solution, an existing workaround, or a better split.

## What you must know before moving on

| Question | Example answer |
|---|---|
| **Who** has the problem? A role, not "the users". | The accountant of a customer company |
| **What** is the problem today, in facts? | Every month, they re-type 200 invoices into their accounting tool |
| **Why** does it matter? The cost of the problem, the outcome wanted. | It takes 2 days a month, with typing errors |
| **How** do they work around it today? | They copy invoices one by one from the invoice page |
| **When** is it done? How the human will know the problem is solved. | The accountant imports a month of invoices in minutes |
| **Constraints**: deadline, rules, things that must not change. | Must be ready for the year-end closing |

## How to ask

- **Problem before solution.** When the human describes a solution, ask what problem it solves: "What happens today without it?"
- **Ask why, several times.** Each answer leads to the next "why" until you reach a goal that needs no justification (save time, earn money, avoid a risk, obey a rule). Five times is the classic limit; stop earlier when the answer is clear.
- **Facts about the past, not opinions about the future.** "When did this last happen? What did you do?" is reliable. "Would you use it?" always gets a yes.
- **Specific, not general.** Ask for one real example, with real numbers.
- **Few questions at a time**, at most 3, the most important first. Rephrase what you understood before asking the next ones.
- **Challenge, kindly.** If the need looks small for the solution asked, or the solution looks bigger than the problem, say it and ask.

Stop asking when every line of the table above has an answer, or the human says they do not know: then write "unknown" in the summary rather than inventing it.

## Need summary

End the phase with this summary, and ask the human to confirm or correct it:

```
**Who:** <role>
**Problem:** <the problem today, in facts>
**Why it matters:** <cost of the problem, outcome wanted>
**Today's workaround:** <what they do now, or none>
**Done when:** <how we know the problem is solved>
**Constraints:** <deadline, rules, or none>
```
