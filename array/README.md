# array

**Category:** Types and data

**Concept:** A **dynamic array** is a contiguous block of elements of one type, indexed from 0, that can grow at the end. Access by index costs O(1); appending costs O(1) amortised (the block is occasionally reallocated and copied, doubling its capacity). A **fixed-length array** has its length fixed when the type is chosen.

**Lean:** `Array α` (core Lean): a dynamic array; `Vector α n` (core Lean): an array whose length `n` is part of the type.

**C++:** `std::vector<T>` (C++98) and `std::array<T, N>` (C++11); `std::println` needs C++23.

## Why it matters

Lattices, motif histograms and time series are arrays. In Lean the index bound can be proved once, so the compiled code needs no bounds check; in C++ the programmer chooses between unchecked `[]` and checked `.at()`.

## Side by side

| Lean (`array.lean`) | C++ (`array.cpp`) |
|---|---|
| `#[]`, `a.push x` | `std::vector<T> a; a.push_back(x)` |
| `a[i]!` (panics if out of range) | `a.at(i)` (throws if out of range) |
| `a[i]?` (returns `Option`) | no direct counterpart; check `i < a.size()` |
| `a[i]` with a proof `h : i < a.size` | `a[i]` without any check (out of range is undefined behaviour) |
| `a.set! i v` returns a new array | `a[i] = v` changes `a` |
| `Vector α 4` | `std::array<T, 4>` |

## Lean

```
lake env lean array/array.lean    # from the top folder
```

`squares` builds the array in a `for` loop over the range `[0:n]`; `let mut` and `:=` inside `Id.run do` rebind a local name (see [immutability](../immutability/)). The three reads show the three access styles. `third` takes a proof `h : 2 < a.size` as an argument, so `a[2]` needs no run-time check; the caller supplies the proof, here `by decide`, which checks it by computation. `set!` returns a new array: Lean counts references, and if the old array is not used any more it is updated in place, so in practice no copy is made. The expected output of each `#eval` line is in the comment next to it.

## C++

```
make && ./array                    # On Ubuntu 24.04: make CXX=clang++ STDLIB=-stdlib=libc++
```

`squares` reserves memory once and appends with `push_back`. `a[2]` reads without a check, `a.at(7)` throws `std::out_of_range`. Copying a vector copies all elements; the copy `b` is changed and `a` is not. `std::array` has a length known at compile time, so `static_assert` can check `fixed[3]`. The expected output is in the comments next to each line.

## Where they differ

Lean never reads outside an array: every access is either checked, or proved in range. C++ `[]` out of range is undefined behaviour, which the compiler may assume never happens. Lean's arrays are values that look immutable but are updated in place when safe; C++ vectors are mutable objects with explicit copies.

## Exercises

1. Write `sum (a : Array Nat) : Nat` with a `for` loop, and the same in C++.
2. Write `get (a : Array Nat) (i : Fin a.size) : Nat`. Why is no proof argument needed now?
3. In C++, compile with `-fsanitize=address` and read `a[7]`. What happens?

## References

- [Functional Programming in Lean](https://lean-lang.org/functional_programming_in_lean/)
- [cppreference: std::vector](https://en.cppreference.com/w/cpp/container/vector)
- [cppreference: std::array](https://en.cppreference.com/w/cpp/container/array)

## See also

- [structure](../structure/)
- [option](../option/)
- prog-cpp-toolbox: [span](https://github.com/christen-group/prog-cpp-toolbox/tree/main/span), [mdspan](https://github.com/christen-group/prog-cpp-toolbox/tree/main/mdspan)
