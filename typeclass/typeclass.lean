/-! # typeclass: `class` and `instance` in Lean, concepts in C++

A type class names an interface (operations a type must provide); instances say how
particular types provide it. Generic functions can then require the interface. -/

structure Circle where
  r : Float

structure Rect where
  w : Float
  h : Float

class HasArea (α : Type) where
  area : α → Float

instance : HasArea Circle where
  area c := 3.141592653589793 * c.r * c.r

instance : HasArea Rect where
  area r := r.w * r.h

-- `[HasArea α]` requires an instance; Lean finds it from the type.
def totalArea {α : Type} [HasArea α] (xs : List α) : Float :=
  xs.foldl (fun acc x => acc + HasArea.area x) 0

#eval totalArea [Rect.mk 2 3, Rect.mk 1 1]   -- 7.000000
#eval totalArea [Circle.mk 1]                -- 3.141593

-- The standard library uses classes for operators: `+` on a new type.
structure V2 where
  x : Int
  y : Int
  deriving Repr

instance : Add V2 where
  add a b := ⟨a.x + b.x, a.y + b.y⟩

#eval (V2.mk 1 2 + V2.mk 3 4)                -- { x := 4, y := 6 }
