# sum-type

**Category:** Types and data

**Concept:** A **sum type** (tagged union) holds exactly one of several alternatives, each with its own data, and records which one. Together with records (product types) sum types form **algebraic data types**; recursive sum types describe lists, trees and expressions.

**Lean:** `inductive` with constructor arguments (core Lean).

**C++:** `std::variant` and `std::visit` (C++17); recursive alternatives need `std::unique_ptr` (C++11).

## Why it matters

A shape, an event, a rule, a syntax tree: values that come in kinds. Matching on the kind is safe in Lean and checked by `std::visit` in C++.

## Side by side

| Lean (`sum-type.lean`) | C++ (`sum-type.cpp`) |
|---|---|
| `inductive Shape \| circle (r) \| rect (w h)` | `using Shape = std::variant<Circle, Rect>;` |
| `match` on `.circle r`, `.rect w h` | `std::visit(overloaded{...}, s)` |
| `inductive Expr \| num \| add (a b : Expr) \| mul ...` | `struct Expr { std::variant<Num, Add, Mul> v; }` with `std::unique_ptr` |

## Lean

```
lake env lean sum-type/sum-type.lean    # from the top folder
```

`Shape` has two alternatives with different data; `Shape.area` matches on them. `Expr` is recursive: `add` and `mul` hold two sub-expressions. `Expr.eval` recurses on the structure, which Lean accepts as terminating automatically. The expected output of each `#eval` line is in the comment next to it.

## C++

```
make && ./sum-type                    # On Ubuntu 24.04: make CXX=clang++ STDLIB=-stdlib=libc++
```

`Circle` and `Rect` are separate structs, and `Shape` is a variant of them. The `overloaded` helper combines one lambda per alternative; `std::visit` does not compile if one is missing. The recursive `Expr` needs pointers, because a struct cannot contain itself directly. The expected output is in the comments next to each line.

## Where they differ

Lean's inductive types are recursive without pointers and are matched exhaustively by the language. C++ variants are a library type; recursion needs explicit heap allocation, and the variant can become `valueless_by_exception` in rare cases.

## Exercises

1. Add a triangle to `Shape` in both languages and follow the errors.
2. Write `Expr.simplify` that replaces `mul (num 1) e` by `e`, and prove that it does not change `eval`.

## References

- [Functional Programming in Lean](https://lean-lang.org/functional_programming_in_lean/), chapter Datatypes and Patterns
- [cppreference: std::variant](https://en.cppreference.com/w/cpp/utility/variant)

## See also

- [enum](../enum/)
- [option](../option/)
- [typeclass](../typeclass/)
