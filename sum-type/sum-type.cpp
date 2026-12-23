// sum-type: std::variant in C++, inductive with arguments in Lean
#include <cstdint>
#include <memory>
#include <numbers>
#include <print>
#include <variant>
#include <vector>

struct Circle { double r; };
struct Rect { double w, h; };
using Shape = std::variant<Circle, Rect>;

// One lambda per alternative, combined into one callable.
template <class... Fs> struct overloaded : Fs... { using Fs::operator()...; };

double area(const Shape& s) {
    // std::visit fails to compile if an alternative is not handled.
    return std::visit(overloaded{
        [](const Circle& c) { return std::numbers::pi * c.r * c.r; },
        [](const Rect& r) { return r.w * r.h; },
    }, s);
}

// A recursive sum type needs indirection (pointers) in C++.
struct Expr;
struct Num { std::int64_t n; };
struct Add { std::unique_ptr<Expr> a, b; };
struct Mul { std::unique_ptr<Expr> a, b; };
struct Expr { std::variant<Num, Add, Mul> v; };

std::int64_t eval(const Expr& e) {
    return std::visit(overloaded{
        [](const Num& x) { return x.n; },
        [](const Add& x) { return eval(*x.a) + eval(*x.b); },
        [](const Mul& x) { return eval(*x.a) * eval(*x.b); },
    }, e.v);
}

std::unique_ptr<Expr> num(std::int64_t n) { return std::make_unique<Expr>(Expr{Num{n}}); }

int main() {
    const std::vector<Shape> shapes{Circle{1.0}, Rect{2.0, 3.0}};
    for (const auto& s : shapes) std::println("{:.6f}", area(s));   // 3.141593 6.000000

    const Expr e{Add{num(2), std::make_unique<Expr>(Expr{Mul{num(3), num(4)}})}};
    std::println("{}", eval(e));                                    // 14
}
