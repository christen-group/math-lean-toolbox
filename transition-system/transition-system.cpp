// transition-system: a state-update function in C++, CSLib's labelled transition
// system in Lean. Rule 184 on a ring of 8 cells: an occupied cell (1) moves its
// content one cell to the right if that cell is empty.
#include <array>
#include <bit>
#include <cstdint>
#include <print>
#include <string>

using Ring = std::uint8_t;   // 8 cells as 8 bits; bit i = cell i

constexpr bool cell(Ring s, int i) { return (s >> ((i + 8) % 8)) & 1u; }

// One synchronous update: a deterministic transition is just a function.
constexpr Ring step(Ring s) {
    Ring t = 0;
    for (int i = 0; i < 8; ++i) {
        const bool next = cell(s, i) ? cell(s, i + 1) : cell(s, i - 1);
        t |= static_cast<Ring>(next << i);
    }
    return t;
}

std::string show(Ring s) {
    std::string out;
    for (int i = 0; i < 8; ++i) out += cell(s, i) ? '#' : '.';
    return out;
}

// The number of occupied cells is conserved: checked for all 256 configurations at compile time.
consteval bool occupied_conserved() {
    for (unsigned s = 0; s < 256; ++s)
        if (std::popcount(step(static_cast<Ring>(s))) != std::popcount(static_cast<Ring>(s)))
            return false;
    return true;
}
static_assert(occupied_conserved());

int main() {
    Ring s = 0b00000111;   // three adjacent occupied cells: ###.....
    for (int k = 0; k < 4; ++k) {
        std::println("{}", show(s));   // ###..... / ##.#.... / #.#.#... / .#.#.#..
        s = step(s);
    }
}
