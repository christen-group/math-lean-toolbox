# typeclass

**Category:** Generic programming

**Concept:** **Ad-hoc polymorphism**: an interface (a set of operations) that different types implement in their own way. A generic function can require the interface and then works for every type that implements it.

**Lean:** `class` and `instance` (core Lean); instance arguments `[HasArea α]`, resolved automatically.

**C++:** overloaded free functions and concepts with `requires` (C++20).

## Why it matters

Arithmetic on new types, printing, and generic algorithms over "anything with an area" or "anything with a neighbourhood". In the group's data-oriented C++, overloaded free functions play the role of instances.

## Side by side

| Lean (`typeclass.lean`) | C++ (`typeclass.cpp`) |
|---|---|
| `class HasArea (α : Type) where area : α → Float` | `concept HasArea = requires(const T& t) { area(t); }` |
| `instance : HasArea Rect where area r := r.w * r.h` | `constexpr double area(const Rect& r)` |
| `def totalArea [HasArea α] (xs : List α)` | `template <HasArea T> double total_area(...)` |
| `instance : Add V2` | `constexpr V2 operator+(V2, V2)` |

## Lean

```
lake env lean typeclass/typeclass.lean    # from the top folder
```

`HasArea` declares the operation; the two instances implement it. `totalArea` requires an instance and Lean finds the right one from the element type. The same mechanism defines `+`: `instance : Add V2`. The expected output of each `#eval` line is in the comment next to it.

## C++

```
make && ./typeclass                    # On Ubuntu 24.04: make CXX=clang++ STDLIB=-stdlib=libc++
```

The overloads of `area` are the instances. The concept `HasArea` states the requirement, and `total_area` accepts only types that satisfy it; `static_assert(!HasArea<int>)` shows a type that does not. The expected output is in the comments next to each line.

## Where they differ

A Lean class can also require laws, as proofs (for example that an operation is associative), and every instance must prove them. A C++ concept checks only that the operations exist with the right types, not what they do. Lean resolves instances by a search the programmer controls; C++ uses overload resolution and argument-dependent lookup.

## Exercises

1. Add a class `HasPerimeter` and a function that requires both classes.
2. Write a Lean class with a law, for example `class Monoid' (α) where op : α → α → α; e : α; e_op : ∀ a, op e a = a`, and an instance for `Nat`.

## References

- [Functional Programming in Lean](https://lean-lang.org/functional_programming_in_lean/), chapter Type Classes
- [cppreference: constraints and concepts](https://en.cppreference.com/w/cpp/language/constraints)

## See also

- [generic](../generic/)
- [sum-type](../sum-type/)
