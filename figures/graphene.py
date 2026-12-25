"""Figure 3: critical coupling of a shell-shaped impurity in the gapped sheet, k = 1/2."""
from common import plt, graphene, save, BLUE, GREY
from matplotlib.ticker import NullLocator
R, a = zip(*graphene("shell"))
assert len(R) == 6
fig, ax = plt.subplots(figsize=(5.8, 3.4))
ax.plot(R, a, "o-", color=BLUE, ms=4, lw=1.3)
ax.axhline(0.5, color=GREY, lw=0.9, ls=":")
ax.text(0.5, 0.44, "point impurity, $1/2$", color=GREY, ha="right", va="top")
ax.set_xscale("log")
ax.set_xticks(R, ["1/1000", "1/100", "1/20", "1/10", "1/4", "1/2"], fontsize=9)
ax.xaxis.set_minor_locator(NullLocator())
ax.set_ylim(0.25, 1.95)
ax.set_xlabel(r"shell radius $R$ in units of $\hbar/mv_F$"); ax.set_ylabel("critical coupling $a_c$")
save(fig, "graphene.png")
