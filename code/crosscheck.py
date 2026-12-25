"""Independent check of ../results/cert_all_channels.txt in mpmath (45 digits), no shared code.

q, p_loc : quotient of mpmath Bessel functions.
shell    : the closed equation, interior from mpmath besselj, exterior from besselk of imaginary order.
ball     : interior by the Taylor series of the radial system in powers of r^2, exterior as above.
In each case the mismatch must change sign across the certified bracket and keep one sign on a
grid below it. A few rows are also integrated as an ordinary differential equation with scipy.
"""
import re, sys
from pathlib import Path
from fractions import Fraction
from mpmath import mp, mpf, sqrt, besselj, besselk
import numpy as np
from scipy.integrate import solve_ivp

mp.dps = 45
ALPHA_INV, LC = mpf('137.035999084'), mpf('386.15926796')

def outer(k, a, r):
    m, x = 2j * sqrt(a * a - k * k), 2 * sqrt(a * r)
    f = besselk(m, x).real
    d = -(besselk(m - 1, x) + besselk(m + 1, x)).real / 2
    return f, x * d / 2

def mismatch(k, a, rho, X):
    """positive below the critical coupling; X is None for the shell of radius 1"""
    r = rho * (X or 1)
    if X is None:
        b = a - r; w = sqrt(a * b); j = sqrt(b / a)
        u, v = besselj(k - mpf(1) / 2, w), -j * besselj(k + mpf(1) / 2, w)
    else:                       # u = sum p_i r^(k+2i), v = sum q_i r^(k+1+2i), a phi = a(3 - r^2)/2
        p, q = [mpf(1)], []
        for i in range(60):
            q.append(((r - 3 * a / 2) * p[i] + (a / 2 * p[i - 1] if i else 0)) / (2 * k + 1 + 2 * i))
            p.append((3 * a / 2 * q[i] - (a / 2 * q[i - 1] if i else 0)) / (2 * i + 2))
        u, v = sum(p), sum(q)
    f, d = outer(k, a, r)
    return (k * u + a * v) * f - u * d

def ode_mismatch(k, a, rho, X):
    k, a, r = float(k), float(a), float(rho * (X or 1))
    pot = (lambda s: 1.0) if X is None else (lambda s: (3 - s * s) / 2)
    def f(s, y):                # u = s^k g, v = s^k h
        g, h = y; c = a * pot(s)
        return [c * h, -2 * k * h / s + (r - c) * g]
    e = 1e-6
    y = solve_ivp(f, (e, 1), [1, (r - a * pot(0)) * e / (2 * k + 1)], method='DOP853', rtol=1e-12, atol=1e-14).y[:, -1]
    F, D = outer(mpf(k), mpf(a), mpf(r))
    return float((k + a * y[1] / y[0]) * F - D)

lines = (Path(__file__).resolve().parent.parent / 'results' / 'cert_all_channels.txt').read_text().splitlines()
bad = n = odes = 0
for L in lines:
    m = re.search(r'in \[([\d.]+), ([\d.]+)\]', L)
    if not m: continue
    lo, hi = mpf(m[1]), mpf(m[2]); n += 1
    if L.startswith('k') and 'R =' not in L:
        k = mpf(Fraction(re.match(r'k = ([\d/]+)', L)[1]).numerator) / Fraction(re.match(r'k = ([\d/]+)', L)[1]).denominator
        q = besselj(k + mpf(1) / 2, k) / besselj(k - mpf(1) / 2, k)
        ok = lo <= (q if ': q in' in L else 2 * q / (1 - q) ** 2) <= hi
    else:
        if L.startswith('R'):
            f = Fraction(re.match(r'R = ([\d/]+)', L)[1]); k = mpf(1) / 2; rho = 2 * mpf(f.numerator) / f.denominator; scale = 1
        else:
            f = Fraction(re.match(r'k = ([\d/]+)', L)[1]); k = mpf(f.numerator) / f.denominator
            rho = 2 * mpf(re.search(r'R = (\d+)', L)[1]) / LC; scale = ALPHA_INV
        X = None if 'shell' in L else sqrt(mpf(5) / 3) if 'rms' in L else mpf(4) / 3 if 'mean' in L else ((2 * k + 3) / 3) ** (1 / (2 * k))
        a0, a1 = lo / scale, hi / scale
        ok = mismatch(k, a0, rho, X) > 0 > mismatch(k, a1, rho, X)
        start = k if X else max(k, rho)
        ok = ok and all(mismatch(k, start + (a0 - start) * mpf(i) / 12, rho, X) > 0 for i in range(1, 12))
        if n % 5 == 0:
            odes += 1; d = mpf('1e-7')
            ok = ok and ode_mismatch(k, a0 - d, rho, X) > 0 > ode_mismatch(k, a1 + d, rho, X)
    if not ok: bad += 1; print('VIOLATION', L)
print(f'brackets checked: {n}; also by numerical integration: {odes}; violations: {bad}')
sys.exit(bad != 0)
