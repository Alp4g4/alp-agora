# Comments

A comment is written once and rarely updated: the code changes, the comment stays, and soon it lies. A name is read and changed with the code, so it stays true. A comment that explains *what* the code does is a sign that a name failed to explain it.

## Before writing a comment

Try these, in this order, and write the comment only if none of them works:

1. **Rename** the variable, the function, or the file so its name says what the comment would say.
2. **Extract a variable** whose name explains an expression.
3. **Extract a function** whose name explains a block of code.
4. **Split the file** when a comment introduces a section of it (`// ---- helpers ----`): the section becomes its own file, named after what it holds.

```ts
// Before
// check if the user can get the discount
if (user.orders.length > 10 && user.createdAt < oneYearAgo) { ... }

// After: an explaining variable
const isLoyalCustomer = user.orders.length > 10 && user.createdAt < oneYearAgo;
if (isLoyalCustomer) { ... }
```

```go
// Before
func Checkout(ctx context.Context, cart Cart) error {
	// compute the total with taxes
	total := 0
	for _, item := range cart.Items {
		total += item.Price * item.Quantity
	}
	total = total * 120 / 100
	...
}

// After: an extracted function
func Checkout(ctx context.Context, cart Cart) error {
	total := computeTotalWithTaxes(cart)
	...
}
```

## Comments that stay

A comment is right when it says something no name can say:

- **Why** the code is this way: a business rule, a decision, a trade-off (`// The bank rejects amounts with more than 2 decimals, round before sending`).
- **A warning** about a consequence (`// Not safe for concurrent use: callers hold the lock`).
- **A workaround** for a bug elsewhere, with a link to the issue, so it can be removed later.
- **A reference** to a specification, an algorithm or a regular expression's format (`// RFC 5322 address`).
- **Comments the tooling requires**: legal headers, doc comments of a public API when the language or linter expects them (Go doc comments on exported identifiers, JSDoc of a published library). Even there, say what the name cannot: the behaviour, the errors, the edge cases, not the name again.

## Comments to remove

- A comment that repeats the code (`i++ // increment i`).
- Commented-out code: version control keeps it.
- History, authors, dates: version control keeps them.
- A section separator or a closing marker (`} // end if`): split the code instead.
- A `TODO` without an issue: open the issue, or do the work.
