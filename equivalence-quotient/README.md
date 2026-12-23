# equivalence-quotient

**Category:** Proof and verification; From Mathlib and CSLib to C++

**Concept:** An **equivalence relation** ~ on a set is reflexive (x ~ x), symmetric (x ~ y implies y ~ x) and transitive (x ~ y and y ~ z imply x ~ z). It splits the set into **equivalence classes**; the set of classes is the **quotient**. A **canonical representative** function picks one member of each class; it is *sound* if canon(x) ~ x and *complete* if x ~ y implies canon(x) = canon(y). Then x ~ y holds exactly when canon(x) = canon(y), and a lookup table of canon computes the quotient.

**Lean:** `Equivalence`, `Setoid`, `Quotient`, `Quotient.lift` (core Lean); `Setoid.ker` (Mathlib, `Mathlib.Order.Setoid.Basic`), the equivalence "same value under a function".

**C++:** `constexpr` functions, a `constexpr std::array` lookup table and `consteval`/`static_assert` checks (C++20; `std::println` C++23).

## Why it matters

Patterns that differ only by a symmetry (a mirror image, a rotation, a swap of state labels) are often counted as the same pattern, for example when classifying the local configurations of a cellular automaton. In Lean the relation and its canonical representatives can be proved correct; a lookup table of the canonical representatives is what the C++ code uses.

## Side by side

| Lean (`equivalence-quotient.lean`) | C++ (`equivalence-quotient.cpp`) |
|---|---|
| `def mirror (x : Fin 8) : Fin 8` | `constexpr Pattern mirror(Pattern x)` |
| `def canon x := min x (mirror x)` | `constexpr Pattern canon(Pattern x)` |
| `def Mirrored x y := y = x ∨ y = mirror x` | `constexpr bool mirrored(Pattern x, Pattern y)` |
| `theorem mirrored_refl/symm/trans` by `decide` | the same checks in `check_all()` |
| `theorem canon_sound`, `canon_complete` | soundness and completeness in `check_all()` |
| `Pattern.canon := Quotient.lift canon canon_complete` | `canon_table`, filled at compile time |

## Lean

```
lake env lean equivalence-quotient/equivalence-quotient.lean    # from the top folder
```

A pattern is a row of three binary cells, coded as `Fin 8` (the numbers 0..7). `mirror` swaps the left and right bit, and `canon` takes the smaller of a pattern and its mirror image. Because there are only 8 patterns, every property is proved by `decide`, which checks all cases: an *exhaustive* machine-checked proof. `mirrored_iff_ker` states that the relation is exactly Mathlib's `Setoid.ker canon`. Finally `Quotient.lift` turns `canon` into a function on the quotient type `Pattern`; Lean only accepts this because `canon_complete` proves that `canon` gives the same result on equivalent patterns. That proof is the formal reason why the C++ lookup table is well defined. The expected output of each `#eval` line is in the comment next to it.

## C++

```
make && ./equivalence-quotient                    # On Ubuntu 24.04: make CXX=clang++ STDLIB=-stdlib=libc++
```

The same three functions on `std::uint8_t`. `canon_table` is filled by a lambda that runs at compile time. `check_all()` is `consteval`, so `static_assert(check_all())` runs every check during compilation; if a check failed, the program would not compile. The output lists the mirror images, the canonical representatives and the number of classes (6). The expected output is in the comments next to each line.

## Where they differ

For 8 patterns both sides check every case, so they establish the same facts. The difference shows when the size grows: Lean's `decide` and C++'s `consteval` both slow down, but in Lean the properties can instead be proved for every neighbourhood size at once, and the quotient type makes it impossible to use a function that does not respect the equivalence. In C++, the table is correct because the checks passed; the type `Pattern` does not know about classes.

## Exercises

1. Use 4 cells (`Fin 16`). How many classes are there? Check both sides.
2. Add the swap of 0 and 1 (complement) as a second symmetry. What changes in `Mirrored`, `canon` and the proofs?
3. Prove `canon (canon x) = canon x` (idempotence) in Lean and check it in C++.

## References

- [Theorem Proving in Lean 4](https://lean-lang.org/theorem_proving_in_lean4/), chapter Axioms and Computation (quotients)
- [Mathlib: Setoid](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Data/Setoid/Basic.html)
- [cppreference: consteval](https://en.cppreference.com/w/cpp/language/consteval)

## See also

- [proof-of-property](../proof-of-property/)
- [transition-system](../transition-system/)
