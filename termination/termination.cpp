// termination: loops that may not end in C++, termination_by and partial in Lean.
// C++ accepts any recursion or loop; whether it ends is up to the programmer.
#include <cstdint>
#include <print>

constexpr std::uint64_t fact(unsigned n) { return n == 0 ? 1 : n * fact(n - 1); }

constexpr unsigned gcd(unsigned a, unsigned b) { return b == 0 ? a : gcd(b, a % b); }

// Nothing proves that this loop ends for every n (the Collatz problem).
unsigned collatz_steps(std::uint64_t n) {
    unsigned steps = 0;
    while (n > 1) {
        n = n % 2 == 0 ? n / 2 : 3 * n + 1;
        ++steps;
    }
    return steps;
}

static_assert(gcd(84, 36) == 12);

int main() {
    std::println("{}", fact(10));          // 3628800
    std::println("{}", gcd(84, 36));       // 12
    std::println("{}", collatz_steps(27)); // 111
}
