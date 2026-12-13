import Mathlib

namespace PublicLeanLab

/-- Convert a cardinality bound through an intermediate natural number
to a bound on the exponent. -/
theorem exponent_le_of_card_bounds {q r b n : ℕ} (hq : 1 < q)
    (h₁ : q ^ r ≤ n) (h₂ : n ≤ q ^ b) : r ≤ b := by
  by_contra h
  exact (not_lt_of_ge (h₁.trans h₂))
    (Nat.pow_lt_pow_right hq (Nat.lt_of_not_ge h))

/-- A product of two bounds with a common base adds the exponents. -/
theorem exponent_le_of_product_bounds {q r b c n x y : ℕ}
    (hq : 1 < q) (hr : q ^ r ≤ n) (hn : n ≤ x * y)
    (hx : x ≤ q ^ b) (hy : y ≤ q ^ c) : r ≤ b + c := by
  apply exponent_le_of_card_bounds hq hr
  calc
    n ≤ x * y := hn
    _ ≤ q ^ b * q ^ c := Nat.mul_le_mul hx hy
    _ = q ^ (b + c) := (pow_add q b c).symm

/-- Multiplying both exponents by a positive integer preserves the bound. -/
theorem exponent_le_of_scaled_card_bounds {q r b e n : ℕ}
    (hq : 1 < q) (he : 0 < e)
    (h₁ : q ^ (e * r) ≤ n) (h₂ : n ≤ q ^ (e * b)) : r ≤ b := by
  have h := exponent_le_of_card_bounds hq h₁ h₂
  by_contra hnot
  exact (not_lt_of_ge h) (Nat.mul_lt_mul_of_pos_left (Nat.lt_of_not_ge hnot) he)

#print axioms exponent_le_of_card_bounds
#print axioms exponent_le_of_product_bounds
#print axioms exponent_le_of_scaled_card_bounds

end PublicLeanLab
