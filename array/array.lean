/-! # array: `Array` in Lean, `std::vector` and `std::array` in C++ -/

-- Build an array of the first `n` squares by pushing one element at a time.
def squares (n : Nat) : Array Nat := Id.run do
  let mut a : Array Nat := #[]
  for i in [0:n] do
    a := a.push (i * i)
  return a

#eval squares 5             -- #[0, 1, 4, 9, 16]
#eval (squares 5).size      -- 5

-- Three ways to read an element.
#eval (squares 5)[2]!       -- 4; `!` panics if the index is out of range
#eval (squares 5)[7]?       -- none; `?` returns an Option
def third (a : Array Nat) (h : 2 < a.size) : Nat := a[2]   -- the proof `h` makes the access safe
#eval third #[0, 1, 4, 9] (by decide)                      -- 4

-- Arrays are values: `set!` returns a new array. When no one else holds the
-- old array, Lean updates it in place instead of copying.
#eval (squares 5).set! 0 100   -- #[100, 1, 4, 9, 16]

-- A fixed-length array: the length is part of the type.
def fixed : Vector Nat 4 := #v[0, 1, 4, 9]
#eval fixed[3]              -- 9, checked at compile time
