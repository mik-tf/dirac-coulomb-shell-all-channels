/-!
# Derivatives of the kernel, channel k and moment order p

`si` is `1/s`; `t`, `ti` are `s^(p-1)` and its inverse; `c` is `s^(-(p+2))`. The powers enter
only through the relations stated as hypotheses, so `p` may be any real number. Zero Mathlib.
-/
open Lean.Grind
universe u
set_option linter.unusedSectionVars false
namespace AllChannels
variable {B : Type u} [CommRing B]

/-- `h' = - s^(p-1) B`. -/
theorem h_derivative (si t ti U W M : B) (ht : t * ti = 1) :
    (-(U * si ^ 2) - W) + M * t = -(t * (U * si ^ 2 * ti + W * ti - M)) := by
  grind

/-- `B' = - s^(-(p+2)) Psi` inside the shell. -/
theorem B_derivative_inside (p s c U W u v dU dW : B) (hU : dU = u ^ 2) (hW : dW = v ^ 2) :
    dU * (s * c) - (p + 1) * U * c + dW * (s ^ 3 * c) - (p - 1) * W * (s ^ 2 * c)
      = -(c * ((p + 1) * U + (p - 1) * s ^ 2 * W - s * u ^ 2 - s ^ 3 * v ^ 2)) := by
  subst hU; subst hW; grind

/-- `B' = - s^(-(p+2)) Psi` outside the shell. -/
theorem B_derivative_outside (p s si c U W u v dU dW : B) (hs : s * si = 1)
    (hU : dU = u ^ 2) (hW : dW = v ^ 2 * si ^ 2) :
    dU * (s * c) - (p + 1) * U * c + dW * (s ^ 3 * c) - (p - 1) * W * (s ^ 2 * c)
      = -(c * ((p + 1) * U + (p - 1) * s ^ 2 * W - s * u ^ 2 - s * v ^ 2)) := by
  subst hU; subst hW; grind

/-- The derivative of `Psi` outside the shell, all `k` and `p`. -/
theorem Psi_derivative_outside (k p a rho s si W u v du dv dU dW : B) (hs : s * si = 1)
    (hU : dU = u ^ 2) (hW : dW = v ^ 2 * si ^ 2)
    (hu : du = k * si * u + a * si * v) (hv : dv = -(k * si * v) + (rho - a * si) * u) :
    (p + 1) * dU + ((p - 1) * (2 * s * W + s ^ 2 * dW)) - (u ^ 2 + 2 * s * u * du)
        - (v ^ 2 + 2 * s * v * dv)
      = (p - 2 * k) * u ^ 2 + (p - 2 + 2 * k) * v ^ 2 - 2 * rho * s * (u * v)
        + 2 * (p - 1) * s * W := by
  subst hU; subst hW; subst hu; subst hv; grind

/-- Virial derivative inside the shell for the rescaled pair `u' = k u/s - w y`,
`y' = - k y/s + w u`: both sides vanish at the centre. -/
theorem virial_derivative (k w s si u y du dy : B) (hs : s * si = 1)
    (hu : du = k * si * u - w * y) (hy : dy = -(k * si * y) + w * u) :
    (u ^ 2 + y ^ 2) + s * (2 * u * du + 2 * y * dy)
      = (2 * k + 1) * u ^ 2 - (2 * k - 1) * y ^ 2 := by
  subst hu; subst hy; grind

/-- The derivative of `u y` inside the shell. -/
theorem uy_derivative (k w si u y du dy : B)
    (hu : du = k * si * u - w * y) (hy : dy = -(k * si * y) + w * u) :
    du * y + u * dy = w * (u ^ 2 - y ^ 2) := by
  subst hu; subst hy; grind

/-- `((2k+1) U - s u^2)' = 2 w s u y`. -/
theorem bracket_derivative (k w s si u y du dU : B) (hs : s * si = 1) (hU : dU = u ^ 2)
    (hu : du = k * si * u - w * y) :
    (2 * k + 1) * dU - (u ^ 2 + 2 * s * u * du) = 2 * w * s * (u * y) := by
  subst hU; subst hu; grind

/-- Decomposition of `Psi` at `p = 2k` inside the shell. `v = - j y`, `W = j^2 V`,
`th = j^2 s^2`; the virial identity is the hypothesis `hvir`. -/
theorem Psi_decomposition (k j s th U V W u v y : B) (hv : v = -(j * y)) (hW : W = j ^ 2 * V)
    (hth : th = j ^ 2 * s ^ 2)
    (hvir : (2 * k + 1) * U - (2 * k - 1) * V = s * (u ^ 2 + y ^ 2)) :
    (2 * k + 1) * U + (2 * k - 1) * s ^ 2 * W - s * u ^ 2 - s ^ 3 * v ^ 2
      = (1 - th) * ((2 * k + 1) * U - s * u ^ 2) + 2 * th * ((2 * k - 1) * V) := by
  subst hv; subst hW; subst hth; grind

/-- Limit of zero radius: the boundary density minus the interior mass, from the virial identity
and the integral of `(u y)' = k (u^2 - y^2)`. -/
theorem local_exponent (k U V u y : B)
    (hvir : (2 * k + 1) * U - (2 * k - 1) * V = u ^ 2 + y ^ 2) (hd : k * (U - V) = u * y) :
    (u ^ 2 + y ^ 2) - (U + V) = 2 * (u * y) ∧ U + V = (u - y) ^ 2 := by
  constructor <;> grind

end AllChannels
