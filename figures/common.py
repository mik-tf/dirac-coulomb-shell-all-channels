"""Shared style, and the reader of ../results/cert_all_channels.txt (left ends of the enclosures)."""
import re
from fractions import Fraction
from pathlib import Path
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

HERE = Path(__file__).resolve().parent
TEXT = (HERE.parent / "results" / "cert_all_channels.txt").read_text()
plt.rcParams.update({"font.family": "serif", "mathtext.fontset": "cm", "font.size": 10,
                     "axes.spines.top": False, "axes.spines.right": False, "axes.linewidth": 0.7})
BLUE, RED, GREY = "#1f4e79", "#b5472f", "#666666"

def exponents():
    return [(float(Fraction(k)), float(v)) for k, v in
            re.findall(r"^k = (\S+): p_loc in \[([\d.]+),", TEXT, re.M)]

def couplings():
    """{(k, R in fm, law): critical coupling times 1/alpha}"""
    return {(float(Fraction(k)), int(r), law): float(v) for k, r, law, v in
            re.findall(r"^k = (\S+), R = (\d+) fm: (.+?) in \[([\d.]+),", TEXT, re.M)}

def graphene(law):
    return sorted((float(Fraction(r)), float(v)) for r, l, v in
                  re.findall(r"^R = (\S+): (.+?) in \[([\d.]+),", TEXT, re.M) if l == law)

def save(fig, name, where=HERE):
    fig.tight_layout()
    fig.savefig(Path(where) / name, dpi=220, metadata={"Software": None})
