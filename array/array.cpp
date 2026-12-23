// array: std::vector and std::array in C++, Array and Vector in Lean
#include <array>
#include <cstddef>
#include <print>
#include <stdexcept>
#include <vector>

// Build a vector of the first n squares by pushing one element at a time.
std::vector<std::size_t> squares(std::size_t n) {
    std::vector<std::size_t> a;
    a.reserve(n);                       // one allocation instead of several
    for (std::size_t i = 0; i < n; ++i) a.push_back(i * i);
    return a;
}

int main() {
    const auto a = squares(5);
    std::println("{}", a);              // [0, 1, 4, 9, 16]
    std::println("{}", a.size());       // 5

    // Three ways to read an element.
    std::println("{}", a[2]);           // 4; no check, out of range is undefined behaviour
    try {
        std::println("{}", a.at(7));    // checked, throws
    } catch (const std::out_of_range&) {
        std::println("a.at(7): out of range");
    }

    // Copy and change: the copy is independent of the original.
    auto b = a;
    b[0] = 100;
    std::println("{} {}", a, b);        // [0, 1, 4, 9, 16] [100, 1, 4, 9, 16]

    // A fixed-length array: the length is part of the type.
    constexpr std::array<std::size_t, 4> fixed{0, 1, 4, 9};
    static_assert(fixed[3] == 9);       // checked at compile time
    std::println("{}", fixed[3]);
}
