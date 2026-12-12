import Mathlib.Tactic.Abel
import Mathlib.LinearAlgebra.Matrix.DotProduct
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

/-!
The linear algebra step for Question 2 of MathOverflow 369515.

In even tensor degree take S to be the tensor power of the quarter turn
and P to be the average of the powers of the order-three operator R = S C.
The self-adjoint Boolean incidence sum is S (3 P - I).
-/

open Matrix
open scoped Matrix

namespace MO369515

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

theorem eigen_two_eq_common_fixed_vectors
    (S P : Matrix ι ι ℝ) (hS : S * S = 1) (hSt : Sᵀ = S)
    (hP : P * P = P) (hPt : Pᵀ = S * P * S) (v : ι → ℝ) :
    (S * ((3 : ℝ) • P - 1)) *ᵥ v = (2 : ℝ) • v ↔ S *ᵥ v = v ∧ P *ᵥ v = v := by
  have inv (x : ι → ℝ) : S *ᵥ (S *ᵥ x) = x := by rw [mulVec_mulVec, hS, one_mulVec]
  have proj (x : ι → ℝ) : P *ᵥ (P *ᵥ x) = P *ᵥ x := by rw [mulVec_mulVec, hP]
  have act (x : ι → ℝ) :
      (((3 : ℝ) • P - 1) : Matrix ι ι ℝ) *ᵥ x = (3 : ℝ) • (P *ᵥ x) - x := by
    rw [sub_mulVec, smul_mulVec, one_mulVec]
  constructor
  · intro hv
    let w := P *ᵥ v
    have hw : P *ᵥ w = w := proj v
    have h1 : (3 : ℝ) • w - v = (2 : ℝ) • (S *ᵥ v) := by
      have h := congrArg (fun x : ι → ℝ => S *ᵥ x) hv
      rw [← mulVec_mulVec v S, inv, act, mulVec_smul] at h
      exact h
    have h2 : (3 : ℝ) • (S *ᵥ w) - S *ᵥ v = (2 : ℝ) • v := by
      have h := congrArg (fun x : ι → ℝ => S *ᵥ x) h1
      rwa [mulVec_sub, mulVec_smul, mulVec_smul, inv] at h
    have repr : v = (2 : ℝ) • (S *ᵥ w) - w := by
      ext i
      have a := congrFun h1 i
      have b := congrFun h2 i
      simp only [Pi.sub_apply, Pi.smul_apply, smul_eq_mul] at a b ⊢
      linarith
    have hfix : P *ᵥ (S *ᵥ w) = w := by
      have h := congrArg (fun x : ι → ℝ => P *ᵥ x) repr
      rw [mulVec_sub, mulVec_smul, hw] at h
      change w = _ at h
      ext i
      have e := congrFun h i
      simp only [Pi.sub_apply, Pi.smul_apply, smul_eq_mul] at e
      linarith
    have hadj : Pᵀ *ᵥ w = S *ᵥ w := by
      rw [hPt, Matrix.mul_assoc, ← mulVec_mulVec, ← mulVec_mulVec, hfix]
    have hdot : w ⬝ᵥ (S *ᵥ w) = w ⬝ᵥ w := by
      rw [← hadj, dotProduct_transpose_mulVec, hw]
    have hnorm : (S *ᵥ w) ⬝ᵥ (S *ᵥ w) = w ⬝ᵥ w := by
      rw [← dotProduct_transpose_mulVec S, hSt, inv]
    have hzero : (S *ᵥ w - w) ⬝ᵥ (S *ᵥ w - w) = 0 := by
      rw [sub_dotProduct, dotProduct_sub, dotProduct_sub, hnorm, hdot,
        dotProduct_comm (S *ᵥ w) w, hdot]
      ring
    have hSw := sub_eq_zero.mp (dotProduct_self_eq_zero.mp hzero)
    have hvw : v = w := by
      rw [repr, hSw]
      ext i
      simp only [Pi.sub_apply, Pi.smul_apply, smul_eq_mul]
      ring
    exact ⟨by rw [hvw, hSw], hvw.symm⟩
  · rintro ⟨hSv, hPv⟩
    rw [← mulVec_mulVec, act, hPv, mulVec_sub, mulVec_smul, hSv]
    ext i
    simp only [Pi.sub_apply, Pi.smul_apply, smul_eq_mul]
    ring

#print axioms eigen_two_eq_common_fixed_vectors

/-- The even-degree tensor identities suffice to identify the eigenspace. -/
theorem incidence_step (C S R : Matrix ι ι ℝ) (hS : S * S = 1) (ht : Sᵀ = S)
    (hR : R * R * R = 1) (hc : S * R = C) (hd : S * (R * R) = Cᵀ)
    (v : ι → ℝ) :
    (C + Cᵀ) *ᵥ v = (2 : ℝ) • v ↔ C *ᵥ v = v ∧ Cᵀ *ᵥ v = v := by
  let P := (1/3 : ℝ) • (1 + R + R * R)
  have rp : R * P = P := by
    unfold P
    rw [mul_smul_comm, mul_add, mul_add, mul_one, ← mul_assoc, hR]
    congr 1
    abel
  have pp : P * P = P := by
    change ((1/3 : ℝ) • (1 + R + R * R)) * P = P
    rw [smul_mul_assoc, add_mul, add_mul, one_mul, mul_assoc, rp, rp]
    ext i j
    simp only [Matrix.smul_apply, smul_eq_mul, Matrix.add_apply]
    ring
  have pt : Pᵀ = S * P * S := by
    have a : Rᵀ = Cᵀ * S := by rw [← hc, transpose_mul, ht, mul_assoc, hS, mul_one]
    have b : (R * R)ᵀ = C * S := by
      calc
        _ = (S * (R * R))ᵀ * S := by symm; rw [transpose_mul,ht,mul_assoc,hS,mul_one]
        _ = _ := by rw [hd,transpose_transpose]
    unfold P
    rw [transpose_smul,transpose_add,transpose_add,transpose_one,a,b,mul_smul_comm,
      smul_mul_assoc,mul_add,mul_add,mul_one,hc,hd,add_mul,add_mul,hS]
    congr 1
    abel
  have mat : S * ((3 : ℝ) • P - 1) = C + Cᵀ := by
    unfold P
    rw [smul_smul,show (3 : ℝ) * (1/3) = 1 by norm_num,one_smul,mul_sub,
      mul_add,mul_add,mul_one,hc,hd]
    abel
  constructor
  · intro hv
    rw [← mat] at hv
    obtain ⟨sv,pv⟩ := (eigen_two_eq_common_fixed_vectors S P hS ht pp pt v).mp hv
    have rv : R *ᵥ v = v := by
      calc
        _ = R *ᵥ (P *ᵥ v) := by rw [pv]
        _ = v := by rw [mulVec_mulVec,rp,pv]
    rw [← hd,← hc,← mulVec_mulVec,← mulVec_mulVec,← mulVec_mulVec,rv,rv,sv]
    exact ⟨rfl,rfl⟩
  · rintro ⟨a,b⟩
    rw [add_mulVec,a,b,two_smul]
#print axioms incidence_step
end MO369515
