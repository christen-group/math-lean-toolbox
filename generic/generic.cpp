// generic: templates in C++, implicit type arguments in Lean
#include <print>
#include <string>
#include <utility>
#include <vector>

// A, B are template parameters; the compiler deduces them from the arguments.
template <class A, class B>
constexpr std::pair<B, A> swap_pair(const std::pair<A, B>& p) { return {p.second, p.first}; }

template <class T>
T first_or(const std::vector<T>& xs, T default_value) {
    return xs.empty() ? default_value : xs.front();
}

// A generic data type and a generic function on it.
template <class T>
struct Both {
    T first;
    T second;
};

template <class T, class F>
constexpr auto map(F f, const Both<T>& b) {
    return Both<decltype(f(b.first))>{f(b.first), f(b.second)};
}

// The property, checked for one choice of types only; each instantiation is separate code.
static_assert(swap_pair(swap_pair(std::pair{1, 2.5})) == std::pair{1, 2.5});

int main() {
    auto p = swap_pair(std::pair{1, std::string{"one"}});
    std::println("({}, {})", p.first, p.second);                  // (one, 1)
    std::println("{}", first_or(std::vector{3, 1, 2}, 0));         // 3
    std::println("{}", first_or(std::vector<std::string>{}, std::string{"none"}));  // none
    auto b = map([](int x) { return x * 10; }, Both<int>{2, 3});
    std::println("{} {}", b.first, b.second);                     // 20 30
}
