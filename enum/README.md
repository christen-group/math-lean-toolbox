# enum

**Category:** Types and data

**Concept:** An **enumeration** is a type with a finite list of named values and no further data. In type theory it is an inductive type whose constructors take no arguments; in memory it is a small integer.

**Lean:** `inductive` with constructors without arguments (core Lean); `deriving Repr, DecidableEq` adds printing and equality.

**C++:** `enum class` with an explicit underlying type (C++11); `std::to_underlying` and `std::unreachable` need C++23.

## Why it matters

States of a cell, phases of a model, kinds of events: whenever a value is one of a few named cases. Lean's exhaustive matching makes adding a case safe: every function that forgot it stops compiling.

## Side by side

| Lean (`enum.lean`) | C++ (`enum.cpp`) |
|---|---|
| `inductive Phase where \| ordered \| critical \| disordered` | `enum class Phase : std::uint8_t { ordered, critical, disordered };` |
| `match` with one line per case | `switch` with one `case` per value |
| missing case: error | missing case: warning with `-Wall` (`-Wswitch`) |
| `theorem next_three_times`, proved for every value | three `static_assert`s, one per value |

## Lean

```
lake env lean enum/enum.lean    # from the top folder
```

`Phase` has exactly three values. `Phase.next` and `Phase.toNat` are defined by matching; the dot notation `.ordered` lets Lean fill in the type. `next_three_times` is proved by `cases p`, which splits into the three values, and `rfl`, which checks each by computation. The expected output of each `#eval` line is in the comment next to it.

## C++

```
make && ./enum                    # On Ubuntu 24.04: make CXX=clang++ STDLIB=-stdlib=libc++
```

`enum class` keeps the names inside `Phase::` and does not convert to `int` silently; `std::to_underlying` converts on purpose. After the `switch`, `std::unreachable()` tells the compiler that no other value occurs; if one did (an invalid byte cast to `Phase`), the behaviour would be undefined. The expected output is in the comments next to each line.

## Where they differ

A Lean `Phase` can only ever be one of the three values. A C++ `Phase` is a byte that can hold any of 256 values after a cast; the type does not exclude them. A missing case is an error in Lean and a warning in C++.

## Exercises

1. Add a fourth phase. Which Lean definitions fail, and what does the C++ compiler say?
2. Prove in Lean that `toNat` is injective: `p.toNat = q.toNat → p = q` (hint: `cases p <;> cases q <;> simp [Phase.toNat]`).
3. Write `Phase.ofNat : Nat → Option Phase` and its C++ counterpart returning `std::optional<Phase>`.

## References

- [Functional Programming in Lean](https://lean-lang.org/functional_programming_in_lean/)
- [cppreference: enumeration declaration](https://en.cppreference.com/w/cpp/language/enum)

## See also

- [sum-type](../sum-type/)
- [option](../option/)
