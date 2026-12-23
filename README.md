# math-lean-toolbox

Small, standalone examples of the basic elements of programming, each written twice: once in Lean 4, where the element is a mathematical object that can be reasoned about and proved correct, and once in C++23, where it is implemented close to the hardware. Each entry is one folder with a Lean file, a C++ program, a Makefile and a README that defines the element in computer-science terms, shows both versions side by side, and says what one language guarantees that the other does not.

The toolbox serves a way of working in which a formal definition and its proofs in Lean are implemented directly in C++ aligned to the hardware. Entries that use Mathlib and CSLib show how definitions from these libraries turn into C++ code.

Entries are added as they come up and are listed alphabetically; the categories below group them by topic. An entry can appear under more than one category.

## Using an entry

C++ side:

```
cd function
make
./function
```

All C++ programs need C++23: Apple clang (Xcode 16 or later), Clang 18 or later with libc++, or GCC 15 or later. On Ubuntu 24.04 build with `make CXX=clang++ STDLIB=-stdlib=libc++` (install `clang`, `libc++-18-dev` and `libc++abi-18-dev`). `make` in the top folder builds every entry.

Lean side: install Lean with [elan](https://github.com/leanprover/elan), then, once, in the top folder:

```
lake exe cache get    # downloads prebuilt Mathlib instead of compiling it for hours
make lean             # builds the needed Mathlib and CSLib modules, checks every entry
```

A single entry: `lake env lean function/function.lean`. The `#eval` lines print their results; in an editor with the Lean extension (VS Code), the results and the proof state appear next to the code. The Lean version is fixed in `lean-toolchain` to the one CSLib uses, and Mathlib comes with CSLib.

`make check` checks that this list matches the folders.

## Entries by category

### Types and data

- [array](array/): `Array` and `Vector` / `std::vector` and `std::array`
- [enum](enum/): inductive type without arguments / `enum class`
- [option](option/): `Option` / `std::optional`
- [structure](structure/): `structure`, fields that are proofs / `struct`
- [sum-type](sum-type/): `inductive` with arguments / `std::variant`

### Functions and control flow

- [function](function/): total, pure functions, lambdas, currying / free functions, lambdas, `std::bind_front`
- [immutability](immutability/): `let`, shadowing, structure update / `const`, copies and references
- [loop](loop/): recursion, `for` in `Id.run do`, folds / `for` loops, `std::ranges::fold_left`
- [termination](termination/): structural recursion, `termination_by`, `partial` / loops that may not end

### Generic programming

- [generic](generic/): implicit type arguments / templates
- [typeclass](typeclass/): `class` and `instance` / concepts and overloading

### Proof and verification

- [equivalence-quotient](equivalence-quotient/): equivalence relation, canonical representative, `Quotient` / lookup table checked with `static_assert`
- [proof-of-property](proof-of-property/): `theorem`, `omega`, `#print axioms` / `static_assert`, `assert`
- [termination](termination/): proving that recursion ends

### From Mathlib and CSLib to C++

- [equivalence-quotient](equivalence-quotient/): Mathlib's `Setoid.ker` / a canonical-representative table
- [transition-system](transition-system/): CSLib's labelled transition system `LTS` / a state-update function (rule 184)

## Adding an entry

1. Create a folder named after the element, in lower case with hyphens.
2. Copy [ENTRY_TEMPLATE.md](ENTRY_TEMPLATE.md) to the folder as `README.md` and fill in every section; add `name.lean`, `name.cpp` and a Makefile (copy one from an existing entry).
3. Add a line under each fitting category above, keeping each list alphabetical.
4. Run `make check`, `make` and `make lean`.

## See also

[prog-cpp-toolbox](https://github.com/christen-group/prog-cpp-toolbox): the tools behind fast and reproducible C++ (data layout, measurement, hardware performance).

## Licence

MIT, see [LICENSE](LICENSE).
