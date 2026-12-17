-- trureturing-ref: f756fd7a6fd9869b09ad875b9114a42b6a8d663d
import Target
import D5.S3.Combinatorics.PluckingPolynomial.IbarraStarUnimodality

open D5.S3.Combinatorics.PluckingPolynomial.IbarraStarUnimodality
  (starPlucking starPlucking_coeff_unimodal)

private theorem ibarraStarPlucking_eq_starPlucking (n : ℕ) :
    ∀ f : Fin n → ℕ, ibarraStarPlucking n f = starPlucking n f := by
  induction n with
  | zero =>
    intro f
    rfl
  | succ n ih =>
    intro f
    simp only [ibarraStarPlucking, starPlucking, ih]

theorem wishpool_solution : wishpool_target_prop := by
  intro n f hf
  rw [ibarraStarPlucking_eq_starPlucking n f]
  exact starPlucking_coeff_unimodal n f hf
