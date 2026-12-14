-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.Information.ClassicalPermutationSequentialAdvantage

open D5.S3.Quantum.Information.ClassicalPermutationSequentialAdvantage

theorem wishpool_solution : wishpool_target_prop := by
  have known := result
  unfold claim at known
  rcases known with ⟨n, m, p, π, q₁, q₂, δ, c, hpar, hseq⟩
  unfold wishpool_target_prop
  let decoder (x y : Fin n × Fin n) := δ x.1 y.1 x.2 y.2
  refine ⟨1, n, m, p, π, (q₁, q₂), decoder, c, ?_, ?_⟩
  · intro q d
    change parallelSuccess p π q d ≤ c
    exact hpar q d
  · change c < sequentialSuccess p π q₁ q₂ δ
    exact hseq
