# option

**Category:** Types and data

**Concept:** An **option type** holds either nothing or one value of a given type. It is the sum type `none | some a` and represents a result that may be missing, without a special value such as −1 or a null pointer.

**Lean:** `Option α`, `match`, `getD`, `bind` and do-notation (core Lean).

**C++:** `std::optional<T>` (C++17); `and_then` and the other monadic operations (C++23).

## Why it matters

Division by zero, a lookup that finds nothing, a measurement that is undefined for a window: an option makes the missing case explicit in the type.

## Side by side

| Lean (`option.lean`) | C++ (`option.cpp`) |
|---|---|
| `none`, `some (a / b)` | `std::nullopt`, `a / b` |
| `match r with \| none => ... \| some v => ...` | `r ? ... *r ... : ...` |
| `r.getD 0` | `r.value_or(0)` |
| `r.bind f`, or `let q ← r` in `do` | `r.and_then(f)` |

## Lean

```
lake env lean option/option.lean    # from the top folder
```

`safeDiv` returns `none` for division by zero. `describe` must handle both cases to compile. `getD` gives a default; `bind` and the `do` block chain computations and stop at the first `none`. The expected output of each `#eval` line is in the comment next to it.

## C++

```
make && ./option                    # On Ubuntu 24.04: make CXX=clang++ STDLIB=-stdlib=libc++
```

`safe_div` returns `std::nullopt` or a value. `value()` throws if empty, `*r` does not check. `value_or` and `and_then` correspond to `getD` and `bind`. The expected output is in the comments next to each line.

## Where they differ

In Lean the value inside an `Option` can only be reached by handling `none`. In C++ `*r` on an empty optional is undefined behaviour, and nothing forces the check.

## Exercises

1. Write `safeSqrt : Float → Option Float` and chain it with `safeDiv`-like code.
2. Write `List.find?` yourself for `List Nat` and its C++ counterpart.

## References

- [Functional Programming in Lean](https://lean-lang.org/functional_programming_in_lean/)
- [cppreference: std::optional](https://en.cppreference.com/w/cpp/utility/optional)

## See also

- [sum-type](../sum-type/)
- [array](../array/)
