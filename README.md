# Shell maximality for the critical Dirac charge in every angular channel, in graphene and in higher dimensions

Michaël Perreault (ORCID 0009-0003-0017-7658), Independent researcher

Version 1.0.1, 2026-12-25.

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25641775.svg)](https://doi.org/10.5281/zenodo.25641775)

A spherical positive charge of total coupling $a$ binds a Dirac particle until, at a critical coupling $a_c$, the lowest level of a given angular channel reaches the edge $-mc^2$ of the lower continuum. The paper determines which spherical charge distribution of a given size has the largest critical coupling in every real angular channel $k\ge 1/2$.

## Main results

- **Shell maximality in every channel:** among all spherical charge laws $\mu$ with $\int s^{2k}\,d\mu \le R^{2k}$, the uniform thin shell of radius $R$ has the largest critical coupling in channel $k$, at every $R>0$, and is the only maximiser. This covers gapped graphene ($k=1/2$), channels $\kappa=-k$ in three dimensions ($k=1,2,3,\dots$), and the lowest channel in dimension $d$ ($2k=d-1$).
- **Failure of the root mean square radius:** for every $k\ge 3/2$, the root mean square radius fails at small $R$; a two-sphere law of the same root mean square radius has a larger critical coupling than the shell, with threshold exponent $p_k > 2.35$ and $p_k \to \infty$ as $k \to \infty$. No fixed moment works in all channels.
- **Certified values:** a 512-bit fixed-point integer interval C99 program certifies $q_k$, $p_k$, and the critical couplings of the shell and uniform balls across six channels and gapped graphene, cross-checked at 45 digits in `mpmath` and by numerical integration.

The exact hypotheses are in the statements in the paper.

## Contents

- `dirac-coulomb-shell-all-channels.pdf` and `paper.md`: the paper.
- `intro/`: a plain-language companion introduction.
- `figures/`: the figures and the scripts that draw them.
- `code/`: the 512-bit C99 interval certificate program (`cert_all_channels.c`), build/audit script (`run_cert.sh`), `mpmath`/ODE cross-check (`crosscheck.py`), and helper script (`zero_radius_exponent.py`).
- `results/`: the recorded outputs, binary audit, build record, and SHA-256 manifest.
- `lean/`: a standalone Lean 4 check (27 theorems, no Mathlib, no `sorry`, standard axioms only) of steps of the hand proof.
- `PROVENANCE.md`: how the work was done.

## Verification

On Linux with gcc, Python 3 (`mpmath`, `numpy`, `scipy`), and Lean 4.36.0:

```
bash code/run_cert.sh
python3 code/crosscheck.py
cd lean && lake build && lake env lean AllChannels/Axioms.lean
```

`code/run_cert.sh` compiles at `-O0` and `-O2` with strict no-FMA flags, checks byte-identical output and zero floating-point instructions, and prints `CERTIFICATE PASSED`. What the Lean files prove and what they assume is listed in `lean/README.md`.

## Licenses

The paper, introduction, and figures are under CC BY 4.0 (`LICENSE-paper.md`). The code and Lean 4 sources are under the MIT license (`LICENSE`).
