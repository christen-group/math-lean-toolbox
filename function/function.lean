/-! # function: `def` and `fun` in Lean, free functions and lambdas in C++ -/

-- A function from two numbers to a number. Every Lean function is total
-- (defined for every input) and pure (no side effects): same input, same output.
def area (w h : Float) : Float := w * h

#eval area 2.0 3.5          -- 7.000000

-- An anonymous function (lambda).
#eval (fun x : Nat => x + 1) 41        -- 42

-- Functions take one argument at a time ("currying"):
-- `addN 3` is itself a function, waiting for the second number.
def addN (n x : Nat) : Nat := x + n
def addThree : Nat → Nat := addN 3
#eval addThree 4                        -- 7

-- Functions are values: they can be passed to other functions.
def applyTwice (f : Nat → Nat) (x : Nat) : Nat := f (f x)
#eval applyTwice addThree 1             -- 7

-- `Nat` has no upper bound, so `x + 1` never overflows.
-- Fixed-width types such as `UInt64` wrap around like unsigned C++ types.
#eval (18446744073709551615 : UInt64) + 1   -- 0
#eval (18446744073709551615 : Nat) + 1      -- 18446744073709551616
