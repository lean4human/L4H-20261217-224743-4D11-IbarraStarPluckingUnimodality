import Mathlib.Algebra.Polynomial.Coeff
import Mathlib.Algebra.BigOperators.Fin

open scoped BigOperators

/-- The rays of the plane star are indexed from right to left. After ray `i`
is removed, `i.succAbove` identifies the surviving rays in their original order. -/
noncomputable def ibarraStarPlucking : (n : ℕ) → (Fin n → ℕ) → Polynomial ℤ
  | 0, _ => 1
  | n + 1, f =>
    ∑ i : Fin (n + 1),
      if f i = 1 then
        Polynomial.X ^ i.val * ibarraStarPlucking n (fun j => max 1 (f (i.succAbove j) - 1))
      else 0

/-- Conjecture 4.1 of Ibarra, Landry, Montoya-Vega and Przytycki,
arXiv:2311.18059v1, p. 12. Every ordered assignment of delays one or two
on a finite plane rooted star yields weakly unimodal coefficients. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (f : Fin n → ℕ), (∀ i, f i = 1 ∨ f i = 2) →
    ∃ peak : ℕ,
      (∀ i j : ℕ, i ≤ j → j ≤ peak →
        (ibarraStarPlucking n f).coeff i ≤ (ibarraStarPlucking n f).coeff j) ∧
      (∀ i j : ℕ, peak ≤ i → i ≤ j →
        (ibarraStarPlucking n f).coeff j ≤ (ibarraStarPlucking n f).coeff i)
