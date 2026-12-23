import Cslib.Foundations.Semantics.LTS.Basic

/-! # transition-system: CSLib's labelled transition system in Lean, a state-update
function in C++

A cellular automaton is a transition system: its states are lattice configurations,
and one time step takes a configuration to the next. Here: rule 184
on a ring of 8 cells, the standard cellular-automaton model of traffic flow on a one-lane
ring road. A car (occupied cell, true) moves one cell to the right if the road ahead is
free (the cell to the right is empty). -/

open Cslib

abbrev Ring := Fin 8 → Bool

-- One synchronous update of all cells. `i + 1` and `i - 1` wrap around the ring.
def step (s : Ring) : Ring := fun i =>
  if s i then s (i + 1)          -- a car stays if the car ahead blocks it (occupied cell, occupied cell to the right)
  else s (i - 1)                 -- a free place receives the car from behind, if any (empty cell, occupied cell to the left)

def render (s : Ring) : String :=
  String.ofList ((List.finRange 8).map fun i => if s i then '#' else '.')

def start : Ring := fun i => i.val < 3   -- a jam of three cars (three adjacent occupied cells): ###.....

#eval (List.range 4).map fun k => render (step^[k] start)
-- ["###.....", "##.#....", "#.#.#...", ".#.#.#.."]

-- The same dynamics as a labelled transition system in CSLib. There is one kind of
-- transition (label `Unit`): from s to step s.
def ca : LTS Ring Unit where
  Tr s _ s' := s' = step s

-- Every state has exactly one successor: the system is deterministic.
instance : ca.Deterministic where
  deterministic _ _ _ _ h₁ h₂ := h₁.trans h₂.symm

-- A multistep transition: two steps lead from s to step (step s).
example (s : Ring) : ca.MTr s [(), ()] (step (step s)) :=
  .stepL rfl (.stepL rfl .refl)

-- Cars are neither created nor removed (the number of occupied cells is conserved): a property of `step` checked for all 2^8 configurations.
-- `ofCode n` is the configuration whose cells are the bits of n, as in the C++ code.
def occupied (s : Ring) : Nat := ((List.finRange 8).filter s).length
def ofCode (n : Fin 256) : Ring := fun i => n.val.testBit i.val

-- `decide +kernel` lets the Lean kernel evaluate all 256 cases directly.
theorem occupied_conserved : ∀ n : Fin 256, occupied (step (ofCode n)) = occupied (ofCode n) := by
  decide +kernel
