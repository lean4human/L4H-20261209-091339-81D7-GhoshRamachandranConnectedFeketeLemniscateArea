import Mathlib.MeasureTheory.Measure.Lebesgue.Complex
import Mathlib.Algebra.Polynomial.BigOperators
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Order.Interval.Finset.Fin
import Mathlib.Topology.Connected.Basic

open scoped BigOperators ENNReal

/-- The product of pairwise distances, with one factor for each pair i < j. -/
noncomputable def feketeVandermonde {n : ℕ} (a : Fin n → ℂ) : ℝ :=
  ∏ i : Fin n, ∏ j ∈ Finset.Ioi i, ‖a i - a j‖

/-- A Fekete tuple maximizes the product of pairwise distances on K^n. -/
def feketeIsTuple (K : Set ℂ) {n : ℕ} (a : Fin n → ℂ) : Prop :=
  (∀ i, a i ∈ K) ∧ ∀ b : Fin n → ℂ, (∀ i, b i ∈ K) →
    feketeVandermonde b ≤ feketeVandermonde a

/-- The monic degree-n polynomials with every complex root in K. -/
def feketeAdmissible (K : Set ℂ) (n : ℕ) (p : Polynomial ℂ) : Prop :=
  p.Monic ∧ p.natDegree = n ∧ ∀ z : ℂ, p.IsRoot z → z ∈ K

/-- Planar Lebesgue measure of the strict unit sublevel set. -/
noncomputable def feketeLemniscateArea (p : Polynomial ℂ) : ℝ≥0∞ :=
  MeasureTheory.volume {z : ℂ | ‖p.eval z‖ < 1}

/-- The exact minimization question after Proposition 3.6. -/
def wishpool_target_prop : Prop :=
  ∀ (K : Set ℂ) (n : ℕ), 1 ≤ n → ∀ a : Fin n → ℂ,
    IsConnected K → IsCompact K → feketeIsTuple K a →
    ∀ p : Polynomial ℂ, feketeAdmissible K n p →
      feketeLemniscateArea (∏ i : Fin n, (Polynomial.X - Polynomial.C (a i))) ≤
        feketeLemniscateArea p
