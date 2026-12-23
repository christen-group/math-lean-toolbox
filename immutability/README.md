# immutability

**Category:** Functions and control flow

**Concept:** A value is **immutable** if it never changes after it is created. A program built from immutable values has *referential transparency*: an expression can be replaced by its value anywhere without changing the result. **Mutation** changes an object in place, which every holder of a reference to it can observe.

**Lean:** `let` bindings, shadowing, structure update `{ p with x := ... }`, and `let mut` inside `do`, which Lean turns into new bindings (core Lean).

**C++:** `const` (C++98), `constexpr` (C++11), copies and references.

## Why it matters

Proofs rely on values not changing behind one's back. Efficient C++ relies on changing large arrays in place. Lean gets both: values are immutable in the language, and the compiler updates in place when the old value is no longer used (reference counting).

## Side by side

| Lean (`immutability.lean`) | C++ (`immutability.cpp`) |
|---|---|
| `let x := 5` (cannot be reassigned) | `const int x = 5;` |
| `let x := x + 1` (a new `x` shadows the old) | `const int y = x + 1;` |
| `let mut s := 0` ... `s := s + i` in `do` | `int s = 0; ... s += i;` |
| `{ p with x := 10 }` (a new value) | `Point q = p; q.x = 10;` (a copy) |
| no references to mutable objects | `Point& alias = r;` changes are shared |

## Lean

```
lake env lean immutability/immutability.lean    # from the top folder
```

`shadow` binds `x` twice; the second `x` is a new name. `sumTo` uses `let mut`, which looks like a C++ loop but is translated into a chain of new bindings. `{ p with x := 10 }` creates a new `Point`; `p` is unchanged, which `example : q.y = p.y := rfl` uses. The expected output of each `#eval` line is in the comment next to it.

## C++

```
make && ./immutability                    # On Ubuntu 24.04: make CXX=clang++ STDLIB=-stdlib=libc++
```

`const` forbids reassignment. Copying a struct gives an independent object. Passing by reference lets `move_right` change the caller's object, visible through every reference to it. The expected output is in the comments next to each line.

## Where they differ

In Lean nothing can change a value you hold, so reasoning about one function never needs to consider others. In C++ any non-const reference can change an object, which is why aliasing makes C++ code hard to reason about and hard for the compiler to optimise.

## Exercises

1. Rewrite `sumTo` with recursion and without `let mut`.
2. In C++, write a function that takes `const Point&` and try to change it. What does the compiler say?

## References

- [Functional Programming in Lean](https://lean-lang.org/functional_programming_in_lean/), chapter Monads (do-notation)
- [cppreference: const and volatile](https://en.cppreference.com/w/cpp/language/cv)

## See also

- [loop](../loop/)
- [structure](../structure/)
- [array](../array/)
