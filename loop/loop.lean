/-! # loop: recursion, `for` and folds in Lean, `for` loops and folds in C++

The same sum 0 + 1 + ... + (n - 1), written three ways. -/

-- 1. Recursion: the function calls itself on a smaller argument.
def sumRec : Nat → Nat
  | 0 => 0
  | n + 1 => sumRec n + n

-- 2. A `for` loop inside `Id.run do` (see immutability for `let mut`).
def sumFor (n : Nat) : Nat := Id.run do
  let mut s := 0
  for i in [0:n] do
    s := s + i
  return s

-- 3. A fold: combine the elements of a list from the left with a function.
def sumFold (n : Nat) : Nat := (List.range n).foldl (· + ·) 0

#eval (sumRec 10, sumFor 10, sumFold 10)   -- (45, 45, 45)

-- All three agree for every n: proved once, here for recursion against the closed form.
theorem sumRec_closed (n : Nat) : 2 * sumRec n = n * (n - 1) := by
  induction n with
  | zero => rfl
  | succ k ih =>
    simp only [sumRec, Nat.add_sub_cancel]
    rw [Nat.mul_add, ih]                 -- use the induction hypothesis
    cases k with
    | zero => rfl
    | succ j => grind                   -- the remaining equation of polynomials
