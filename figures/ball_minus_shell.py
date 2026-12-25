"""Figure 2: uniform ball minus shell at equal root mean square radius, relative to the shell."""
from common import plt, couplings, save, GREY
from matplotlib.ticker import NullLocator
c = couplings()
names = {0.5: "1/2", 1: "1", 1.5: "3/2", 2: "2", 2.5: "5/2", 3: "3"}
marks = dict(zip(names, "osD^vP"))
cmap = plt.get_cmap("viridis")
fig, ax = plt.subplots(figsize=(5.8, 3.6))
for i, (k, n) in enumerate(names.items()):
    R = sorted(r for kk, r, law in c if kk == k and law == "shell")
    y = [100 * (c[k, r, "ball, rms"] / c[k, r, "shell"] - 1) for r in R]
    ax.plot(R, y, marker=marks[k], ms=4, lw=1.2, color=cmap(0.88 * i / 5), label=f"$k={n}$")
ax.axhline(0, color=GREY, lw=0.9, ls="--")
ax.set_xscale("log"); ax.set_xticks([1, 7, 20, 100], ["1", "7", "20", "100"])
ax.xaxis.set_minor_locator(NullLocator())
ax.set_xlabel("root mean square radius (fm)"); ax.set_ylabel("ball minus shell (%)")
ax.legend(frameon=False, fontsize=9, loc="lower left", ncol=2)
save(fig, "ball_minus_shell.png")
