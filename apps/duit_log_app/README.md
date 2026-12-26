## 🚀 GoRouter Navigation Guide

### Navigation Methods

| Method | Description |
|---|---|
| `context.go()` | Navigate to another route (replace current route stack). |
| `context.push()` | Open a new page and keep the previous page in the stack. |
| `context.pop()` | Return to the previous page. |
| `context.canPop()` | Check whether the current page can go back. |
| `navigationShell.goBranch()` | Switch between bottom navigation tabs. |

### Navigation Examples

**1. Main Navigation (`go`)**

```dart
// Login → Home
context.go(AppRoutes.home);

// Navigate to Transactions
context.go(AppRoutes.transactions);

// Navigate to Budget
context.go(AppRoutes.budget);
```

**2. Secondary Navigation (`push`)**

```dart
// Open Transaction Detail
context.push('/transactions/detail/123');

// Open Add Transaction
context.push('/transactions/add');
```

**3. Back Navigation (`pop`)**

```dart
// Return to previous page
context.pop();
```

**4. Safe Back Navigation**

```dart
if (context.canPop()) {
  context.pop();
} else {
  context.go(AppRoutes.home);
}
```

### Navigation Flow Reference

| From | To | Method |
|---|---|---|
| Login | Home | `context.go()` |
| Home | Transactions Tab | `context.go()` |
| Transactions | Transaction Detail | `context.push()` |
| Transactions | Add Transaction | `context.push()` |
| Transaction Detail | Previous Page | `context.pop()` |
| Add Transaction | Previous Page | `context.pop()` |
| Bottom Navigation | Another Tab | `navigationShell.goBranch()` |

### Best Practices

- **`go()`** — Main navigation and top-level destinations.
- **`push()`** — Secondary pages such as Details, Add and Edit.
- **`pop()`** — Return to the previous page.
- **`canPop()`** — Check whether back navigation is possible.
- **`goBranch()`** — Switch bottom navigation tabs while preserving branch state.

> **Quick Reminder:** `go()` = Navigate · `push()` = Open · `pop()` = Back