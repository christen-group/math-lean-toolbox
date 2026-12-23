# proof-of-property

**Category:** Proof and verification

**Concept:** A **property** of a function is a statement that holds for its inputs, such as "double n is even for every n". A **test** checks it for some inputs; a **proof** establishes it for all inputs. In Lean, statements are types and proofs are values of those types, checked by the Lean kernel.

**Lean:** `theorem`, `example`, tactics `unfold` and `omega`, `#print axioms` (core Lean).

**C++:** `static_assert` and `consteval` (C++20), `assert` (C++98).

## Why it matters

The group's motif code relies on properties (soundness and completeness of canonical representatives, conservation laws). Proving them in Lean and checking them again in C++ makes clear which guarantees hold for all inputs and which only for the tested ones.

## Side by side

| Lean (`proof-of-property.lean`) | C++ (`proof-of-property.cpp`) |
|---|---|
| `example : double 21 = 42 := rfl` | `static_assert(twice(21) == 42);` |
| `theorem double_even (n : Nat)` | `static_assert(even_up_to(100'000))` |
| `theorem double_monotone` | `assert(twice(a) <= twice(b))` in a loop |
| `#print axioms double_even` | no counterpart |

## Lean

```
lake env lean proof-of-property/proof-of-property.lean    # from the top folder
```

`example` checks one value by computation (`rfl`). `double_even` and `double_monotone` hold for every natural number; `omega` proves statements of linear arithmetic over `Nat` and `Int` automatically. A proved theorem can be used like a function, as in `double_double_even`. A false claim is rejected. `#print axioms` lists the axioms a proof depends on: here Lean's three standard axioms (`propext`, `Classical.choice`, `Quot.sound`), used inside `omega`. A proof containing `sorry` would also list `sorryAx`, which is how a project checks that it is `sorry`-free. The expected output of each `#eval` line is in the comment next to it.

## C++

```
make && ./proof-of-property                    # On Ubuntu 24.04: make CXX=clang++ STDLIB=-stdlib=libc++
```

`static_assert` checks a single value at compile time, and a `consteval` loop checks 100 000 values. The run-time `assert` checks pairs below 1000 and disappears with `-DNDEBUG`. The function is called `twice` because `double` is a C++ keyword. The expected output is in the comments next to each line.

## Where they differ

The C++ checks are tests, however many values they cover, and `unsigned` arithmetic wraps around, so `twice` is not the mathematical doubling for large inputs. The Lean theorems hold for all natural numbers, and the kernel checks them.

## Exercises

1. Prove `double n = 2 * n` and use it to prove `double_even` differently.
2. State a property that is false only for one large input, and see whether the C++ checks find it.

## References

- [Theorem Proving in Lean 4](https://lean-lang.org/theorem_proving_in_lean4/)
- [Lean reference: omega](https://lean-lang.org/doc/reference/latest/Tactic-Proofs/)
- [cppreference: static_assert](https://en.cppreference.com/w/cpp/language/static_assert)

## See also

- [equivalence-quotient](../equivalence-quotient/)
- [loop](../loop/)
