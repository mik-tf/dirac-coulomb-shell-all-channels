"""Not part of any proof. In the limit R -> 0 (w = k, j = 1, rho = 0) find by bisection the smallest
p for which h_p of equation (15) is nonnegative on a grid. Outside the sphere u + v is constant."""
import numpy as np
from scipy.special import jv
from scipy.integrate import cumulative_trapezoid as cum

def smallest(k, n=200001, top=40.0):
    t = np.linspace(-14.0, 0.0, n)            # s = exp(t) inside
    r = np.exp(t)
    u, v = np.sqrt(r) * jv(k - .5, k * r), np.sqrt(r) * jv(k + .5, k * r)
    U, W = cum(u * u * r, x=t, initial=0), cum(v * v * r, x=t, initial=0)
    M, c = U[-1] + W[-1], u[-1] - v[-1]
    T = np.linspace(0.0, top, n)              # s = exp(T) outside
    R = np.exp(T)
    uo = u[-1] + k * c * T
    vo = c - uo
    Uo, Wo = U[-1] + cum(uo**2 * R, x=T, initial=0), W[-1] + cum(vo**2 / R, x=T, initial=0)
    g_in = cum(-(U / r + W * r), x=t, initial=0)
    g_in -= g_in[-1]                          # g_0(s) - g_0(1)
    g_out = cum(-(Uo / R + Wo * R), x=T, initial=0)
    a, b = (np.abs(t) > .02), (T > .02)       # near s = 1 the condition is p >= p_k
    def ok(p):
        hi = g_in + M / p * (r**p - 1)
        ho = g_out / R**p + M / p * (1 - R**-p)
        return hi[a].min() > 0 and ho[b].min() > 0
    q = v[-1] / u[-1]
    lo, hi = 2 * q / (1 - q)**2, 2 * k + .01
    if ok(lo): return lo, lo
    for _ in range(40):
        m = (lo + hi) / 2
        lo, hi = (lo, m) if ok(m) else (m, hi)
    return 2 * q / (1 - q)**2, hi

if __name__ == "__main__":
    for k in (.5, 1, 1.5, 2, 3):
        print("k = %-4s p_k = %.4f   sufficient at zero radius: %.4f   2k = %g" % ((k,) + smallest(k) + (2 * k,)))
