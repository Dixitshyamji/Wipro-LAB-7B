# Task 5 — Viva Answers

## 1. Struct vs Class

| Aspect | Struct | Class |
|--------|--------|-------|
| Type | Value type | Reference type |
| Storage | Copied on assignment | Shared reference on assignment |
| Inheritance | Not supported | Supported |
| Deinitializer | No `deinit` | Has `deinit` |
| Mutability | Requires `mutating` keyword to modify properties in methods | Can modify properties freely |
| Memory | Stack-allocated (typically) | Heap-allocated with ARC |

**When to use Struct:** Use structs for small, self-contained data models where identity does not matter — coordinates, sizes, configurations, DTOs.

**When to use Class:** Use classes when you need shared mutable state, inheritance hierarchies, or identity-based behavior (e.g., view controllers, network managers, singletons).

---

## 2. Protocol vs Inheritance

| Aspect | Protocol | Inheritance |
|--------|----------|-------------|
| Definition | Defines a contract (blueprint) of methods and properties | A class derives from a parent class |
| Conformance | Any type (struct, class, enum) can conform | Only classes can inherit |
| Multiple adoption | A type can conform to many protocols | Swift allows only single inheritance |
| Implementation | Provides no default implementation (unless via extensions) | Child inherits all parent implementation |
| Coupling | Loose coupling | Tight coupling |

**When to use Protocol:** When you want polymorphism across unrelated types — `Codable`, `Equatable`, delegate patterns, dependency injection.

**When to use Inheritance:** When there is a true "is-a" relationship and you want to reuse a chain of behavior — `UIViewController` subclasses, base networking classes.

---

## 3. map, filter, reduce

These are higher-order functions on sequences.

**`map`** — Transforms each element and returns a new array of the same length.

```swift
let numbers = [1, 2, 3, 4]
let doubled = numbers.map { $0 * 2 }   // [2, 4, 6, 8]
```

**`filter`** — Returns a new array containing only the elements that satisfy a condition.

```swift
let evens = numbers.filter { $0 % 2 == 0 }   // [2, 4]
```

**`reduce`** — Combines all elements into a single value using an accumulator.

```swift
let sum = numbers.reduce(0, +)   // 10
```

**Chaining example:**

```swift
let result = numbers
    .filter { $0 % 2 == 0 }
    .map { $0 * $0 }
    .reduce(0, +)   // 4 + 16 = 20
```

They enable declarative, functional-style data processing that is concise and avoids mutable state compared to traditional for-loops.
