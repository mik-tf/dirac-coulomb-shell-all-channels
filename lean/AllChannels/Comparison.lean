/-!
# The test inequality in channel k

Pointwise algebra. Derivatives are hypotheses of the form `du = ...`; `ri` stands for `1/r`,
`e` for `1/(a * phi)`, and `k` is an arbitrary element of the ring. Zero Mathlib.
-/
open Lean.Grind
universe u
set_option linter.unusedSectionVars false
namespace AllChannels
variable {B : Type u} [CommRing B]

/-- Completed square behind the test inequality. -/
theorem completed_square (k a rho phi e ri f df g t dt : B)
    (he : a * phi * e = 1) (hg : g = df - k * ri * f)
    (ht : dt = -(2 * k * ri * t) + (rho - a * phi) - a * phi * t ^ 2) :
    g ^ 2 * e + (rho - a * phi) * f ^ 2
      = (dt * f ^ 2 + 2 * t * f * df) + a * phi * (g * e - t * f) ^ 2 := by
  subst hg; subst ht; grind

/-- The radial system gives the Riccati equation for `t = v/u`, multiplied by `u`. -/
theorem riccati (k a rho phi ri u v du dv t dt : B)
    (hu : du = k * ri * u + a * phi * v) (hv : dv = -(k * ri * v) + (rho - a * phi) * u)
    (ht : t * u = v) (hd : dt * u + t * du = dv) :
    dt * u = (-(2 * k * ri * t) + (rho - a * phi) - a * phi * t ^ 2) * u := by
  subst hu; subst hv; subst ht; grind

/-- The derivative of `u v`: the channel number cancels. -/
theorem uv_derivative (k a rho phi ri u v du dv : B)
    (hu : du = k * ri * u + a * phi * v) (hv : dv = -(k * ri * v) + (rho - a * phi) * u) :
    du * v + u * dv = a * phi * v ^ 2 + (rho - a * phi) * u ^ 2 := by
  subst hu; subst hv; grind

/-- The derivative of `r^k v`; `rk` is `r^k` and `drk = k r^(k-1)` its derivative. -/
theorem rkv_derivative (k a rho phi ri rk drk u v dv : B) (hr : drk = k * ri * rk)
    (hv : dv = -(k * ri * v) + (rho - a * phi) * u) :
    drk * v + rk * dv = rk * ((rho - a * phi) * u) := by
  subst hr; subst hv; grind

/-- With `f = u` the test function `g` equals `a phi0 v`. -/
theorem test_function (k a phi0 ri u v du : B) (hu : du = k * ri * u + a * phi0 * v) :
    du - k * ri * u = a * phi0 * v := by
  subst hu; grind

/-- Test integrand minus the derivative of `u v`. Here `q = 1/phi`. -/
theorem integrand_difference (a rho phi phi0 q u v : B) :
    (a * phi0 ^ 2 * v ^ 2 * q + (rho - a * phi) * u ^ 2)
        - (a * phi0 * v ^ 2 + (rho - a * phi0) * u ^ 2)
      = -(a * ((phi * u ^ 2 - phi0 ^ 2 * v ^ 2 * q) - (phi0 * u ^ 2 - phi0 * v ^ 2))) := by
  grind

end AllChannels
