import Mathlib

open scoped Matrix ComplexOrder

/-- Left Kirkwood–Dirac symbol in the bases given by the columns of A and B. -/
noncomputable def SprietKDReal.symbolLeft {d : ℕ}
    (A B : Matrix.unitaryGroup (Fin d) ℂ)
    (C : Matrix (Fin d) (Fin d) ℂ) (a b : Fin d) : ℂ :=
  (((A : Matrix (Fin d) (Fin d) ℂ)ᴴ * (B : Matrix (Fin d) (Fin d) ℂ)) a b)⁻¹ *
    (((A : Matrix (Fin d) (Fin d) ℂ)ᴴ * C * (B : Matrix (Fin d) (Fin d) ℂ)) a b)

/-- A Hermitian matrix whose left Kirkwood–Dirac symbol is real at every entry. -/
def SprietKDReal.IsKDReal {d : ℕ} (A B : Matrix.unitaryGroup (Fin d) ℂ)
    (C : Matrix (Fin d) (Fin d) ℂ) : Prop :=
  C.IsHermitian ∧ ∀ a b : Fin d, (SprietKDReal.symbolLeft A B C a b).im = 0

/-- The symmetric logarithmic derivative equation at zero for the unitary flow. -/
def SprietKDReal.IsSLD {d : ℕ} (ρ X L : Matrix (Fin d) (Fin d) ℂ) : Prop :=
  L.IsHermitian ∧ Complex.I • (ρ * X - X * ρ) = (1 / 2 : ℂ) • (L * ρ + ρ * L)

/-- Quantum Fisher information in the convention of Appendix E. -/
noncomputable def SprietKDReal.qfi {d : ℕ} (ρ L : Matrix (Fin d) (Fin d) ℂ) : ℝ :=
  (Matrix.trace (ρ * L * L)).re

/-- The conjecture following equation (6.23) of arXiv:2511.01996v2. -/
def wishpool_target_prop : Prop :=
  ∀ (d : ℕ), 0 < d →
    ∀ (A B : Matrix.unitaryGroup (Fin d) ℂ),
      (∀ a b : Fin d,
        (((A : Matrix (Fin d) (Fin d) ℂ)ᴴ * (B : Matrix (Fin d) (Fin d) ℂ)) a b) ≠ 0) →
      ∀ (ρ X : Matrix (Fin d) (Fin d) ℂ),
        (ρ.PosSemidef ∧ Matrix.trace ρ = 1) →
        SprietKDReal.IsKDReal A B ρ → SprietKDReal.IsKDReal A B X →
        (∃ L : Matrix (Fin d) (Fin d) ℂ, SprietKDReal.IsSLD ρ X L) ∧
          ∀ (L : Matrix (Fin d) (Fin d) ℂ),
            SprietKDReal.IsSLD ρ X L → SprietKDReal.qfi ρ L ≠ 0 →
            ¬ SprietKDReal.IsKDReal A B L
