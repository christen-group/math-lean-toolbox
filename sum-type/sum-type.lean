/-! # sum-type: `inductive` with arguments in Lean, `std::variant` in C++

A value of a sum type is exactly one of several alternatives, each with its own data. -/

inductive Shape where
  | circle (r : Float)
  | rect (w h : Float)
  deriving Repr

-- Pattern matching covers every alternative; a missing case is an error.
def Shape.area : Shape → Float
  | .circle r => 3.141592653589793 * r * r
  | .rect w h => w * h

def shapes : List Shape := [.circle 1.0, .rect 2.0 3.0]
#eval shapes.map Shape.area             -- [3.141593, 6.000000]

-- Recursive sum types define trees, lists and expressions.
inductive Expr where
  | num (n : Int)
  | add (a b : Expr)
  | mul (a b : Expr)

def Expr.eval : Expr → Int
  | .num n => n
  | .add a b => a.eval + b.eval
  | .mul a b => a.eval * b.eval

#eval (Expr.add (.num 2) (.mul (.num 3) (.num 4))).eval   -- 14
