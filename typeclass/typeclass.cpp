// typeclass: concepts in C++, class and instance in Lean
#include <concepts>
#include <numbers>
#include <print>
#include <vector>

struct Circle { double r; };
struct Rect { double w, h; };

// The "instances": free functions, found by overload resolution (data-oriented style).
constexpr double area(const Circle& c) { return std::numbers::pi * c.r * c.r; }
constexpr double area(const Rect& r) { return r.w * r.h; }

// The "class": a concept states which operations a type must provide.
template <class T>
concept HasArea = requires(const T& t) {
    { area(t) } -> std::convertible_to<double>;
};

// A constrained template: only types satisfying HasArea are accepted.
template <HasArea T>
double total_area(const std::vector<T>& xs) {
    double acc = 0;
    for (const auto& x : xs) acc += area(x);
    return acc;
}

// Operators: + on a new type.
struct V2 { long x, y; };
constexpr V2 operator+(V2 a, V2 b) { return {a.x + b.x, a.y + b.y}; }

static_assert(HasArea<Rect>);
static_assert(!HasArea<int>);

int main() {
    std::println("{:.6f}", total_area(std::vector<Rect>{{2, 3}, {1, 1}}));   // 7.000000
    std::println("{:.6f}", total_area(std::vector<Circle>{{1}}));            // 3.141593
    const V2 v = V2{1, 2} + V2{3, 4};
    std::println("{} {}", v.x, v.y);                                         // 4 6
}
