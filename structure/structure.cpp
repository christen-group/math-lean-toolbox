// structure: struct in C++, structure in Lean
#include <cassert>
#include <cstddef>
#include <print>
#include <vector>

// A record of named fields: a plain aggregate, no constructor needed.
struct Cell {
    unsigned x;
    unsigned y;
    bool alive;
};

// Data-oriented layout: one struct holding arrays (struct of arrays) and free
// functions working on it. The size invariant cannot be part of the type; it is
// established by the function that builds the value and checked with assert.
struct Lattice {
    std::size_t width;
    std::size_t height;
    std::vector<bool> cells;
};

Lattice make_lattice(std::size_t w, std::size_t h) { return {w, h, std::vector<bool>(w * h, false)}; }

bool get(const Lattice& l, std::size_t i) {
    assert(l.cells.size() == l.width * l.height);   // the invariant, checked at run time
    assert(i < l.cells.size());
    return l.cells[i];
}

int main() {
    const Cell c{.x = 2, .y = 3, .alive = true};   // designated initialisers (C++20)
    std::println("{}", c.x);                        // 2
    Cell d = c;
    d.alive = false;                                // a copy; c is unchanged
    std::println("{} {}", c.alive, d.alive);        // true false

    const Lattice l = make_lattice(4, 3);
    std::println("{}", l.cells.size());             // 12
    std::println("{}", get(l, 5));                  // false
}
