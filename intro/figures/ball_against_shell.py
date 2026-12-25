"""Intro figure: critical charge of the uniform ball minus that of the shell, equal rms radius 20 fm."""
import sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "figures"))
from common import plt, couplings, save, BLUE, RED, GREY
c = couplings()
ks = [1, 1.5, 2, 2.5, 3]
d = [c[k, 20, "ball, rms"] - c[k, 20, "shell"] for k in ks]
assert d[0] < 0 < min(d[1:])
fig, ax = plt.subplots(figsize=(5.8, 3.3))
ax.bar(range(5), d, width=0.55, color=[BLUE if y < 0 else RED for y in d])
for i, y in enumerate(d):
    ax.annotate(f"{y:+.2f}", (i, y), xytext=(0, 4 if y > 0 else -4), textcoords="offset points",
                ha="center", va="bottom" if y > 0 else "top", fontsize=9)
ax.axhline(0, color=GREY, lw=0.9)
ax.set_xticks(range(5), ["1", "3/2", "2", "5/2", "3"])
ax.set_ylim(-0.5, 1.1)
ax.set_xlabel("angular channel $k$"); ax.set_ylabel("ball minus shell\n(units of charge)")
save(fig, "ball_against_shell.png", Path(__file__).resolve().parent)
print([round(y, 4) for y in d])
