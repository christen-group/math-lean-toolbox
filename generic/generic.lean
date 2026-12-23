/-! # generic: implicit type arguments in Lean, templates in C++ -/

-- `α` and `β` are type parameters in curly braces: Lean infers them from the arguments.
def swap {α β : Type} (p : α × β) : β × α := (p.2, p.1)

#eval swap (1, "one")              -- ("one", 1)

-- A generic function on lists with a default value for the empty list.
def firstOr {α : Type} (xs : List α) (default : α) : α :=
  match xs with
  | [] => default
  | x :: _ => x

#eval firstOr [3, 1, 2] 0          -- 3
#eval firstOr ([] : List String) "none"   -- "none"

-- A generic data type: a pair of values of the same type.
structure Both (α : Type) where
  first : α
  second : α
  deriving Repr

def Both.map {α β : Type} (f : α → β) (b : Both α) : Both β := ⟨f b.first, f b.second⟩

#eval (Both.mk 2 3).map (· * 10)   -- { first := 20, second := 30 }

-- A property that holds for every type at once, proved once.
theorem swap_swap {α β : Type} (p : α × β) : swap (swap p) = p := rfl
