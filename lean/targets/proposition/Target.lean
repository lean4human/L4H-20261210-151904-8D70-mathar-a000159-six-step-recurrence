import Mathlib

open Polynomial
open scoped BigOperators

/-- A058087's displayed rook sum, with the source's U_0 = 1 convention. -/
noncomputable def MatharA000159Target.U (n : ℕ) : Polynomial ℚ :=
  if n = 0 then 1 else
    ∑ k ∈ Finset.range (n + 1),
      C (((2 * n : ℕ) : ℚ) / ((2 * n - k : ℕ) : ℚ) *
        (Nat.choose (2 * n - k) k : ℚ) * (Nat.factorial (n - k) : ℚ)) *
        (X - 1) ^ k

/-- Descending row order gives A058087(n,n-3) = [t^3] U_n(t) for n ≥ 3. -/
noncomputable def MatharA000159Target.a (n : ℕ) : ℚ := (MatharA000159Target.U n).coeff 3

/-- Mathar's first A000159 FORMULA conjecture on the sequence's full domain. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 9 ≤ n →
    2 * (-252307 * (n : ℚ) + 1041077) * MatharA000159Target.a n +
    (504614 * (n : ℚ) ^ 2 - 3362985 * (n : ℚ) + 5118150) * MatharA000159Target.a (n - 1) +
    (1280831 * (n : ℚ) ^ 2 - 7397886 * (n : ℚ) + 6461565) * MatharA000159Target.a (n - 2) +
    (746598 * (n : ℚ) ^ 2 - 2913543 * (n : ℚ) - 1336090) * MatharA000159Target.a (n - 3) +
    (-405481 * (n : ℚ) ^ 2 + 6175011 * (n : ℚ) - 15469320) * MatharA000159Target.a (n - 4) +
    (-375862 * (n : ℚ) ^ 2 + 4098537 * (n : ℚ) - 8846430) * MatharA000159Target.a (n - 5) +
    2 * (-187931 * (n : ℚ) + 560630) * MatharA000159Target.a (n - 6) = 0
