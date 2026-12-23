/-! # enum: an inductive type without arguments in Lean, `enum class` in C++ -/

-- A type with exactly three values.
inductive Phase where
  | ordered
  | critical
  | disordered
  deriving Repr, DecidableEq

-- Pattern matching must cover every case, or Lean rejects the definition.
def Phase.next : Phase → Phase
  | .ordered    => .critical
  | .critical   => .disordered
  | .disordered => .ordered

def Phase.toNat : Phase → Nat
  | .ordered => 0
  | .critical => 1
  | .disordered => 2

#eval Phase.ordered.next          -- Phase.critical
#eval Phase.critical.toNat        -- 1
#eval Phase.ordered == .critical  -- false

-- A property proved for every value, by checking all three.
theorem next_three_times (p : Phase) : p.next.next.next = p := by
  cases p <;> rfl
