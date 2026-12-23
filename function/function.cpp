// function: free functions and lambdas in C++, def and fun in Lean
#include <cstdint>
#include <functional>
#include <limits>
#include <print>

// A free function. Nothing in C++ forces it to be pure: it could print, write a
// global or read input. constexpr allows calls at compile time.
constexpr double area(double w, double h) { return w * h; }

constexpr unsigned add_n(unsigned n, unsigned x) { return x + n; }

// A function that takes a function: a template parameter accepts any callable.
constexpr unsigned apply_twice(auto f, unsigned x) { return f(f(x)); }

int main() {
    std::println("{}", area(2.0, 3.5));                       // 7

    // An anonymous function (lambda).
    std::println("{}", [](unsigned x) { return x + 1; }(41));  // 42

    // Partial application: fix the first argument.
    auto add_three = std::bind_front(add_n, 3u);
    std::println("{}", add_three(4u));                        // 7
    std::println("{}", apply_twice(add_three, 1u));           // 7

    // Unsigned types wrap around; signed overflow would be undefined behaviour.
    std::uint64_t big = std::numeric_limits<std::uint64_t>::max();
    std::println("{}", big + 1);                              // 0
}
