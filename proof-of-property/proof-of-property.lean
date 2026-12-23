/-! # proof-of-property: a `theorem` in Lean, `static_assert` and tests in C++ -/

def double (n : Nat) : Nat := n + n

-- A test checks particular values.
#eval (List.range 6).map double            -- [0, 2, 4, 6, 8, 10]
example : double 21 = 42 := rfl            -- checked by computation

-- A theorem checks every value at once. `omega` decides linear arithmetic on Nat and Int.
theorem double_even (n : Nat) : double n % 2 = 0 := by
  unfold double; omega

theorem double_monotone {a b : Nat} (h : a ≤ b) : double a ≤ double b := by
  unfold double; omega

-- Proofs can be used in later proofs, like functions.
theorem double_double_even (n : Nat) : double (double n) % 2 = 0 := double_even (double n)

-- A false claim is rejected: uncomment to see Lean's error.
-- theorem wrong (n : Nat) : double n % 4 = 0 := by unfold double; omega

-- `sorry` would close any proof and mark it as unproven; check for it with:
#print axioms double_even
-- depends on axioms: [propext, Classical.choice, Quot.sound], Lean's three standard
-- axioms (used inside omega); a proof with `sorry` would also list `sorryAx`.
