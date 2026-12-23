/-! # termination: `termination_by` and `partial` in Lean, loops that may not end in C++

Lean accepts a recursive function only if it can see that the recursion ends.
That is what makes Lean functions total, and theorems about them meaningful. -/

-- Structural recursion: the argument gets smaller (n + 1 to n); accepted automatically.
def fact : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * fact n

#eval fact 10           -- 3628800

-- Euclid's algorithm: the second argument decreases, but not structurally.
-- `termination_by` names the measure, and `decreasing_by` proves that it decreases.
def gcd (a b : Nat) : Nat :=
  if _hb : b = 0 then a else gcd b (a % b)
termination_by b
decreasing_by exact Nat.mod_lt a (Nat.pos_of_ne_zero _hb)

#eval gcd 84 36         -- 12

-- The Collatz iteration may or may not end for every start value: nobody knows.
-- `partial` lets Lean run the function, but nothing can be proved about it.
partial def collatzSteps (n : Nat) (steps : Nat := 0) : Nat :=
  if n ≤ 1 then steps
  else if n % 2 = 0 then collatzSteps (n / 2) (steps + 1)
  else collatzSteps (3 * n + 1) (steps + 1)

#eval collatzSteps 27   -- 111
