/-! # immutability: values and `let` in Lean, `const` and copies in C++ -/

-- A name bound with `let` cannot be changed; a new `let` with the same name
-- shadows the old one, it does not modify it.
def shadow : Nat :=
  let x := 5
  let x := x + 1   -- a new x
  x

#eval shadow        -- 6

-- `let mut` inside `do` looks like mutation, but Lean turns it into a chain of
-- new bindings; nothing outside the function can observe the change.
def sumTo (n : Nat) : Nat := Id.run do
  let mut s := 0
  for i in [0:n] do
    s := s + i
  return s

#eval sumTo 10      -- 45

-- Updating a structure creates a new value; the old one is unchanged.
structure Point where
  x : Int
  y : Int
  deriving Repr

def p : Point := { x := 1, y := 2 }
def q : Point := { p with x := 10 }
#eval (p, q)        -- ({ x := 1, y := 2 }, { x := 10, y := 2 })

-- Because values never change, a function's result depends only on its arguments,
-- and equal expressions can always be replaced by each other in proofs.
example : q.y = p.y := rfl
