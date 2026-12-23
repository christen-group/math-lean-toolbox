# generic

**Category:** Generic programming

**Concept:** **Parametric polymorphism**: one definition that works for every type, with the type as a parameter. The definition cannot depend on what the type is, only pass values of it around.

**Lean:** implicit type arguments `{α : Type}` (core Lean), inferred at each use.

**C++:** function and class templates (C++98), class template argument deduction (C++17).

## Why it matters

Containers, pairs, maps over data, and the motif histogram code are written once for many element types.

## Side by side

| Lean (`generic.lean`) | C++ (`generic.cpp`) |
|---|---|
| `def swap {α β : Type} (p : α × β) : β × α` | `template <class A, class B> std::pair<B, A> swap_pair(...)` |
| `structure Both (α : Type)` | `template <class T> struct Both` |
| `theorem swap_swap`, for all types | `static_assert` for one choice of types |

## Lean

```
lake env lean generic/generic.lean    # from the top folder
```

`swap` and `firstOr` have type parameters in curly braces, which Lean infers from the arguments. `Both α` is a generic structure and `Both.map` applies a function to both fields. `swap_swap` is proved once, by `rfl`, and holds for every pair of types. The expected output of each `#eval` line is in the comment next to it.

## C++

```
make && ./generic                    # On Ubuntu 24.04: make CXX=clang++ STDLIB=-stdlib=libc++
```

The templates mirror the Lean definitions; the compiler deduces `A`, `B` and `T`. Each use with new types creates a new copy of the code (instantiation). The `static_assert` checks the round trip for `std::pair<int, double>` only. The expected output is in the comments next to each line.

## Where they differ

Lean checks a generic definition once, for all types. A C++ template is checked fully only when instantiated, so an error can appear for one type and not another, and a property checked with `static_assert` holds only for the types tried. C++ templates can also inspect the type (`if constexpr`, specialisation); Lean's parametric definitions cannot, which is what makes `swap_swap` true for all types.

## Exercises

1. Write `Both.toList` and prove `(b.map f).toList = b.toList.map f`.
2. In C++, make `first_or` work for any range, not just `std::vector`.

## References

- [Functional Programming in Lean](https://lean-lang.org/functional_programming_in_lean/), chapter Polymorphism
- [cppreference: templates](https://en.cppreference.com/w/cpp/language/templates)

## See also

- [typeclass](../typeclass/)
- [function](../function/)
