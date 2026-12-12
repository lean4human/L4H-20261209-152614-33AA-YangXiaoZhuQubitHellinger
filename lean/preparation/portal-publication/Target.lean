import Mathlib

open Matrix
open scoped BigOperators


/-- The rank-one density matrix of a unit ket. -/
noncomputable def yangXiaoZhuDensity {d : ℕ} (x : Fin d → ℂ) : Matrix (Fin d) (Fin d) ℂ :=
  Matrix.vecMulVec x (star x)

/-- Tensor power in the basis indexed by words of length n in Fin d. -/
noncomputable def yangXiaoZhuTensorPower {d : ℕ} (n : ℕ) (P : Matrix (Fin d) (Fin d) ℂ) :
    Matrix (Fin n → Fin d) (Fin n → Fin d) ℂ :=
  Matrix.of fun u v => ∏ j : Fin n, P (u j) (v j)

/-- The symmetric-subspace projector as the average of tensor-factor permutations. -/
noncomputable def yangXiaoZhuSymmetricProjector (d n : ℕ) :
    Matrix (Fin n → Fin d) (Fin n → Fin d) ℂ := by
  classical
  exact Matrix.of fun u v =>
    (∑ σ : Equiv.Perm (Fin n), if v ∘ σ = u then (1 : ℂ) else 0) /
      (n.factorial : ℂ)

/-- Equation (2) and the positive normalized weights of a finite design. -/
def YangXiaoZhuExactDesign (d t : ℕ) {m : ℕ} (w : Fin m → ℝ)
    (ψ : Fin m → Fin d → ℂ) : Prop :=
  (∀ i, 0 < w i) ∧
  (∑ i, w i) = 1 ∧
  (∀ i, star (ψ i) ⬝ᵥ ψ i = 1) ∧
  (∀ n : ℕ, 1 ≤ n → n ≤ t →
    (∑ i, (w i : ℂ) • yangXiaoZhuTensorPower n (yangXiaoZhuDensity (ψ i))) =
      ((Nat.choose (d + n - 1) n : ℂ)⁻¹) • yangXiaoZhuSymmetricProjector d n)

/-- The single-copy effect for a design outcome. -/
noncomputable def yangXiaoZhuEffect {d : ℕ} (w : ℝ) (ψ : Fin d → ℂ) :
    Matrix (Fin d) (Fin d) ℂ :=
  (((d : ℝ) * w : ℝ) : ℂ) • yangXiaoZhuDensity ψ

noncomputable def yangXiaoZhuBorn {d : ℕ} (x : Fin d → ℂ) (w : ℝ) (ψ : Fin d → ℂ) : ℝ :=
  (Matrix.trace (yangXiaoZhuDensity x * yangXiaoZhuEffect w ψ)).re

noncomputable def yangXiaoZhuInfidelity {d : ℕ} (x y : Fin d → ℂ) : ℝ :=
  1 - (Matrix.trace (yangXiaoZhuDensity x * yangXiaoZhuDensity y)).re

/-- The unhalved squared Hellinger distance in equation (50). -/
noncomputable def yangXiaoZhuHellingerSq {m : ℕ} (p q : Fin m → ℝ) : ℝ :=
  ∑ i, (Real.sqrt (p i) - Real.sqrt (q i)) ^ 2

noncomputable def yangXiaoZhuRising (a : ℝ) (n : ℕ) : ℝ :=
  (Finset.range n).prod fun j => a + (j : ℝ)

/-- The Hellinger coefficient in equation (64). -/
noncomputable def yangXiaoZhuOddBound (d k : ℕ) : ℝ :=
  (1 / 3 : ℝ) *
    (1 - yangXiaoZhuRising ((d : ℝ) - 2) (k - 1) /
      ((Nat.choose (k + 2) 3 : ℝ) * yangXiaoZhuRising ((d : ℝ) + 1) (k - 1)))

/-- Ratios from equation (56), over every eligible design and distinct pure-state pair. -/
def yangXiaoZhuRatios (d k : ℕ) : Set ℝ :=
  {r | ∃ (t m : ℕ) (w : Fin m → ℝ) (ψ : Fin m → Fin d → ℂ)
      (x y : Fin d → ℂ),
    2 * k - 1 ≤ t ∧
    YangXiaoZhuExactDesign d t w ψ ∧
    star x ⬝ᵥ x = 1 ∧
    star y ⬝ᵥ y = 1 ∧
    0 < yangXiaoZhuInfidelity x y ∧
    r = yangXiaoZhuHellingerSq
      (fun i => yangXiaoZhuBorn x (w i) (ψ i))
      (fun i => yangXiaoZhuBorn y (w i) (ψ i)) / yangXiaoZhuInfidelity x y}

def yangXiaoZhuSharpAt (d k : ℕ) : Prop :=
  IsGLB (yangXiaoZhuRatios d k) (yangXiaoZhuOddBound d k)

/-- The affirmative universal reading of the question after equation (65). -/
def wishpool_target_prop : Prop :=
  ∀ (d k : ℕ), 2 ≤ d → 3 ≤ k → yangXiaoZhuSharpAt d k

