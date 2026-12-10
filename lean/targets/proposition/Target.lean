import Mathlib

/-- An additive submonoid of the naturals with finite complement. -/
def evenMultiplicityNumerical (S : AddSubmonoid ℕ) : Prop :=
  ((S : Set ℕ)ᶜ).Finite

/-- Irreducibility among all numerical semigroups. -/
def evenMultiplicityIrreducible (S : AddSubmonoid ℕ) : Prop :=
  ∀ T U : AddSubmonoid ℕ,
    evenMultiplicityNumerical T → evenMultiplicityNumerical U → T ⊓ U = S → T = S ∨ U = S

/-- In the intersection, each factor omits an element belonging to every other factor. -/
def evenMultiplicityDecomposition (S : AddSubmonoid ℕ) (C : Finset (AddSubmonoid ℕ)) : Prop :=
  (∀ T ∈ C, evenMultiplicityNumerical T ∧ evenMultiplicityIrreducible T) ∧
  (∀ n : ℕ, n ∈ S ↔ ∀ T ∈ C, n ∈ T) ∧
  ∀ T ∈ C, ∃ n : ℕ, n ∉ T ∧ ∀ U ∈ C, U ≠ T → n ∈ U

/-- A positive length attained by an irredundant decomposition of S. -/
def evenMultiplicityLength (S : AddSubmonoid ℕ) (j : ℕ) : Prop :=
  0 < j ∧ ∃ C : Finset (AddSubmonoid ℕ), C.card = j ∧ evenMultiplicityDecomposition S C

/-- The least positive element of the submonoid. -/
def evenMultiplicityLeastPositive (S : AddSubmonoid ℕ) (m : ℕ) : Prop :=
  0 < m ∧ m ∈ S ∧ ∀ n : ℕ, 0 < n → n ∈ S → m ≤ n

/-- García-Sánchez and O’Neill, Conjecture 3.9 of arXiv:2602.00404v1. -/
def wishpool_target_prop : Prop :=
  ∀ (S : AddSubmonoid ℕ), evenMultiplicityNumerical S →
    ∀ k j : ℕ, evenMultiplicityLeastPositive S (2 * k) → k < j → j < 2 * k →
      evenMultiplicityLength S j → evenMultiplicityLength S (j - 1)
