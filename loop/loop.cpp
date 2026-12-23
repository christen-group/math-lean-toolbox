// loop: for loops and folds in C++, recursion, for and folds in Lean.
// The same sum 0 + 1 + ... + (n - 1), written three ways.
#include <algorithm>
#include <functional>
#include <print>
#include <ranges>

// 1. Recursion. Nothing guarantees that the recursion ends (see termination).
constexpr unsigned sum_rec(unsigned n) { return n == 0 ? 0 : sum_rec(n - 1) + (n - 1); }

// 2. A for loop with a mutable accumulator.
constexpr unsigned sum_for(unsigned n) {
    unsigned s = 0;
    for (unsigned i = 0; i < n; ++i) s += i;
    return s;
}

// 3. A fold over a range (C++23).
constexpr unsigned sum_fold(unsigned n) {
    return std::ranges::fold_left(std::views::iota(0u, n), 0u, std::plus{});
}

// Agreement with the closed form, checked at compile time for n < 100 only.
consteval bool check() {
    for (unsigned n = 0; n < 100; ++n) {
        const unsigned closed = n == 0 ? 0 : n * (n - 1) / 2;
        if (sum_rec(n) != closed || sum_for(n) != closed || sum_fold(n) != closed) return false;
    }
    return true;
}
static_assert(check());

int main() { std::println("{} {} {}", sum_rec(10), sum_for(10), sum_fold(10)); }   // 45 45 45
