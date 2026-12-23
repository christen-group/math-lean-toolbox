/-! # option: `Option` in Lean, `std::optional` in C++ -/

-- A result that may be missing: `none`, or `some` value.
def safeDiv (a b : Nat) : Option Nat :=
  if b = 0 then none else some (a / b)

#eval safeDiv 7 2      -- some 3
#eval safeDiv 7 0      -- none

-- Using the result forces handling both cases.
def describe (r : Option Nat) : String :=
  match r with
  | none => "undefined"
  | some v => s!"result {v}"

#eval describe (safeDiv 7 0)   -- "undefined"

-- A default value, and chaining: the chain stops at the first `none`.
#eval (safeDiv 7 0).getD 0                          -- 0
#eval (safeDiv 100 5).bind (fun q => safeDiv q 2)   -- some 10
#eval do                                            -- the same chain in do-notation
  let q ← safeDiv 100 5
  safeDiv q 0                                       -- none
