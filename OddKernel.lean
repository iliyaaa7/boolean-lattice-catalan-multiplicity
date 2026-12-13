import Mathlib.Data.Int.Basic

/-! Local congruence argument for odd Pascal blocks of degree 3 mod 4.
The matrix congruences and the partition into triples are proved in the note. -/
namespace OddKernel

theorem triple (a b c : ℤ)
    (r₀ : (a + b) % 4 = 0)
    (r₂ : (b + 3 * a + 2 * c) % 4 = 0)
    (r₃ : (2 * b) % 4 = 0) :
    a % 2 = 0 ∧ b % 2 = 0 ∧ c % 2 = 0 := by
  omega

theorem noPrimitive {ι : Type} (x : ι → ℤ)
    (cover : ∀ i, (2 * x i) % 4 = 0 ∨
      ∃ j k l, (i = j ∨ i = k ∨ i = l) ∧
        (x j + x k) % 4 = 0 ∧
        (x k + 3 * x j + 2 * x l) % 4 = 0 ∧
        (2 * x k) % 4 = 0)
    (primitive : ∃ i, x i % 2 ≠ 0) : False := by
  obtain ⟨i, hi⟩ := primitive
  rcases cover i with h | ⟨j,k,l,h,r,s,t⟩
  · omega
  have e := triple _ _ _ r s t
  rcases h with rfl | rfl | rfl <;> omega

#print axioms noPrimitive
end OddKernel
