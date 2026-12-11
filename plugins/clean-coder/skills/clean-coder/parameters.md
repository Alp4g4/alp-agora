# Parameters

Every parameter is something the reader must understand and the caller must get right, in the right order. Beyond 3, call sites become unreadable (`createUser(ctx, "Ada", "Lovelace", "ada@x.io", true, 3)`: what are `true` and `3`?) and tests need every combination.

## The rule

**A function takes at most 3 parameters, and the context counts.** In Go `ctx context.Context`, in other languages a request context, a transaction, or a logger passed as a parameter: each one takes one of the 3 places.

- **The receiver does not count**: `this`, `self`, the Go receiver `(s *Service)`.
- **A variadic parameter counts as one**: `...opts Option`.
- **Fewer is better.** Zero or one parameter is ideal, two is fine, three needs a reason.

## When a 4th parameter is needed

Ask why there are so many, and pick the fix that matches the answer.

### The values belong together: group them into a type

Values that always travel together are a concept missing from the code. Name it.

```go
// Before: 5 parameters
func CreateUser(ctx context.Context, firstName, lastName, email string, isAdmin bool) (User, error)

// After: 2 parameters, the input is a named concept
type CreateUserInput struct {
	FirstName string
	LastName  string
	Email     string
	IsAdmin   bool
}

func CreateUser(ctx context.Context, input CreateUserInput) (User, error)
```

```ts
// Before
function drawRectangle(x: number, y: number, width: number, height: number) {}

// After
function drawRectangle(origin: Point, size: Size) {}
```

Group only values that make sense together. A bag type created just to pass the limit (`Params`, `Options` holding unrelated values) hides the problem instead of fixing it.

### The function does more than one thing: split it

Parameters used by different parts of the body show two intents. Each part becomes its own function with its own parameters (`single-intent.md`).

### A parameter is a flag: split it

A boolean parameter means the function does one thing when `true` and another when `false`. Make two functions with names that say the difference.

```ts
// Before
render(page, true);

// After
renderForPrint(page);
renderForScreen(page);
```

### The value is a dependency: move it to the receiver

A repository, a clock, a client, a configuration passed to every call belongs to the object, injected once in its constructor, not to each call.

```go
// Before
func SendInvoice(ctx context.Context, mailer Mailer, store InvoiceStore, id InvoiceID) error

// After
func (s *InvoiceService) SendInvoice(ctx context.Context, id InvoiceID) error
```

### Optional settings: use options

Many optional settings with defaults become functional options (Go) or an options object (JS/TS), passed as a single parameter.
