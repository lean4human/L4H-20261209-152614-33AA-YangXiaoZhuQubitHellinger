import Mathlib

open Matrix
open scoped BigOperators

/-- The density matrix of a qubit ket. -/
noncomputable def yangXiaoZhuDensity (x : Fin 2 → ℂ) : Matrix (Fin 2) (Fin 2) ℂ :=
  Matrix.vecMulVec x (star x)

/-- The tensor power in the basis of qubit words. -/
noncomputable def yangXiaoZhuTensorPower (n : ℕ) (P : Matrix (Fin 2) (Fin 2) ℂ) :
    Matrix (Fin n → Fin 2) (Fin n → Fin 2) ℂ :=
  Matrix.of fun u v => ∏ j : Fin n, P (u j) (v j)

/-- The orthogonal projector onto symmetric tensors, given by averaging permutations. -/
noncomputable def yangXiaoZhuSymmetricProjector (n : ℕ) :
    Matrix (Fin n → Fin 2) (Fin n → Fin 2) ℂ := by
  classical
  exact Matrix.of fun u v =>
    (∑ σ : Equiv.Perm (Fin n), if v ∘ σ = u then (1 : ℂ) else 0) / (n.factorial : ℂ)

/-- Eq. (2) in dimension two, with symmetric-subspace dimension n + 1. -/
def YangXiaoZhuExactQubitDesign (ι : Type*) [Fintype ι] (t : ℕ) (w : ι → ℝ)
    (ψ : ι → Fin 2 → ℂ) : Prop :=
  (∀ i, 0 < w i) ∧
  (∑ i, w i) = 1 ∧
  (∀ i, star (ψ i) ⬝ᵥ ψ i = 1) ∧
  (∀ n : ℕ, 1 ≤ n → n ≤ t →
    (∑ i, (w i : ℂ) • yangXiaoZhuTensorPower n (yangXiaoZhuDensity (ψ i))) =
      ((n + 1 : ℕ) : ℂ)⁻¹ • yangXiaoZhuSymmetricProjector n)

/-- The single-copy effect d wᵢ ρᵢ for d = 2. -/
noncomputable def yangXiaoZhuEffect (w : ℝ) (ψ : Fin 2 → ℂ) :
    Matrix (Fin 2) (Fin 2) ℂ :=
  ((2 * w : ℝ) : ℂ) • yangXiaoZhuDensity ψ

noncomputable def yangXiaoZhuBorn (x : Fin 2 → ℂ) (w : ℝ) (ψ : Fin 2 → ℂ) : ℝ :=
  (Matrix.trace (yangXiaoZhuDensity x * yangXiaoZhuEffect w ψ)).re

noncomputable def yangXiaoZhuInfidelity (x y : Fin 2 → ℂ) : ℝ :=
  1 - (Matrix.trace (yangXiaoZhuDensity x * yangXiaoZhuDensity y)).re

/-- The unhalved squared Hellinger distance of Eq. (50). -/
noncomputable def yangXiaoZhuHellingerSq (ι : Type*) [Fintype ι] (p q : ι → ℝ) : ℝ :=
  ∑ i, (Real.sqrt (p i) - Real.sqrt (q i)) ^ 2

universe u

/-- The two degree-four bounds and the higher-order qubit guarantee. -/
def wishpool_target_prop : Prop :=
  ∀ (ι : Type u) [Fintype ι] (t : ℕ), 4 ≤ t →
    ∀ (w : ι → ℝ) (ψ : ι → Fin 2 → ℂ), YangXiaoZhuExactQubitDesign ι t w ψ →
      ∀ (x y : Fin 2 → ℂ), star x ⬝ᵥ x = 1 → star y ⬝ᵥ y = 1 →
        let ε := yangXiaoZhuInfidelity x y
        let H := yangXiaoZhuHellingerSq ι
          (fun i => yangXiaoZhuBorn x (w i) (ψ i)) (fun i => yangXiaoZhuBorn y (w i) (ψ i))
        (163 / 480 : ℝ) * ε ≤ H ∧
        ε * (176 - 13 * ε) / 480 ≤ H ∧
        (∀ (k : ℕ), 3 ≤ k → 2 * k - 1 ≤ t →
          (1 / 3 + 1 / 160 : ℝ) * ε ≤ H ∧
          (∑ i, yangXiaoZhuBorn x (w i) (ψ i)) = 1 ∧
          (∑ i, yangXiaoZhuBorn y (w i) (ψ i)) = 1)
