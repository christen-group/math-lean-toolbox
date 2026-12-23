/-! # structure: `structure` in Lean, `struct` in C++ -/

-- A record of named fields.
structure Cell where
  x : Nat
  y : Nat
  alive : Bool
  deriving Repr

def c : Cell := { x := 2, y := 3, alive := true }
#eval c.x                               -- 2
#eval { c with alive := false }         -- a new Cell; c is unchanged

-- Data-oriented layout: one structure holding arrays (struct of arrays),
-- and a field that is a proof. Every `Lattice` value carries the guarantee
-- that it has exactly width * height cells; no run-time check is needed.
structure Lattice where
  width : Nat
  height : Nat
  cells : Array Bool
  size_ok : cells.size = width * height

def Lattice.empty (w h : Nat) : Lattice :=
  { width := w, height := h, cells := Array.replicate (w * h) false, size_ok := by simp }

-- Reading a cell: the index is in range because of `size_ok`, so the access needs no check.
def Lattice.get (l : Lattice) (i : Fin (l.width * l.height)) : Bool :=
  l.cells[i.val]'(by rw [l.size_ok]; exact i.isLt)

#eval (Lattice.empty 4 3).cells.size    -- 12
#eval (Lattice.empty 4 3).get ⟨5, by decide⟩   -- false
