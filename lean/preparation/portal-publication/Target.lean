import Mathlib

open scoped BigOperators ComplexOrder MatrixOrder Matrix.Norms.L2Operator

def gudderIsPOVM {d k : ℕ} (A : Fin k → Matrix (Fin d) (Fin d) ℂ) : Prop :=
  (∀ x, (A x).PosSemidef) ∧ ∑ x, A x = 1

noncomputable def gudderSequentialProduct {d : ℕ}
    (E F : Matrix (Fin d) (Fin d) ℂ) : Matrix (Fin d) (Fin d) ℂ :=
  CFC.sqrt E * F * CFC.sqrt E

def wishpool_target_prop : Prop :=
  ∀ (d m n : ℕ) (A : Fin m → Matrix (Fin d) (Fin d) ℂ)
    (B : Fin n → Matrix (Fin d) (Fin d) ℂ),
    0 < m → 0 < n → gudderIsPOVM A → gudderIsPOVM B →
    ((∀ y, (∑ x, gudderSequentialProduct (A x) (B y)) = (1 / n : ℂ) • 1) ∧
      (∀ x, (∑ y, gudderSequentialProduct (B y) (A x)) = (1 / m : ℂ) • 1)) →
    ∀ x y, gudderSequentialProduct (A x) (B y) = (1 / n : ℂ) • A x ∧
      gudderSequentialProduct (B y) (A x) = (1 / m : ℂ) • B y
