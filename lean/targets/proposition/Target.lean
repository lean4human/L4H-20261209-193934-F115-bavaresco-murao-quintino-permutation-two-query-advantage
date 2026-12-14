import Mathlib

open Convexity
open scoped BigOperators

/-- An ordered tuple of inputs or outputs for a budget of `extra + 1` queries. -/
def BavarescoMuraoQuintino.QueryTuple (n extra : ℕ) : Type :=
  Nat.rec (motive := fun _ => Type) (Fin n) (fun _ tail => Fin n × tail) extra

open BavarescoMuraoQuintino

noncomputable def BavarescoMuraoQuintino.queryTupleFintype (n extra : ℕ) :
    Fintype (QueryTuple n extra) :=
  Nat.rec (motive := fun steps => Fintype (QueryTuple n steps))
    (inferInstance : Fintype (Fin n))
    (fun steps tail =>
      letI : Fintype (QueryTuple n steps) := tail
      show Fintype (Fin n × QueryTuple n steps) from inferInstance)
    extra

/-- Apply the same unknown permutation to each query input in order. -/
def BavarescoMuraoQuintino.queryOutputs {n : ℕ} (π : Equiv.Perm (Fin n)) (extra : ℕ) :
    QueryTuple n extra → QueryTuple n extra :=
  Nat.rec (motive := fun steps => QueryTuple n steps → QueryTuple n steps)
    (fun (x : Fin n) => π x)
    (fun steps tail (x : Fin n × QueryTuple n steps) => (π x.1, tail x.2))
    extra

/-- At each query choose an input distribution, then choose the continuation
using the input and its output if queries remain. -/
def BavarescoMuraoQuintino.QueryPolicy (n extra : ℕ) : Type :=
  Nat.rec (motive := fun _ => Type) (StdSimplex ℝ (Fin n))
    (fun _ tail => StdSimplex ℝ (Fin n) × (Fin n → Fin n → tail))
    extra

/-- Average the terminal payoff for the full ordered transcript. -/
noncomputable def BavarescoMuraoQuintino.sequentialExpectation {n : ℕ}
    (π : Equiv.Perm (Fin n)) (extra : ℕ) :
    QueryPolicy n extra → (QueryTuple n extra → QueryTuple n extra → ℝ) → ℝ :=
  Nat.rec (motive := fun steps =>
      QueryPolicy n steps → (QueryTuple n steps → QueryTuple n steps → ℝ) → ℝ)
    (fun (q : StdSimplex ℝ (Fin n)) payoff =>
      ∑ x : Fin n, q.weights x * payoff x (π x))
    (fun steps tail
        (policy : StdSimplex ℝ (Fin n) × (Fin n → Fin n → QueryPolicy n steps)) payoff =>
      ∑ x : Fin n, policy.1.weights x *
        tail (policy.2 x (π x)) (fun xs ys => payoff (x, xs) (π x, ys)))
    extra

noncomputable def BavarescoMuraoQuintino.parallelSuccess {n m extra : ℕ}
    (p : StdSimplex ℝ (Fin m)) (π : Fin m → Equiv.Perm (Fin n))
    (q : StdSimplex ℝ (QueryTuple n extra))
    (d : QueryTuple n extra → QueryTuple n extra → StdSimplex ℝ (Fin m)) : ℝ :=
  letI : Fintype (QueryTuple n extra) := queryTupleFintype n extra
  ∑ i, p.weights i * ∑ x, q.weights x * (d x (queryOutputs (π i) extra x)).weights i

noncomputable def BavarescoMuraoQuintino.sequentialSuccess {n m extra : ℕ}
    (p : StdSimplex ℝ (Fin m)) (π : Fin m → Equiv.Perm (Fin n))
    (policy : QueryPolicy n extra)
    (δ : QueryTuple n extra → QueryTuple n extra → StdSimplex ℝ (Fin m)) : ℝ :=
  ∑ i, p.weights i *
    sequentialExpectation (π i) extra policy (fun x y => (δ x y).weights i)

/-- A strict sequential advantage for classical permutation channels at some
positive finite query budget shared by both strategy classes. -/
def wishpool_target_prop : Prop :=
  ∃ (extra n m : ℕ) (p : StdSimplex ℝ (Fin m)) (π : Fin m → Equiv.Perm (Fin n))
    (policy : QueryPolicy n extra)
    (δ : QueryTuple n extra → QueryTuple n extra → StdSimplex ℝ (Fin m)) (c : ℝ),
    (∀ (q : StdSimplex ℝ (QueryTuple n extra))
      (d : QueryTuple n extra → QueryTuple n extra → StdSimplex ℝ (Fin m)),
      parallelSuccess p π q d ≤ c) ∧
    c < sequentialSuccess p π policy δ
