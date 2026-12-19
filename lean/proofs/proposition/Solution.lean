import Target
import UnitaryNorm

open Matrix ZhangLiRankTwo
open scoped Matrix.Norms.L2Operator Matrix

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  unfold wishpool_target_prop at h
  dsimp only at h
  have hh := h (fun _ A => ‖A‖)
  have hnorm : ∀ n : ℕ, 1 ≤ n →
      (∀ A : Matrix (Fin n) (Fin n) ℂ, 0 ≤ ‖A‖ ∧ (‖A‖ = 0 ↔ A = 0)) ∧
      (∀ (z : ℂ) (A : Matrix (Fin n) (Fin n) ℂ), ‖z • A‖ = ‖z‖ * ‖A‖) ∧
      (∀ A B : Matrix (Fin n) (Fin n) ℂ, ‖A+B‖ ≤ ‖A‖+‖B‖) ∧
      (∀ U A V : Matrix (Fin n) (Fin n) ℂ, Uᴴ*U=1 →
        Vᴴ*V=1 → ‖U*A*V‖=‖A‖) ∧
      (∀ A : Matrix (Fin n) (Fin n) ℂ, A.rank=1 →
        ‖A‖ = Real.sqrt (∑ i, ∑ j, ‖A i j‖^2)) := by
    intro n _
    exact ⟨fun A => ⟨norm_nonneg A,norm_eq_zero⟩,norm_smul,norm_add_le,
      fun U A V hU hV => unitary_norm_mul U V A hU hV,rank_one_norm_eq_frobenius⟩
  obtain ⟨c,hc,hcAll⟩ := hh hnorm
  have hcpos : 0 < c := by linarith
  obtain ⟨n,hn,W,G,hW₁,_,hG,hreal,hsmall,hperm⟩ := counterexample_fin c⁻¹ (by positivity)
  obtain ⟨σ,_,hσ⟩ := hcAll n hn G hG
  have hl := hperm σ
  have hu := hσ W (unitary_det W hW₁)
  rw [inverse_hadamard_norm W G hW₁ hreal] at hu
  have hlt := mul_lt_mul_of_pos_left hsmall hcpos
  rw [mul_inv_cancel₀ hcpos.ne'] at hlt
  have hs : ‖W ⊙ G‖ < 1 := by
    apply (lt_of_le_of_lt (show ‖W ⊙ G‖ ≤ c*‖W ⊙ G‖ by
      exact le_mul_of_one_le_left (norm_nonneg _) hc) hlt)
  have hsq : ‖W ⊙ G‖ * ‖W ⊙ G‖ ≤ ‖W ⊙ G‖ :=
    mul_le_of_le_one_right (norm_nonneg _) hs.le
  have hupper := (mul_le_mul_of_nonneg_left hsq hcpos.le).trans_lt hlt
  have hlower : 1 ≤ ‖σ.permMatrix ℂ ⊙ G‖^2 := by nlinarith
  linarith
