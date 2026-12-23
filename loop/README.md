# loop

**Category:** Functions and control flow

**Concept:** **Iteration** repeats a computation. It can be written as **recursion** (a function calling itself on a smaller argument), as a **loop** with a mutable accumulator, or as a **fold**, which combines the elements of a sequence with a binary function and a start value: foldl f z [a, b, c] = f (f (f z a) b) c.

**Lean:** structural recursion, `for` in `Id.run do`, `List.foldl`; the tactics `induction` and `grind` in the proof (all core Lean).

**C++:** `for` loops, recursion, `std::ranges::fold_left` and `std::views::iota` (C++23).

## Why it matters

Every simulation is a loop over time steps and cells. The recursive form is the one proofs work with; the loop is the one hardware runs well; the fold says what is computed without saying how.

## Side by side

| Lean (`loop.lean`) | C++ (`loop.cpp`) |
|---|---|
| `sumRec : Nat → Nat` by pattern matching | `constexpr unsigned sum_rec(unsigned n)` |
| `for i in [0:n] do s := s + i` | `for (unsigned i = 0; i < n; ++i) s += i;` |
| `(List.range n).foldl (· + ·) 0` | `std::ranges::fold_left(std::views::iota(0u, n), 0u, std::plus{})` |
| `theorem sumRec_closed` for all n | `static_assert(check())` for n < 100 |

## Lean

```
lake env lean loop/loop.lean    # from the top folder
```

The three definitions compute 0 + 1 + ... + (n − 1). `sumRec_closed` proves 2 · sumRec n = n (n − 1) for every n by induction: the case 0 by computation, and the step from k to k + 1 by rewriting with the induction hypothesis `ih`; `grind` then proves the remaining equation between polynomials. The expected output of each `#eval` line is in the comment next to it.

## C++

```
make && ./loop                    # On Ubuntu 24.04: make CXX=clang++ STDLIB=-stdlib=libc++
```

The same three versions. `check()` runs at compile time and compares them with the closed form n (n − 1) / 2 for n < 100. The expected output is in the comments next to each line.

## Where they differ

Lean's proof covers every n; the C++ check covers 100 values. Lean's recursion is guaranteed to end (see [termination](../termination/)). C++ compilers turn all three versions into a loop; Lean compiles tail recursion and `for` into loops as well, but non-tail recursion like `sumRec` uses stack space proportional to n.

## Exercises

1. Prove `sumFor n = sumRec n` in Lean (harder: the `for` loop must be unfolded).
2. Write `sumRec` tail-recursive with an accumulator, in both languages.

## References

- [Theorem Proving in Lean 4](https://lean-lang.org/theorem_proving_in_lean4/), chapter Induction and Recursion
- [cppreference: std::ranges::fold_left](https://en.cppreference.com/w/cpp/algorithm/ranges/fold_left)

## See also

- [termination](../termination/)
- [immutability](../immutability/)
- [proof-of-property](../proof-of-property/)
