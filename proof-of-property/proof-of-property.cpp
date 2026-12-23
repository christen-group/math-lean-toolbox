// proof-of-property: static_assert and tests in C++, a theorem in Lean
#include <cassert>
#include <print>

constexpr unsigned twice(unsigned n) { return n + n; }

// static_assert checks one value at compile time.
static_assert(twice(21) == 42);

// A consteval loop checks many values at compile time, but still only finitely many,
// and unsigned arithmetic wraps, so the claim is about unsigned, not about all numbers.
consteval bool even_up_to(unsigned limit) {
    for (unsigned n = 0; n < limit; ++n)
        if (twice(n) % 2 != 0) return false;
    return true;
}
static_assert(even_up_to(100'000));

int main() {
    // A run-time test: assert is removed when compiled with -DNDEBUG.
    for (unsigned a = 0; a < 1000; ++a)
        for (unsigned b = a; b < 1000; ++b)
            assert(twice(a) <= twice(b));
    std::println("tests passed for a <= b < 1000");
}
