// enum: enum class in C++, an inductive type without arguments in Lean
#include <cstdint>
#include <print>
#include <string_view>
#include <utility>

// A type with three named values, stored as one byte.
enum class Phase : std::uint8_t { ordered, critical, disordered };

// A switch without default: -Wall warns if a case is missing (a warning, not an error).
constexpr Phase next(Phase p) {
    switch (p) {
        case Phase::ordered:    return Phase::critical;
        case Phase::critical:   return Phase::disordered;
        case Phase::disordered: return Phase::ordered;
    }
    std::unreachable();   // any other byte value would be undefined behaviour
}

constexpr std::string_view name(Phase p) {
    switch (p) {
        case Phase::ordered:    return "ordered";
        case Phase::critical:   return "critical";
        case Phase::disordered: return "disordered";
    }
    std::unreachable();
}

// Checked for every value at compile time.
static_assert(next(next(next(Phase::ordered))) == Phase::ordered);
static_assert(next(next(next(Phase::critical))) == Phase::critical);
static_assert(next(next(next(Phase::disordered))) == Phase::disordered);

int main() {
    std::println("{}", name(next(Phase::ordered)));             // critical
    std::println("{}", std::to_underlying(Phase::critical));    // 1
    std::println("{}", Phase::ordered == Phase::critical);      // false
}
