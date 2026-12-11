# Function names

A function does something, so its name starts with a verb that says what. The reader of the call site knows the action without opening the function: `sendInvoice(order)` tells the story, `invoice(order)` makes the reader guess whether it creates, sends, or reads an invoice.

## The rule

- **Start with a verb**, followed by what it acts on: `createUser`, `sendInvoice`, `parseDate`, `validateEmail`, `loadConfig`.
- **Questions start with a verb too**: `isExpired`, `hasPermission`, `canEdit`, `shouldRetry`. They return a boolean.
- **Choose the precise verb.** `get` and `handle` and `process` and `manage` say little: prefer `fetch` (over the network), `load` (from a file or a store), `compute` (a calculation), `find` (may return nothing), `build` (assemble a value).
- **The name says everything the function does.** If the honest name is `validateAndSaveUser`, the function has two intents: split it (`single-intent.md`).
- **One verb per concept in the codebase.** If the project says `fetch` for HTTP calls, do not add `retrieve` for the same thing.
- **Explicit beats short.** `computeMonthlyRevenue` is better than `calcRev`. Avoid abbreviations that are not universal in the domain.

## Exceptions

A function whose name is not an action is allowed when its name is imposed, or when it holds no logic of its own:

- **UI components** are named after what they render, as nouns: `UserCard`, `InvoiceTable`, `<LoginForm />`. Their event handlers still follow the rule: `handleSubmit`, `openMenu`.
- **Names imposed by a language or framework contract**: `String()`, `Error()`, `ServeHTTP` in Go; `toString`, `equals`, `hashCode` in Java; `__str__`, `__eq__` in Python; lifecycle methods like `render`, `componentDidMount`, `ngOnInit`; `main`.
- **Constructors and factories named by convention**: `NewUser` in Go, a class constructor, `User.from(row)`, `of(...)`.
- **Getters and accessors** that only return a field, when the language's convention has no verb: `user.Name()` in Go, a property `user.name`.
- **Conversion methods** named after their result by convention: `toJSON`, `asList`, `toDomain`.
- **Fluent builders and query DSLs** where the chain reads as a sentence: `query.where(...).orderBy(...).limit(10)`.
- **Tests** follow the test framework's naming convention: `TestCreateUser_RejectsDuplicateEmail`, `it("rejects a duplicate email")`.
- **A library's public API** that keeps its established names: follow the existing API rather than breaking callers.

When in doubt, the question is: does this function *do* something the reader needs to know about? If yes, a verb says it.
