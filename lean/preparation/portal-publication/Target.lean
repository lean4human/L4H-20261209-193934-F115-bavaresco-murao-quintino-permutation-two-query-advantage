import Mathlib

open Convexity
open scoped BigOperators

/- The success probabilities follow TrureTuring's
   D5/S3/Quantum/Information/ClassicalPermutationSequentialAdvantage.lean,
   revision 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5. -/

/-- Average success for a jointly randomized input pair and a randomized decoder
that sees the input pair and the output pair. -/
noncomputable def BavarescoMuraoQuintino.parallelSuccess {n m : ℕ}
    (p : StdSimplex ℝ (Fin m)) (π : Fin m → Equiv.Perm (Fin n))
    (q : StdSimplex ℝ (Fin n × Fin n))
    (δ : (Fin n × Fin n) → (Fin n × Fin n) → StdSimplex ℝ (Fin m)) : ℝ :=
  ∑ i, p.weights i * ∑ x, q.weights x * (δ x (π i x.1, π i x.2)).weights i

/-- Average success for an adaptive second query and a randomized decoder
that sees the two inputs and their outputs in order. -/
noncomputable def BavarescoMuraoQuintino.sequentialSuccess {n m : ℕ}
    (p : StdSimplex ℝ (Fin m)) (π : Fin m → Equiv.Perm (Fin n))
    (q₁ : StdSimplex ℝ (Fin n)) (q₂ : Fin n → Fin n → StdSimplex ℝ (Fin n))
    (δ : Fin n → Fin n → Fin n → Fin n → StdSimplex ℝ (Fin m)) : ℝ :=
  ∑ i, p.weights i * ∑ x₁, q₁.weights x₁ *
    ∑ x₂, (q₂ x₁ (π i x₁)).weights x₂ * (δ x₁ (π i x₁) x₂ (π i x₂)).weights i

/-- The two-query case of the classical permutation-channel question in § VII
of arXiv:2105.13369v3, p. 10. -/
def wishpool_target_prop : Prop :=
  ∃ (n m : ℕ) (p : StdSimplex ℝ (Fin m)) (π : Fin m → Equiv.Perm (Fin n))
    (q₁ : StdSimplex ℝ (Fin n)) (q₂ : Fin n → Fin n → StdSimplex ℝ (Fin n))
    (δ : Fin n → Fin n → Fin n → Fin n → StdSimplex ℝ (Fin m)) (c : ℝ),
    (∀ (q : StdSimplex ℝ (Fin n × Fin n))
      (d : (Fin n × Fin n) → (Fin n × Fin n) → StdSimplex ℝ (Fin m)),
      BavarescoMuraoQuintino.parallelSuccess p π q d ≤ c) ∧
    c < BavarescoMuraoQuintino.sequentialSuccess p π q₁ q₂ δ
