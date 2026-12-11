import Mathlib

open scoped BigOperators ComplexOrder MatrixOrder

/-- Real spectral powers, used on positive definite matrices. -/
noncomputable def FreewanHayajnehMatrixPower {n : ℕ}
    (X : Matrix (Fin n) (Fin n) ℂ) (q : ℝ) :
    Matrix (Fin n) (Fin n) ℂ :=
  cfc (fun x : ℝ => x ^ q) X

/-- Weighted geometric mean of positive definite matrices. -/
noncomputable def FreewanHayajnehWeightedMean {n : ℕ}
    (X Y : Matrix (Fin n) (Fin n) ℂ) (t : ℝ) :
    Matrix (Fin n) (Fin n) ℂ :=
  FreewanHayajnehMatrixPower X (1 / 2) *
    FreewanHayajnehMatrixPower
      (FreewanHayajnehMatrixPower X (-1 / 2) * Y *
        FreewanHayajnehMatrixPower X (-1 / 2)) t *
    FreewanHayajnehMatrixPower X (1 / 2)

/-- A norm on complex square matrices invariant under left and right unitary multiplication. -/
structure FreewanHayajnehUINorm (n : ℕ) where
  N : Matrix (Fin n) (Fin n) ℂ → ℝ
  nonneg : ∀ X, 0 ≤ N X
  eq_zero_iff : ∀ X, N X = 0 ↔ X = 0
  add_le : ∀ X Y, N (X + Y) ≤ N X + N Y
  smul_eq : ∀ (c : ℂ) X, N (c • X) = ‖c‖ * N X
  unitary_invariant : ∀ (U V : Matrix.unitaryGroup (Fin n) ℂ) X,
    N (U.val * X * V.val) = N X

/-- Freewan–Hayajneh (2024), Conjecture 2. -/
def wishpool_target_prop : Prop :=
  ∀ (n m : ℕ), 1 ≤ m → ∀ A B : Fin m → Matrix (Fin n) (Fin n) ℂ,
    (∀ i, (A i).PosDef) → (∀ i, (B i).PosDef) →
    ∀ t : ℝ, 0 ≤ t → t ≤ 1 → ∀ r : ℝ, 1 ≤ 2 * r → ∀ p : ℝ, 0 < p →
    ∀ N : FreewanHayajnehUINorm n,
      N.N (∑ i, FreewanHayajnehMatrixPower
        (FreewanHayajnehWeightedMean (A i ^ 2) (B i ^ 2) t) r) ≤
      N.N (FreewanHayajnehMatrixPower
        (FreewanHayajnehMatrixPower (∑ i, A i) ((1 - t) * p * r) *
          FreewanHayajnehMatrixPower (∑ i, B i) (2 * t * p * r) *
          FreewanHayajnehMatrixPower (∑ i, A i) ((1 - t) * p * r)) (1 / p))
