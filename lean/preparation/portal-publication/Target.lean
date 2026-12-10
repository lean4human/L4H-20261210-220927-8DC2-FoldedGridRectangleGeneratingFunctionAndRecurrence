import Mathlib.Data.Finset.Prod
import Mathlib.Data.Nat.Choose.Cast
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.Tactic

open Finset PowerSeries

def foldedGridRectangleCount (n : ℕ) : ℕ :=
  let r := 2 ^ (n / 2)
  let s := 2 ^ ((n + 1) / 2)
  ((((range (r + 1)) ×ˢ (range (r + 1))).filter (fun p => p.1 < p.2)) ×ˢ
    (((range (s + 1)) ×ˢ (range (s + 1))).filter (fun p => p.1 < p.2))).card

noncomputable def foldedGridRectangleSeries : PowerSeries ℚ := mk (fun n => (foldedGridRectangleCount n : ℚ))

def wishpool_target_prop : Prop :=
  (foldedGridRectangleSeries = (1 - 3 * X - 9 * X ^ 2 + 24 * X ^ 3) *
    ((1 - 2 * X) * (1 - 4 * X) * (1 - 8 * X ^ 2))⁻¹) ∧
  (∀ n : ℕ, 4 ≤ n → (foldedGridRectangleCount n : ℤ) =
    6 * (foldedGridRectangleCount (n - 1) : ℤ) - 48 * (foldedGridRectangleCount (n - 3) : ℤ) + 64 * (foldedGridRectangleCount (n - 4) : ℤ))
