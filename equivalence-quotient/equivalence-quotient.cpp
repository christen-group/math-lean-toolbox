// equivalence-quotient: a canonical-representative table in C++,
// Setoid and Quotient in Lean.
//
// A pattern is a row of three cells, each 0 or 1, coded as 0..7 (bit 2 = left cell).
// Two patterns are equivalent if one is the mirror image of the other; each class is
// represented by its smallest member. The table is computed and checked at compile time.
#include <algorithm>
#include <array>
#include <cstdint>
#include <print>

using Pattern = std::uint8_t;

constexpr Pattern mirror(Pattern x) {
    return static_cast<Pattern>(((x & 1u) << 2) | (x & 2u) | (x >> 2));
}

constexpr Pattern canon(Pattern x) { return std::min(x, mirror(x)); }

constexpr bool mirrored(Pattern x, Pattern y) { return y == x || y == mirror(x); }

// The lookup table, filled at compile time.
constexpr std::array<Pattern, 8> canon_table = [] {
    std::array<Pattern, 8> t{};
    for (Pattern x = 0; x < 8; ++x) t[x] = canon(x);
    return t;
}();

// The same properties as in Lean, checked for all patterns, but only at this size:
// equivalence, soundness and completeness of canon.
consteval bool check_all() {
    for (Pattern x = 0; x < 8; ++x) {
        if (!mirrored(x, x)) return false;                        // reflexive
        if (!mirrored(x, canon_table[x])) return false;           // sound
        for (Pattern y = 0; y < 8; ++y) {
            if (mirrored(x, y) != mirrored(y, x)) return false;   // symmetric
            if (mirrored(x, y) && canon_table[x] != canon_table[y]) return false;  // complete
            for (Pattern z = 0; z < 8; ++z)
                if (mirrored(x, y) && mirrored(y, z) && !mirrored(x, z)) return false;  // transitive
        }
    }
    return true;
}
static_assert(check_all());

int main() {
    std::array<int, 8> m{};
    for (Pattern x = 0; x < 8; ++x) m[x] = mirror(x);
    std::println("mirror: {}", m);                  // [0, 4, 2, 6, 1, 5, 3, 7]
    std::array<int, 8> c{};
    for (Pattern x = 0; x < 8; ++x) c[x] = canon_table[x];
    std::println("canon:  {}", c);                  // [0, 1, 2, 3, 1, 5, 3, 7]
    std::ranges::sort(c);
    std::println("classes: {}", std::ranges::distance(c.begin(), std::ranges::unique(c).begin()));  // 6
}
