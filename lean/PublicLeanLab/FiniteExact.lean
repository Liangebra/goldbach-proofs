import Mathlib

namespace PublicLeanLab

/-- Finiteness of the middle group follows from exactness and finite endpoints;
a natural cardinality inequality alone would not imply this. -/
theorem finite_middle_of_exact {A B C : Type*}
    [AddGroup A] [AddGroup B] [AddGroup C] [Finite A] [Finite C]
    (f : A →+ B) (g : B →+ C)
    (h : ∀ y : B, g y = 0 → ∃ x : A, f x = y) : Finite B := by
  classical
  let z (b : B) : g.range := ⟨g b, ⟨b, rfl⟩⟩
  let lift (c : g.range) : B := c.property.choose
  have hlift (c : g.range) : g (lift c) = c.val := c.property.choose_spec
  have hz (b : B) : g (b - lift (z b)) = 0 := by
    rw [map_sub, hlift]
    change g b - g b = 0
    exact sub_self _
  let a (b : B) : A := (h (b - lift (z b)) (hz b)).choose
  have ha (b : B) : f (a b) = b - lift (z b) :=
    (h (b - lift (z b)) (hz b)).choose_spec
  apply Finite.of_injective (fun b : B => (a b, g b))
  intro b c he
  have h1 : a b = a c := congrArg Prod.fst he
  have h2 : g b = g c := congrArg Prod.snd he
  have h3 : z b = z c := Subtype.ext h2
  calc
    b = f (a b) + lift (z b) := by rw [ha, sub_add_cancel]
    _ = f (a c) + lift (z c) := by rw [h1, h3]
    _ = c := by rw [ha, sub_add_cancel]

#print axioms finite_middle_of_exact
end PublicLeanLab
