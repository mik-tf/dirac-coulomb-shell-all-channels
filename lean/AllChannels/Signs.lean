import AllChannels.Jensen
/-!
# Signs for `p = 2k`, `k >= 1/2`

Zero Mathlib.
-/
open Lean.Grind
universe u
set_option linter.unusedSectionVars false
namespace AllChannels
variable {K : Type u} [Field K] [LE K] [LT K] [Std.LawfulOrderLT K] [Std.IsLinearOrder K]
  [OrderedRing K]

/-- `Psi > 0` inside the shell, from the decomposition in `Kernel`. -/
theorem Psi_inside_pos (k th X V : K) (hk : 1 ≤ 2 * k) (h0 : 0 ≤ th) (h1 : th < 1)
    (hX : 0 < X) (hV : 0 ≤ V) : 0 < (1 - th) * X + 2 * th * ((2 * k - 1) * V) := by
  have a := OrderedRing.mul_pos (show 0 < 1 - th by grind) hX
  have b := OrderedRing.mul_nonneg (show 0 ≤ 2 * k - 1 by grind) hV
  have c := OrderedRing.mul_nonneg h0 b
  grind

/-- `Psi' > 0` outside the shell at `p = 2k`; `z = u v < 0`. -/
theorem Psi_outside_pos (k rho s W v z : K) (hk : 1 ≤ 2 * k) (hr : 0 < rho) (h0 : 0 < s)
    (hW : 0 ≤ W) (hz : z < 0) :
    0 < (4 * k - 2) * v ^ 2 - 2 * rho * s * z + 2 * (2 * k - 1) * s * W := by
  have c := OrderedRing.mul_pos (OrderedRing.mul_pos hr h0) (show 0 < -z by grind)
  have d := OrderedRing.mul_nonneg (show 0 ≤ 2 * k - 1 by grind)
    (OrderedRing.mul_nonneg (Std.le_of_lt h0) hW)
  have e := OrderedRing.mul_nonneg (show 0 ≤ 2 * k - 1 by grind) (sq_nonneg' v)
  grind

end AllChannels
