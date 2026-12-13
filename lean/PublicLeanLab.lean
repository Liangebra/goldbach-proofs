import Mathlib

/-! Public-only compilation smoke test. No unpublished proof material. -/

example (a b : ℕ) : a + b = b + a := Nat.add_comm a b

example (x y : ℤ) : (x + y)^2 = x^2 + 2*x*y + y^2 := by ring
