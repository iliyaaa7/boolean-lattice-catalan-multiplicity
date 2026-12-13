import Mathlib.Data.Finset.Card
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
MO 369515, Question 1. Scalar estimates and factor-count propagation.
The spectral and rational invariant-space arguments are in the accompanying note.
-/
namespace BooleanFactors

theorem overlap_bound (r : ℝ) (hr : 0 ≤ r) (eq : 5*r^2 = 4)
    (n : ℕ) (hn : 9 ≤ n) : 5*r^n < 2 := by
  have small : r < 9/10 := by nlinarith
  induction n, hn using Nat.le_induction with
  | base =>
    have h : r^2 = 4/5 := by linarith
    rw [show r^9 = (r^2)^4*r by ring,h]
    linarith
  | succ n _ ih =>
    rw [pow_succ,← mul_assoc]
    nlinarith [show 0 ≤ r^n from pow_nonneg hr n]

theorem gap (p : ℝ) (hp : 0 < p) (eq : p^2 = p+1) :
    6 < p^4 := by
  have a : 3/2 < p := by nlinarith
  rw [show p^4 = (p^2)^2 by ring,eq]
  nlinarith

/-- B is the positive numerator for the negative Rayleigh test,
D the squared norm (both divided by two). The bound is for the
complement-even sector two ranks earlier. -/
theorem rayleigh_gap (p r b : ℝ) (hp : 0 < p) (eq : p^2 = p+1)
    (hr : 0 ≤ r) (er : 5*r^2 = 4) (hb : 0 ≤ b)
    (n : ℕ) (hn : 9 ≤ n) :
    2*p^(n-4)*(1-r^n) < p^n*(1-2*r^n+b^n) := by
  have s := overlap_bound r hr er n hn
  have g := gap p hp eq
  have t : 2*(1-r^n) < p^4*(1-2*r^n+b^n) := by
    nlinarith [pow_nonneg hb n, mul_pos (sub_pos.mpr g)
      (show 0 < 1-2*r^n+b^n by linarith [pow_nonneg hb n])]
  have d := mul_lt_mul_of_pos_left t (pow_pos hp (n-4))
  conv => rhs; rw [show p^n = p^(n-4)*p^4 by rw [← pow_add,Nat.sub_add_cancel (by omega)]]
  linarith

theorem rayleigh_compare (p r b L : ℝ) (hp : 0 < p) (eq : p^2 = p+1)
    (hr : 0 ≤ r) (er : 5*r^2 = 4) (hb : 0 ≤ b)
    (n : ℕ) (hn : 9 ≤ n)
    (test : L*(1-r^n) ≤ -(p^n*(1-2*r^n+b^n))) :
    L < -(2*p^(n-4)) := by
  have h := rayleigh_gap p r b hp eq hr er hb n hn
  have d : 0 < 1-r^n := by linarith [overlap_bound r hr er n hn]
  by_contra! e
  linarith [mul_le_mul_of_nonneg_right e d.le]

/-- The negative test beats both old sector minima. In the odd sector
the two extra uniform bits give a second Rayleigh quotient. -/
theorem escape_below (p r b L E O : ℝ) (hp : 0 < p) (eq : p^2 = p+1)
    (hr : 0 ≤ r) (er : 5*r^2 = 4) (hb : 0 ≤ b)
    (n : ℕ) (hn : 9 ≤ n)
    (test : L*(1-r^n) ≤ -(p^n*(1-2*r^n+b^n)))
    (evenBound : -(2*p^(n-4)) ≤ E) (liftOdd : 4*L ≤ 9*O) :
    L < E ∧ L < O := by
  have u := rayleigh_compare p r b L hp eq hr er hb n hn test
  exact ⟨u.trans_le evenBound,by linarith [pow_pos hp (n-4)]⟩

/-- Supports only grow. Two new irreducibles at a rank give an
increment of at least two, independently of their exponents. -/
theorem support_step {α : Type*} (s t : Finset α) (sub : s ⊆ t)
    (a b : α) (ha : a ∈ t) (hb : b ∈ t)
    (na : a ∉ s) (nb : b ∉ s) (ne : a ≠ b) :
    s.card + 2 ≤ t.card := by
  classical
  have h : insert a (insert b s) ⊆ t :=
    Finset.insert_subset ha (Finset.insert_subset hb sub)
  have q := Finset.card_le_card h
  rw [Finset.card_insert_of_notMem (by simp [ne,na]),
    Finset.card_insert_of_notMem nb] at q
  exact q

section
variable (f : ℕ → ℕ)
variable (base : ∀ n ≤ 8, f n = n+1)
variable (step : ∀ n, 9 ≤ n+2 → f n + 2 ≤ f (n+2))

include base step in
theorem floor_bound (n : ℕ) : n+1 ≤ f n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases h : n ≤ 8
    · exact (base n h).ge
    · have prev := ih (n-2) (by omega)
      have st := step (n-2) (by omega)
      rw [Nat.sub_add_cancel (by omega)] at st
      omega

include base step in
theorem monotone_excess (n k : ℕ) : f n + 2*k ≤ f (n+2*k) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Nat.mul_succ,← Nat.add_assoc,← Nat.add_assoc]
    by_cases h : n+2*k+2 ≤ 8
    · rw [base _ h,base n (by omega)];omega
    · have := step (n+2*k) (by omega)
      omega

include base step in
theorem cofinal_test :
    (∀ n : ℕ, 2 ≤ n → f n = n+1) ↔
    ∀ n : ℕ, ∃ k : ℕ, f (n+2*k) ≤ n+2*k+1 := by
  constructor
  · exact fun h n => ⟨1,(h _ (by omega)).le⟩
  · intro h n _
    obtain ⟨k,t⟩ := h n
    have := monotone_excess f base step n k
    have := floor_bound f base step n
    omega
end
#print axioms escape_below
#print axioms support_step
#print axioms cofinal_test
end BooleanFactors
