// immutability: const and copies in C++, values and let in Lean
#include <print>

struct Point {
    int x;
    int y;
};

// Taking a reference allows the function to change the caller's object.
void move_right(Point& p) { p.x += 1; }

int main() {
    const int x = 5;
    // x = 6;              // error: x is const
    const int y = x + 1;
    std::println("{}", y);                       // 6

    // Ordinary mutation in a loop.
    int s = 0;
    for (int i = 0; i < 10; ++i) s += i;
    std::println("{}", s);                       // 45

    // A copy is independent; changing it leaves the original unchanged.
    const Point p{1, 2};
    Point q = p;
    q.x = 10;
    std::println("({},{}) ({},{})", p.x, p.y, q.x, q.y);   // (1,2) (10,2)

    // Through a reference, a change is visible to everyone who holds it.
    Point r{1, 2};
    Point& alias = r;
    move_right(alias);
    std::println("({},{})", r.x, r.y);           // (2,2)
}
