import Mathlib.Data.Fintype.Perm
import Mathlib.MeasureTheory.Integral.Bochner.Basic

open MeasureTheory

/-- A classical occurrence selects increasing positions and preserves relative value order. -/
def ElveyPrice.Contains {k n : ℕ} (σ : Equiv.Perm (Fin k)) (π : Equiv.Perm (Fin n)) : Prop :=
  ∃ positions : Fin k ↪o Fin n,
    ∀ i j, π (positions i) < π (positions j) ↔ σ i < σ j

noncomputable def ElveyPrice.avoidanceCount {k : ℕ} (σ : Equiv.Perm (Fin k)) (n : ℕ) : ℕ :=
  Nat.card {π : Equiv.Perm (Fin n) // ¬ ElveyPrice.Contains σ π}

/-- A nonnegative Borel measure on the real line is concentrated on `[0, ∞)`
when it gives the negative half-line measure zero. -/
def ElveyPrice.IsStieltjesMomentSequence (a : ℕ → ℕ) : Prop :=
  ∃ μ : Measure ℝ, μ (Set.Iio 0) = 0 ∧
    ∀ n : ℕ, Integrable (fun x : ℝ => x ^ n) μ ∧
      (∫ x : ℝ, x ^ n ∂μ) = (a n : ℝ)

/-- Elvey Price's question as stated in Liang–Sagan, Question 8.7. -/
def wishpool_target_prop : Prop :=
  ∀ (k : ℕ), 2 ≤ k → ∀ σ : Equiv.Perm (Fin k),
    ElveyPrice.IsStieltjesMomentSequence (ElveyPrice.avoidanceCount σ)
