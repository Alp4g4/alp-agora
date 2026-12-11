---
name: clean-coder
description: The basic rules of a clean coder, inspired by Robert C. Martin (Clean Code, The Clean Coder), to respect whenever code is written or changed in a codebase, whatever the language - names explain the code so comments are rare, a function name starts with a verb that says its action, a function takes at most 3 parameters (context included), and a function has one single intent. Use when writing, changing, refactoring or reviewing code, even a small function, and before declaring a change done.
---

# Clean coder

Code is read far more often than it is written. Each rule below makes the code tell the reader what it does, so the reader never has to guess or to read a comment that may be out of date. The rules hold in every language; the file of each rule gives the details, the exceptions, and examples.

## The rules

1. **Names explain the code, comments are the last resort.** Before writing a comment, rename, or split the variable, the function or the file until its name says what the comment would say. A comment stays only for what no name can carry: why the code is this way. Details in [comments.md](comments.md).

2. **A function name starts with a verb.** It says the action the function performs: `createUser`, `sendInvoice`, `parseDate`, `isExpired`. Names imposed by a language, a framework or a convention are the exception (components, `String()`, constructors, getters...). Details in [naming.md](naming.md).

3. **A function takes at most 3 parameters, context included.** More parameters mean the values belong together in one type, or the function does more than one thing. The receiver of a method (`this`, `self`, a Go receiver) does not count. Details in [parameters.md](parameters.md).

4. **A function has one intent.** It does one thing, at one level of detail, and its name says all of it. When it does more, split it. Details and the tests to find a second intent in [single-intent.md](single-intent.md).

## Which file to read

| Task | Read |
|---|---|
| About to write a comment, or reviewing comments | [comments.md](comments.md) |
| Naming a function or a method | [naming.md](naming.md) |
| A function with a 4th parameter, or many related values to pass | [parameters.md](parameters.md) |
| A function that grows, has sections, a flag parameter, or a name with "and" | [single-intent.md](single-intent.md) |

## Scope

- **Apply the rules to the code you write or change**, not to the whole file around it. Refactoring untouched code is a separate change; mention it instead of doing it.
- **The project's conventions win** over these rules when they conflict, for example a linter that requires a doc comment on every exported function.

## Before declaring a change done

Read the diff once with these questions:

- Does any comment say what a better name could say?
- Does every new or renamed function start with a verb, or fit an exception of `naming.md`?
- Does any function take more than 3 parameters?
- Can every function be described in one sentence without "and" or "or"?
