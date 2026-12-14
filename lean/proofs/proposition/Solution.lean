-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.QuantumBounds.Designs.YangQubitHellinger.QubitHellinger

open Matrix
open scoped BigOperators
open D5.S3.QuantumBounds.Designs.YangQubitHellinger
open D5.S3.Quantum.PureState.PureStateHandshake (rankOneDensity)
open D5.S3.TotalVariation.Hellinger (hellingerSq)

private theorem qubit_projector_agrees (n : ℕ) :
    yangXiaoZhuSymmetricProjector 2 n = symmetricProjector n := by
  classical
  ext u v
  let inverse : Equiv.Perm (Equiv.Perm (Fin n)) :=
    { toFun := Equiv.symm
      invFun := Equiv.symm
      left_inv := by intro σ; simp
      right_inv := by intro σ; simp }
  have sum_agrees :
      (∑ σ : Equiv.Perm (Fin n), if v ∘ σ = u then (1 : ℂ) else 0) =
        ∑ σ : Equiv.Perm (Fin n), if v = u ∘ σ then (1 : ℂ) else 0 := by
    refine Fintype.sum_equiv inverse _ _ ?_
    intro σ
    change (if v ∘ σ = u then (1 : ℂ) else 0) =
      (if v = u ∘ σ.symm then (1 : ℂ) else 0)
    have transports : v ∘ σ = u ↔ v = u ∘ σ.symm := by
      constructor
      · intro h
        funext i
        simpa only [Function.comp_apply, Equiv.apply_symm_apply] using congrFun h (σ.symm i)
      · intro h
        funext i
        simpa only [Function.comp_apply, Equiv.symm_apply_apply] using congrFun h (σ i)
    simp only [transports]
  simp only [yangXiaoZhuSymmetricProjector, symmetricProjector, Matrix.of_apply, div_eq_mul_inv]
  rw [sum_agrees, mul_comm]

private theorem exact_qubit_design_of_target {t m : ℕ} {w : Fin m → ℝ}
    {ψ : Fin m → Fin 2 → ℂ} (design : YangXiaoZhuExactDesign 2 t w ψ) :
    ExactQubitDesign t w ψ := by
  obtain ⟨positive, sum_one, unit, moment⟩ := design
  refine ⟨positive, sum_one, unit, ?_⟩
  intro n hn hnt
  have dimension : Nat.choose (2 + n - 1) n = n + 1 := by
    rw [show 2 + n - 1 = n + 1 by omega]
    have symmetry := Nat.choose_symm (show n ≤ n + 1 by omega)
    simpa only [show n + 1 - n = 1 by omega, Nat.choose_one_right] using symmetry.symm
  simpa only [dimension, qubit_projector_agrees, yangXiaoZhuTensorPower, tensorPower,
    yangXiaoZhuDensity, rankOneDensity] using moment n hn hnt

private theorem stronger_qubit_lower_bound :
    (1 / 3 + 1 / 160 : ℝ) ∈ lowerBounds (yangXiaoZhuRatios 2 3) := by
  intro r hr
  obtain ⟨t, m, w, ψ, x, y, ht, design, hx, hy, hε, rfl⟩ := hr
  apply (le_div_iff₀ hε).2
  have bound := (higher_order_guarantee (k := 3) (by decide) ht
    (exact_qubit_design_of_target design) x y hx hy).1
  simpa only [yangXiaoZhuHellingerSq, hellingerSq, yangXiaoZhuBorn, born,
    yangXiaoZhuEffect, effect, yangXiaoZhuInfidelity, infidelity,
    yangXiaoZhuDensity, rankOneDensity, Nat.cast_ofNat] using bound

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro sharp
  have greatest : IsGLB (yangXiaoZhuRatios 2 3) (yangXiaoZhuOddBound 2 3) :=
    sharp 2 3 (by decide) (by decide)
  have coefficient : yangXiaoZhuOddBound 2 3 = (1 / 3 : ℝ) := by
    norm_num [yangXiaoZhuOddBound, yangXiaoZhuRising, Finset.prod_range_succ]
  have impossible := greatest.2 stronger_qubit_lower_bound
  rw [coefficient] at impossible
  norm_num at impossible
