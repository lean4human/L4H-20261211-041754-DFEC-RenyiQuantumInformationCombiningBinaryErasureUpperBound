import Mathlib

open scoped Kronecker MatrixOrder Matrix.Norms.L2Operator ComplexOrder in
def wishpool_target_prop : Prop :=
  ∀ (alpha : ℝ), ((0 < alpha ∧ alpha < 2) ∨ 3 < alpha) →
  ∀ (n1 n2 : ℕ)
    (s1 : Fin 2 → Matrix (Fin n1) (Fin n1) ℂ)
    (s2 : Fin 2 → Matrix (Fin n2) (Fin n2) ℂ),
    (∀ x, (s1 x).PosSemidef ∧ Matrix.trace (s1 x) = 1) →
    (∀ x, (s2 x).PosSemidef ∧ Matrix.trace (s2 x) = 1) →
    let conditionalEntropy :=
      fun {ι : Type} [Fintype ι] [DecidableEq ι] (A0 A1 : Matrix ι ι ℂ) =>
        let marginal := A0 + A1
        if alpha = 1 then
          let entropy := fun (A : Matrix ι ι ℂ) =>
            (Matrix.trace (cfc (fun t : ℝ => -(t * Real.log t)) A)).re
          entropy A0 + entropy A1 - entropy marginal
        else
          let scale := marginal ^ ((1 - alpha) / (2 * alpha))
          let powerTrace := fun (A : Matrix ι ι ℂ) =>
            (Matrix.trace ((scale * A * scale) ^ alpha)).re
          Real.log (powerTrace A0 + powerTrace A1) / (1 - alpha)
    let H1 := conditionalEntropy ((1 / 2 : ℂ) • s1 0) ((1 / 2 : ℂ) • s1 1)
    let H2 := conditionalEntropy ((1 / 2 : ℂ) • s2 0) ((1 / 2 : ℂ) • s2 1)
    let out0 := (1 / 4 : ℂ) • (s1 0 ⊗ₖ s2 0 + s1 1 ⊗ₖ s2 1)
    let out1 := (1 / 4 : ℂ) • (s1 0 ⊗ₖ s2 1 + s1 1 ⊗ₖ s2 0)
    let bound :=
      if alpha = 1 then
        H1 + H2 - H1 * H2 / Real.log 2
      else
        let delta := (2 : ℝ) ^ (1 - alpha)
        let K1 := Real.exp ((1 - alpha) * H1)
        let K2 := Real.exp ((1 - alpha) * H2)
        Real.log (delta + (K1 - delta) * (K2 - delta) / (1 - delta)) / (1 - alpha)
    conditionalEntropy out0 out1 ≤ bound
