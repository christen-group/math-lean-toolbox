# transition-system

**Category:** From Mathlib and CSLib to C++

**Concept:** A **labelled transition system** (LTS) consists of a set of states, a set of labels and a transition relation: s →μ s′ means that from state s a step labelled μ can lead to state s′. It is **deterministic** if each state and label lead to at most one state. A **multistep transition** follows a list of labels. A cellular automaton is a deterministic LTS with one label: one synchronous update of the whole lattice. The example is rule 184, the standard cellular-automaton model of traffic flow: each cell is a piece of a one-lane ring road, and an occupied cell is a car.

**Lean:** `Cslib.LTS`, `LTS.Deterministic`, `LTS.MTr` (CSLib, `Cslib.Foundations.Semantics.LTS.Basic`); `Nat.iterate` written `f^[k]` (core Lean).

**C++:** a `constexpr` update function on a bit pattern, `std::popcount` (C++20), `static_assert`.

## Why it matters

Cellular automata and many other simulation codes are built on update functions like this one. CSLib gives the update its standard meaning as a transition system, with general results (multistep transitions, determinism, termination) that then apply to it.

## Side by side

| Lean (`transition-system.lean`) | C++ (`transition-system.cpp`) |
|---|---|
| `abbrev Ring := Fin 8 → Bool` | `using Ring = std::uint8_t;` (bit i = cell i) |
| `def step (s : Ring) : Ring` | `constexpr Ring step(Ring s)` |
| `def ca : LTS Ring Unit` with `Tr s _ s' := s' = step s` | the function `step` itself |
| `instance : ca.Deterministic` | determinism is automatic for a function |
| `theorem occupied_conserved` by `decide +kernel` over 256 states | `static_assert(occupied_conserved())` over 256 states |

## Lean

```
lake env lean transition-system/transition-system.lean    # from the top folder
```

A state is a function from the 8 cells to `Bool`; `i + 1` and `i - 1` on `Fin 8` wrap around the ring. `step` applies rule 184: a car stays if the car ahead blocks it (an occupied cell stays occupied if the cell to its right is occupied), and a free place receives the car from behind (an empty cell becomes occupied if the cell to its left is occupied). `step^[k]` applies it k times. `ca` is the same dynamics as a CSLib LTS with a single label (`Unit`); determinism follows because the successor is `step s`. The `example` builds a two-step `MTr` from two single transitions. `ofCode n` turns a number 0..255 into the configuration whose cells are its bits, as in the C++ code, and `occupied_conserved` checks all 256 configurations; `decide +kernel` lets the Lean kernel evaluate the cases directly, which is faster for this many. The expected output of each `#eval` line is in the comment next to it.

## C++

```
make && ./transition-system                    # On Ubuntu 24.04: make CXX=clang++ STDLIB=-stdlib=libc++
```

The ring is one byte, the update computes each new bit from the old byte, and `std::popcount` counts the cars (occupied cells). The output shows a jam of three cars dissolving (a block of three occupied cells spreading out): `###.....`, `##.#....`, `#.#.#...`, `.#.#.#..`. The expected output is in the comments next to each line.

## Where they differ

For a deterministic system the C++ function is the whole model. The LTS view adds what the function cannot express: nondeterministic or stochastic updates (several possible successors), labels for different kinds of steps, and general theorems from CSLib about all transition systems. The bit-level C++ state is how the update runs fast; the Lean state as a function `Fin 8 → Bool` is how it is reasoned about, and the two agree because both are checked on all 256 states.

## Exercises

1. Make the update stochastic: with probability p a car does not move although the road ahead is free (an occupied cell stays occupied although the cell to its right is empty). Define the LTS with label `Bool` (move or stay). Is it still deterministic for each label?
2. Prove `occupied_conserved` (no car is created or removed) for every ring size n, not just 8 (hard).

## References

- [CSLib](https://github.com/leanprover/cslib), file `Cslib/Foundations/Semantics/LTS/Basic.lean`
- Barrett, C., et al. (2026). CSLib: The Lean Computer Science Library. arXiv:2602.04846
- Sangiorgi, D. (2011). *Introduction to Bisimulation and Coinduction*. Cambridge University Press

## See also

- [equivalence-quotient](../equivalence-quotient/)
- [function](../function/)
