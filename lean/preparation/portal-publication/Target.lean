import Mathlib

/-- The least right endpoint of a matching of the selected integers to distinct
multiples in the interval open at `n` and closed at the right endpoint. -/
noncomputable def erdosPomeranceLeastMatchingEndpoint (n : ℕ) (D : Set ℕ) : ℕ :=
  sInf {M : ℕ | n ≤ M ∧
    ∃ b : ℕ → ℕ, Set.InjOn b D ∧
      ∀ d ∈ D, n < b d ∧ b d ≤ M ∧ d ∣ b d}

/-- The endpoint for all positive integers at most `n`. -/
noncomputable def erdosPomeranceFullEndpoint (n : ℕ) : ℕ :=
  erdosPomeranceLeastMatchingEndpoint n (Set.Icc 1 n)

/-- The endpoint for positive integers at most `n` whose prime factors
are at most the natural logarithm of `n`. -/
noncomputable def erdosPomeranceSmoothEndpoint (n : ℕ) : ℕ :=
  erdosPomeranceLeastMatchingEndpoint n
    {d : ℕ | 1 ≤ d ∧ d ≤ n ∧
      ∀ p : ℕ, Nat.Prime p → p ∣ d → (p : ℝ) ≤ Real.log (n : ℝ)}

/-- The full and logarithmically smooth matching endpoints agree on a set
of positive integers of natural density one. -/
def wishpool_target_prop : Prop :=
  Filter.Tendsto
    (fun X : ℕ =>
      (Set.ncard {n : ℕ | 1 ≤ n ∧ n ≤ X ∧
        erdosPomeranceSmoothEndpoint n = erdosPomeranceFullEndpoint n} : ℝ) / (X : ℝ))
    (Filter.atTop ⊓ Filter.principal (Set.Ici (1 : ℕ)))
    (nhds (1 : ℝ))
