# One intent per function

A function that does one thing can be named exactly, read in one pass, tested alone, and reused. A function that does two things has a name that hides one of them, and a change to one thing risks breaking the other.

"One thing" does not mean "one line". A function may have many lines and still have one intent, if every line serves that intent **at the same level of detail**.

## How to find a second intent

Run these tests on the function. One "yes" is enough to split it.

1. **The one-sentence test.** Describe what the function does in one sentence, starting with "To ...". If the sentence needs "and", "or", "then", or "also", each part is an intent. *"To register a user, validate the input and save the user and send a welcome email"* is three intents under one coordinator.
2. **The name test.** Does the name say everything the function does? If `saveUser` also sends an email, the name lies. The honest name (`saveUserAndSendWelcomeEmail`) shows the split.
3. **The extraction test.** Can you extract a block into a function whose name is *not* just a restatement of the code? If yes, that block is a separate intent.
4. **The sections test.** Is the body split into blocks by blank lines or comments (`// validate`, `// save`, `// notify`)? Each section is an intent waiting for a name.
5. **The mixed-levels test.** Does the function mix a business step (`chargeCustomer(order)`) with low-level detail (string formatting, an SQL query, an index loop) right next to it? The detail belongs in a function of its own, at a lower level.
6. **The flag test.** Does a boolean or an enum parameter choose between two behaviours? There are two functions.
7. **The command-query test.** Does the function both change state *and* return information about the state (`setAndCheck`)? Separate the command from the query.
8. **The reason-to-change test.** Would two different people, or two different requirements, ask to change this function? Each reason is an intent.

## How to split

Keep a **coordinator** at the top: a function whose one intent is to run the steps, in order. It reads like a table of contents. Each step is a function with its own intent and its own name, one level of detail lower.

```ts
// Before: validation, persistence, and notification mixed together
async function registerUser(input: RegisterInput) {
  if (!input.email.includes("@")) throw new Error("invalid email");
  if (input.password.length < 12) throw new Error("password too short");

  const hash = await bcrypt.hash(input.password, 10);
  const user = await db.users.insert({ email: input.email, hash });

  await mailer.send(user.email, "Welcome!", `Hello ${user.email}, ...`);
  return user;
}

// After: a coordinator and three steps
async function registerUser(input: RegisterInput) {
  validateRegistration(input);
  const user = await saveNewUser(input);
  await sendWelcomeEmail(user);
  return user;
}

function validateRegistration(input: RegisterInput) { ... }
async function saveNewUser(input: RegisterInput) { ... }
async function sendWelcomeEmail(user: User) { ... }
```

The coordinator still has one intent, "register a user", and each line of it is at the same level: steps of a registration, no detail.

**Order the functions top-down.** The coordinator first, then the steps in the order it calls them, so the file reads like a story from the general to the detail.

## What is still one intent

- **Error handling around one operation.** A `try/catch` or an `if err != nil` that handles the failure of the function's one thing is part of it.
- **A loop applying one action to each item.** `sendReminders(users)` that calls `sendReminder(user)` for each user does one thing.
- **A coordinator.** Calling several steps is its one intent, as long as it holds no detail of those steps.

## When not to split

Splitting is a tool to make the code clearer, not a goal. Do not split when:

- The extracted function would only restate its code (`addOne(x)` for `x + 1`).
- The pieces only make sense together and would need to pass many values back and forth (a sign the split is in the wrong place: look for another one).
