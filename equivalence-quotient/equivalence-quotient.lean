import Mathlib.Order.Setoid.Basic

/-! # equivalence-quotient: `Setoid` and `Quotient` in Lean, a canonical-representative
table in C++

A motif here is a row of three cells, each 0 or 1, coded as a number 0..7
(bit 2 = left cell, bit 0 = right cell). Two motifs are equivalent if one is the
mirror image of the other. Each equivalence class is represented by its smallest
member, the canonical representative. -/

-- Mirror image: swap the left and the right bit.
def mirror (x : Fin 8) : Fin 8 :=
  ⟨((x.val &&& 1) <<< 2 ||| (x.val &&& 2) ||| (x.val >>> 2)) % 8, Nat.mod_lt _ (by decide)⟩

#eval (List.finRange 8).map mirror   -- [0, 4, 2, 6, 1, 5, 3, 7]

-- The canonical representative: the smaller of a motif and its mirror image.
def canon (x : Fin 8) : Fin 8 := min x (mirror x)

#eval (List.finRange 8).map canon    -- [0, 1, 2, 3, 1, 5, 3, 7]

-- The equivalence relation ("orbit equivalence" under mirroring).
def Mirrored (x y : Fin 8) : Prop := y = x ∨ y = mirror x

-- It is reflexive, symmetric and transitive. With only 8 motifs, each property
-- is proved by checking every case (`decide`): an exhaustive machine-checked proof.
theorem mirrored_refl : ∀ x : Fin 8, Mirrored x x := by
  unfold Mirrored; decide
theorem mirrored_symm : ∀ x y : Fin 8, Mirrored x y → Mirrored y x := by
  unfold Mirrored; decide
theorem mirrored_trans : ∀ x y z : Fin 8, Mirrored x y → Mirrored y z → Mirrored x z := by
  unfold Mirrored; decide

theorem mirrored_equivalence : Equivalence Mirrored :=
  ⟨mirrored_refl, fun h => mirrored_symm _ _ h, fun h₁ h₂ => mirrored_trans _ _ _ h₁ h₂⟩

instance motifSetoid : Setoid (Fin 8) := ⟨Mirrored, mirrored_equivalence⟩

-- Soundness: the canonical representative is equivalent to the motif.
theorem canon_sound : ∀ x : Fin 8, Mirrored x (canon x) := by
  unfold Mirrored canon; decide

-- Completeness: equivalent motifs have the same canonical representative.
theorem canon_complete : ∀ x y : Fin 8, Mirrored x y → canon x = canon y := by
  unfold Mirrored canon; decide

-- Together: two motifs are equivalent exactly when their representatives agree.
-- Mathlib calls the relation "same value under canon" the kernel of canon, `Setoid.ker canon`.
theorem mirrored_iff_ker : ∀ x y : Fin 8, Mirrored x y ↔ Setoid.ker canon x y := by
  simp only [Setoid.ker_def]; unfold Mirrored canon; decide

-- The quotient type: one value per equivalence class.
def Motif := Quotient motifSetoid

-- A function on motifs that respects the equivalence lifts to the quotient.
-- This is the formal statement that the C++ lookup table is well defined.
def Motif.canon : Motif → Fin 8 := Quotient.lift _root_.canon canon_complete

#eval Motif.canon (Quotient.mk motifSetoid 4)   -- 1
#eval (List.finRange 8).map canon |>.eraseDups |>.length   -- 6 classes
