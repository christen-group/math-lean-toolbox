# function

**Category:** Functions and control flow

**Concept:** A **function** maps each input to exactly one output. In mathematics and in Lean a function is *total* (defined for every input) and *pure* (its result depends only on its arguments, with no side effects). A **lambda** is a function without a name. **Currying** treats a function of two arguments as a function that takes the first argument and returns a function of the second; fixing some arguments is **partial application**.

**Lean:** `def`, `fun x => ...` (core Lean); function types `α → β`.

**C++:** free functions and `constexpr` (C++11), lambdas (C++11), `std::bind_front` (C++20).

## Why it matters

A simulation step, a measure, an indicator: in the group's data-oriented C++ these are free functions on plain data. Writing them first as Lean functions makes their meaning precise and lets properties be proved about them.

## Side by side

| Lean (`function.lean`) | C++ (`function.cpp`) |
|---|---|
| `def area (w h : Float) : Float := w * h` | `constexpr double area(double w, double h)` |
| `fun x : Nat => x + 1` | `[](unsigned x) { return x + 1; }` |
| `def addThree := addN 3` | `auto add_three = std::bind_front(add_n, 3u);` |
| `(f : Nat → Nat)` as an argument | `auto f` (a template parameter) |
| `Nat`: no overflow; `UInt64`: wraps | `unsigned` types wrap; signed overflow is undefined behaviour |

## Lean

```
lake env lean function/function.lean    # from the top folder
```

`area` takes two `Float`s. `addN 3` is a function `Nat → Nat`, because Lean functions take one argument at a time. `applyTwice` takes a function as an argument. The last two lines show the difference between `Nat`, the unbounded natural numbers of mathematics, and `UInt64`, which wraps around at 2^64 like the C++ type. The expected output of each `#eval` line is in the comment next to it.

## C++

```
make && ./function                    # On Ubuntu 24.04: make CXX=clang++ STDLIB=-stdlib=libc++
```

`area` and `add_n` are `constexpr` free functions. `std::bind_front` fixes the first argument. `apply_twice` takes any callable through an `auto` parameter. Adding 1 to the largest `std::uint64_t` gives 0. The expected output is in the comments next to each line.

## Where they differ

Lean guarantees that every function terminates and has no side effects (except in `IO`), so `f x` can always be replaced by its value. A C++ function may print, change global state, throw or never return, and the type does not say so. `Nat` in proofs is unbounded; when C++ code uses fixed-width integers, a Lean model that uses `Nat` describes it only as long as no overflow occurs.

## Exercises

1. Write `compose (f : β → γ) (g : α → β) : α → γ` and its C++ counterpart.
2. Prove `applyTwice (addN 3) x = x + 6` with `simp [applyTwice, addN]; omega`.
3. Find a C++ input for which `int` overflow changes the result of `x + 1 > x`.

## References

- [Functional Programming in Lean](https://lean-lang.org/functional_programming_in_lean/)
- [cppreference: lambda expressions](https://en.cppreference.com/w/cpp/language/lambda)
- [cppreference: std::bind_front](https://en.cppreference.com/w/cpp/utility/functional/bind_front)

## See also

- [immutability](../immutability/)
- [generic](../generic/)
- [termination](../termination/)
