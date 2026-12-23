# structure

**Category:** Types and data

**Concept:** A **record** (product type) groups named fields of possibly different types into one value. In a **dependent record** a field's type can mention earlier fields; in particular a field can be a proof of a property of the other fields, an **invariant** that holds for every value of the type.

**Lean:** `structure`, structure update, fields that are proofs (core Lean); `Array.replicate`.

**C++:** `struct` as an aggregate (C++98), designated initialisers (C++20), `assert`.

## Why it matters

The group's C++ is data-oriented: plain structs and free functions. A Lean structure with a proof field states the invariant (here: the number of cells is width × height) once, and the type then guarantees it everywhere.

## Side by side

| Lean (`structure.lean`) | C++ (`structure.cpp`) |
|---|---|
| `structure Cell where x : Nat ...` | `struct Cell { unsigned x; ... };` |
| `{ x := 2, y := 3, alive := true }` | `Cell{.x = 2, .y = 3, .alive = true}` |
| `{ c with alive := false }` | `Cell d = c; d.alive = false;` |
| field `size_ok : cells.size = width * height` | `assert(l.cells.size() == l.width * l.height)` |
| `l.cells[i.val]'(proof)`, no run-time check | `l.cells[i]` after `assert` |

## Lean

```
lake env lean structure/structure.lean    # from the top folder
```

`Cell` is an ordinary record. `Lattice` holds its cells in one array (struct of arrays) and a proof field `size_ok`. `Lattice.empty` must provide the proof, here by `simp`. `Lattice.get` takes an index of type `Fin (width * height)` and uses `size_ok` to show the array access is in range, so the compiled code has no bounds check. The expected output of each `#eval` line is in the comment next to it.

## C++

```
make && ./structure                    # On Ubuntu 24.04: make CXX=clang++ STDLIB=-stdlib=libc++
```

The same fields. The invariant is established by `make_lattice` and checked by `assert` at run time; nothing prevents another piece of code from resizing `cells` and breaking it. The expected output is in the comments next to each line.

## Where they differ

Lean's proof field makes an invalid `Lattice` impossible to construct. In C++ the invariant is a convention, checked at run time, and it can be broken by any code with access to the fields. At run time the proof field costs nothing: proofs are erased by the compiler.

## Exercises

1. Add `Lattice.set` that returns a new lattice and keeps `size_ok`.
2. Write the C++ `Lattice` with private fields and a member function; compare with the data-oriented version.

## References

- [Functional Programming in Lean](https://lean-lang.org/functional_programming_in_lean/), chapter Structures
- [cppreference: aggregate initialisation](https://en.cppreference.com/w/cpp/language/aggregate_initialization)

## See also

- [array](../array/)
- [immutability](../immutability/)
- prog-cpp-toolbox: [aos-soa](https://github.com/christen-group/prog-cpp-toolbox/tree/main/aos-soa)
