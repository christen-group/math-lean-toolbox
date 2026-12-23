# termination

**Category:** Functions and control flow; Proof and verification

**Concept:** A computation **terminates** if it ends after finitely many steps for every input. Termination is undecidable in general (the halting problem), so a language that requires it must accept only recursions it can prove to end: **structural recursion** (on a smaller part of the argument) or **well-founded recursion** (a measure that decreases in a well-founded order, for example a natural number that gets smaller).

**Lean:** structural recursion, `termination_by` and `decreasing_by`, `partial def` (core Lean).

**C++:** ordinary recursion and loops; no termination check.

## Why it matters

Lean's theorems are only meaningful because every function terminates: otherwise a non-terminating function could "prove" anything. Knowing which parts of a model are total and which are only `partial` shows what can be proved about them.

## Side by side

| Lean (`termination.lean`) | C++ (`termination.cpp`) |
|---|---|
| `def fact : Nat → Nat` (structural) | `constexpr std::uint64_t fact(unsigned n)` |
| `def gcd ... termination_by b decreasing_by ...` | `constexpr unsigned gcd(unsigned a, unsigned b)` |
| `partial def collatzSteps` | `unsigned collatz_steps(std::uint64_t n)` with `while` |

## Lean

```
lake env lean termination/termination.lean    # from the top folder
```

`fact` recurses on `n` from `n + 1`, which Lean accepts at once. In `gcd` the second argument becomes `a % b`, which is not a structural part of `b`; `termination_by b` names the measure, and `decreasing_by` proves `a % b < b` using the hypothesis `_hb : ¬b = 0` from the `if`. (The underscore only silences a linter that does not see the use inside `decreasing_by`.) Whether the Collatz iteration ends for every start value is an open problem, so `collatzSteps` is declared `partial`: Lean runs it but allows no proofs about it. The expected output of each `#eval` line is in the comment next to it.

## C++

```
make && ./termination                    # On Ubuntu 24.04: make CXX=clang++ STDLIB=-stdlib=libc++
```

The same functions without any check. `fact(21)` and above overflow `std::uint64_t` silently. The expected output is in the comments next to each line.

## Where they differ

Lean rejects a recursive function that it cannot prove terminating unless it is marked `partial`. C++ accepts every loop; moreover, a loop without side effects that never ends is undefined behaviour in C++ (the forward-progress rule), so the compiler may assume it ends.

## Exercises

1. Write Ackermann's function in Lean. Which measure proves termination?
2. Remove `decreasing_by` from `gcd`. Does Lean find the proof itself?

## References

- [Theorem Proving in Lean 4](https://lean-lang.org/theorem_proving_in_lean4/), chapter Induction and Recursion
- [Lean reference: well-founded recursion](https://lean-lang.org/doc/reference/latest/)
- [cppreference: forward progress](https://en.cppreference.com/w/cpp/language/memory_model)

## See also

- [loop](../loop/)
- [function](../function/)
- [proof-of-property](../proof-of-property/)
