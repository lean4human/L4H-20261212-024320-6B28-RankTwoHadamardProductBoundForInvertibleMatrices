import Mathlib

open scoped BigOperators Matrix

def wishpool_target_prop : Prop :=
  let SquareMatrix := fun n : ℕ => Matrix (Fin n) (Fin n) ℂ
  ∀ N : (n : ℕ) → SquareMatrix n → ℝ,
    (∀ n : ℕ, 1 ≤ n →
      (∀ A : SquareMatrix n, 0 ≤ N n A ∧ (N n A = 0 ↔ A = 0)) ∧
      (∀ (z : ℂ) (A : SquareMatrix n), N n (z • A) = ‖z‖ * N n A) ∧
      (∀ A B : SquareMatrix n, N n (A + B) ≤ N n A + N n B) ∧
      (∀ U A V : SquareMatrix n, Uᴴ * U = 1 → Vᴴ * V = 1 →
        N n (U * A * V) = N n A) ∧
      (∀ A : SquareMatrix n, A.rank = 1 →
        N n A = Real.sqrt (∑ i : Fin n, ∑ j : Fin n, ‖A i j‖ ^ 2))) →
    ∃ c₂ : ℝ, 1 ≤ c₂ ∧
      ∀ n : ℕ, 1 ≤ n → ∀ G : SquareMatrix n, G.rank = 2 →
        ∃ σ : Equiv.Perm (Fin n),
          (∀ τ : Equiv.Perm (Fin n),
            N n (σ.permMatrix ℂ ⊙ G) ≤ N n (τ.permMatrix ℂ ⊙ G)) ∧
          (∀ W : SquareMatrix n, IsUnit W.det →
            N n (σ.permMatrix ℂ ⊙ G) ^ 2 ≤
              c₂ * (N n (W ⊙ G) * N n (W⁻¹ ⊙ Gᵀ)))
