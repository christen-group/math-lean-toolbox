// option: std::optional in C++, Option in Lean
#include <optional>
#include <print>
#include <string>

// A result that may be missing: std::nullopt, or a value.
constexpr std::optional<unsigned> safe_div(unsigned a, unsigned b) {
    if (b == 0) return std::nullopt;
    return a / b;
}

std::string describe(std::optional<unsigned> r) {
    // Nothing forces the check: *r on an empty optional is undefined behaviour.
    return r ? "result " + std::to_string(*r) : "undefined";
}

int main() {
    std::println("{}", safe_div(7, 2).value());          // 3
    std::println("{}", safe_div(7, 0).has_value());      // false
    std::println("{}", describe(safe_div(7, 0)));        // undefined

    // A default value, and chaining (C++23): the chain stops at the first empty result.
    std::println("{}", safe_div(7, 0).value_or(0));      // 0
    auto r = safe_div(100, 5).and_then([](unsigned q) { return safe_div(q, 2); });
    std::println("{}", r.value());                       // 10
    auto s = safe_div(100, 5).and_then([](unsigned q) { return safe_div(q, 0); });
    std::println("{}", s.has_value());                   // false
}
