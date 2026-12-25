import AllChannels.Jensen
/-!
# The local exponent at zero radius

Barriers for `x y' = x^2 - (2k-1) y + y^2` and the bound that rules out the second moment for
`k >= 3/2`. Zero Mathlib.
-/
open Lean.Grind
universe u
set_option linter.unusedSectionVars false
namespace AllChannels
variable {K : Type u} [Field K] [LE K] [LT K] [Std.LawfulOrderLT K] [Std.IsLinearOrder K]
  [OrderedRing K]

/-- `x^2/k` is a strict supersolution on `0 < x <= k`: `X = x^2`, `ki = 1/k`, `X ki^2 <= 1`. -/
theorem upper_barrier (k ki X : K) (hk : k * ki = 1) (hki : 0 < ki) (hX : 0 < X)
    (hx : X * ki ^ 2 ≤ 1) :
    X - (2 * k - 1) * (X * ki) + (X * ki) ^ 2 < 2 * (X * ki) := by
  have a := OrderedRing.mul_pos hX hki
  have b := OrderedRing.mul_nonneg (Std.le_of_lt hX) (show 0 ≤ 1 - X * ki ^ 2 by grind)
  have c : X - (2 * k - 1) * (X * ki) + (X * ki) ^ 2 = X * ki - X * (1 - X * ki ^ 2) := by grind
  grind

/-- `al x^2 + be x^4` is a strict subsolution, `al = 1/(2k+1)`, `be = al^2/(2k+3)`. -/
theorem lower_barrier (k al be X : K) (h1 : (2 * k + 1) * al = 1)
    (h2 : (2 * k + 3) * be = al ^ 2) (ha : 0 < al) (hb : 0 < be) (hX : 0 < X) :
    2 * al * X + 4 * be * X ^ 2
      < X - (2 * k - 1) * (al * X + be * X ^ 2) + (al * X + be * X ^ 2) ^ 2 := by
  have p := OrderedRing.mul_pos (OrderedRing.mul_pos ha hb) (OrderedRing.mul_pos hX hX)
  have q := OrderedRing.mul_pos p hX
  have r := sq_nonneg' (be * X ^ 2)
  have e : X - (2 * k - 1) * (al * X + be * X ^ 2) + (al * X + be * X ^ 2) ^ 2
      - (2 * al * X + 4 * be * X ^ 2) = 2 * (al * be * (X * X) * X) + (be * X ^ 2) ^ 2 := by
    grind
  grind

/-- `q > 2/5` and `q < 1` give `2 q > 2 (1-q)^2`: the local exponent exceeds two. -/
theorem exponent_gt_two (q : K) (h : 2 < 5 * q) (h1 : q < 1) :
    2 * (1 - q) ^ 2 < 2 * q := by
  have a := OrderedRing.mul_pos (show 0 < 5 * q - 2 by grind) (show 0 < 13 - 5 * q by grind)
  have e : (5 * q - 2) * (13 - 5 * q) = 75 * q - 25 * q ^ 2 - 26 := by grind
  grind

end AllChannels
