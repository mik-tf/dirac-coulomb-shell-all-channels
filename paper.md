---
title: "Shell maximality for the critical Dirac charge in every angular channel, in graphene and in higher dimensions"
description: "Among spherical charge laws with a given moment of order 2k, the thin shell has the largest critical coupling in the Dirac channel k, at every size, with equality only for the shell; the root mean square radius fails for every k at least 3/2."
author: "Michaël Perreault"
date: "2026-12-25"
format: "article"
mainfont: "Latin Modern Roman"
mainfontoptions: "SmallCapsFont=Latin Modern Roman Caps"
sansfont: "Latin Modern Sans"
monofont: "DejaVu Sans Mono"
greekfont: "cmunrm.otf"
greekfontoptions: "BoldFont=cmunbx.otf,ItalicFont=cmunti.otf,BoldItalicFont=cmunbi.otf"
toc: false
header_footer_policy: "all"
footer: "© 2026 Michaël Perreault · CC BY 4.0"
pageof: true
date_footer: "YYYY-MM-DD"
header_title: "Shell maximality in every angular channel"
header-includes:
  - \newtheorem{proposition}[theorem]{Proposition}
  - \usepackage{float}
  - \floatplacement{figure}{H}
---

Michaël Perreault, ORCID 0009-0003-0017-7658, Independent researcher.

**Abstract.** A spherical positive charge of total coupling $a$ binds a Dirac particle until, at a critical coupling $a_c$, the lowest level of a given angular channel reaches the edge $-mc^2$ of the lower continuum. We ask which charge distribution of a given size has the largest $a_c$. For the radial Dirac system with real angular parameter $k\ge 1/2$ and potential $-a\int\mu(ds)/\max(r,s)$, we prove that among all charge laws $\mu$ with $\int s^{2k}d\mu\le R^{2k}$ the uniform thin shell of radius $R$ has the largest critical coupling, at every $R$, and is the only maximiser. The case $k=1/2$ is a charged impurity centred on a gapped graphene sheet; $k=1,2,3,\dots$ are the channels $\kappa=-k$ in three dimensions; $k=(d-1)/2$ is the lowest channel in dimension $d$, where the exponent $2k$ is $d-1$. The root mean square radius is therefore enough for $d=2$ and $d=3$. We prove that it is not enough for any $k\ge3/2$: at small $R$ a law with two spheres and the same root mean square radius has a larger $a_c$ than the shell. No fixed moment works in all channels. The critical coupling of the shell solves a closed equation in Bessel functions, and an integer interval computation encloses it, with that of the uniform ball, for six channels and for graphene. In the channel $k=2$ the uniform ball beats the shell of the same root mean square radius at each of the radii computed, $1$, $7$, $20$ and $100$ fm.

**Keywords.** Dirac operator, critical charge, supercritical field, finite nucleus, graphene, charged impurity, extremal problem, Bessel functions, interval arithmetic.

*Version 1.0.1, 2026-12-25. DOI: [10.5281/zenodo.25641775](https://doi.org/10.5281/zenodo.25641775). CC BY 4.0; the accompanying code is MIT-licensed.*

# Introduction {#sec.intro}

The energy of a Dirac electron near a point charge $Z$ ceases to be real when $Z\alpha>1$. Pomeranchuk and Smorodinsky [PS45] noticed that a nucleus of finite size removes the difficulty: the lowest level then moves down continuously and reaches the lower continuum at a critical charge which depends on the size and shape of the nucleus. The theory was developed in [PG69], [ZP72] and [RG77], and precise values were computed in [SMR74]. The same mechanism occurs in graphene, where the effective fine structure constant is of order one and the critical coupling of a point impurity in the massless sheet is $1/2$ [PNC07], [SKL07]. The supercritical centre with gapped quasiparticles was studied in [GGG09], and a gapped sheet with a charged impurity in [PKC08].

How does the critical charge depend on the shape? Esteban, Lewin and Séré [ELS21b], [ELS23] ask which distribution gives the strongest attraction and conjecture that it is the point charge; Ammari and Qiu [AQ26] announce a proof. With the min-max description of eigenvalues in a gap [DES00], [ELS21b] defines a universal critical number $\nu_1$: below it the lowest eigenvalue does not reach the lower continuum for any non-negative charge distribution, spherical or not. It is proved there that $2/(\pi/2+2/\pi)\le\nu_1\le1$, where the lower bound is about $0.9$, and the conjecture gives $\nu_1=1$. That number is an infimum over all shapes. The opposite question, which distribution of a given size gives the weakest attraction, needs a definition of size. In [Per26b] it was shown that in the lowest channel of the three-dimensional problem the thin shell is the unique maximiser of the critical charge at fixed root mean square radius. Here we treat all angular channels at once, and with them graphene and the lowest channel in every dimension.

The results are the following. Let $k\ge1/2$ be the angular parameter of the radial Dirac system, defined in Section [2](#sec.facts).

- At fixed moment of order $2k$, and hence at fixed moment of any order $p\ge2k$, the shell is the unique maximiser, at every size (Theorem \ref{thm:shell}).
- For $k\ge3/2$ the root mean square radius does not suffice: at small size the shell is not the maximiser (Theorem \ref{thm:failure}). For every fixed $p$ the moment of order $p$ fails when $k$ is large.
- The critical coupling exceeds $k$ for every charge law, and tends to $k$ when the size tends to zero (Corollary \ref{cor:threshold}). In dimension $d$ this is the constant $(d-1)/2$; in graphene it is $1/2$.
- The critical coupling of the shell is the smallest root of an explicit equation (Proposition \ref{prop:closed}), and Section [7](#sec.table) gives certified enclosures.

For the lowest channel in dimension $d$ one has $2k=d-1$, so the natural measure of size is the moment of order $d-1$. In dimensions two and three it is controlled by the root mean square radius; from dimension four on it is not, and the root mean square radius fails.

Dicus, Repko and Teplitz [DRT08] compare the shell with the ball of the same outer radius, and [KMNFLP15] treats a constant inner potential; both are three-dimensional comparisons of particular shapes. Searches made on 2026-12-25 with a general search engine found no earlier statement of an optimal shape in the higher channels, in graphene or in dimension $d\ge4$. Google Scholar, MathSciNet and zbMATH were not searched, so this is not a claim of priority.

# The threshold problem {#sec.facts}

Units are $\hbar=m=c=1$. Let $\mu$ be a probability measure on $(0,\infty)$ with compact support and $m_\mu=\int s^{-1}d\mu<\infty$. We call it a *charge law*: a fraction $\mu(ds)$ of the charge is spread uniformly over the sphere of radius $s$. The potential energy is $-a\varphi_\mu(r)$ with
$$\varphi_\mu(r)=\int\frac{\mu(ds)}{\max(r,s)},\qquad \varphi_\mu\le m_\mu,\qquad \varphi_\mu(r)=\frac1r\ \text{ for }r\ge X, \tag{1}$$
where $X$ is any bound for the support. The shell of radius $R$ is $\delta_R$ and has $\varphi_{\delta_R}(r)=1/\max(r,R)$.

At energy $-1$ the radial Dirac system in the channel $k$ is
$$u'=\frac kr\,u+a\varphi_\mu v,\qquad v'=-\frac kr\,v+(2-a\varphi_\mu)u. \tag{2}$$
We let $k$ be any real number with $k\ge1/2$. The cases of interest are these.

- *Three dimensions.* The Dirac channel $\kappa=-k$ with $k=1,2,3,\dots$. The case $k=1$ contains the lowest level and is treated in [Per26b].
- *Graphene with a gap.* The massive two-dimensional Dirac operator in the channel $|j|=k=1/2,3/2,\dots$. The impurity is a spherical charge in space whose centre lies on the sheet, and by Newton's theorem its potential on the sheet is (1). A charge confined to the sheet has a different kernel and is not covered. Screening is not included.
- *Dimension $d$.* The radial reduction of the Dirac operator [GMD02] gives the lowest channel $k=(d-1)/2$. For $d\ge4$ the potential (1), which behaves like $1/r$, is a modelling choice: it keeps the scaling of the Dirac-Coulomb problem, and it is not the electrostatic potential in dimension $d$.

The channels with the opposite sign of the angular parameter are not covered.

The solution of (2) which is bounded near $0$ is called *regular*. Put $u=r^kg$. Then (2) is equivalent to
$$g(r)=1+\int_0^r a\varphi_\mu(t)\,t^{-2k}\int_0^t(2-a\varphi_\mu(y))\,y^{2k}g(y)\,dy\,dt, \tag{3}$$
and the inner integral is at most $(2+am_\mu)t^{2k+1}\sup|g|/(2k+1)$, so (3) is a contraction on a short interval. The regular solution is unique up to a factor, with $u=r^k(1+O(r^2))$ and $v=O(r^{k+1})$; a second solution behaves like $r^{-k}$ in $v$, since the Wronskian is constant. For $r\ge X$ put $t=\ln r$. The first equation of (2) reads $u_t=ku+av$, and
$$u_{tt}=(k^2-a^2+2ar)\,u . \tag{4}$$
Up to a factor there is one solution which decays at infinity. It is $K_{2i\nu}(\sqrt{8ar})$ with $\nu^2=a^2-k^2$; it decays like $e^{-\sqrt{8ar}}$ up to powers of $r$, and $v=(u_t-ku)/a$ gives $v/u\sim-\sqrt{2r/a}$.

The *critical coupling* $a_c(\mu)$ is the smallest $a>0$ for which the regular solution decays at infinity. The next lemma is the comparison principle, with proof as in [Per26] and [Per26b]; we include it because $k$ is now arbitrary.

```{=latex}
\begin{lemma}\label{lem:facts}
```

(a) The number $a_c(\mu)$ exists. For $0<a\le a_c(\mu)$ the regular solution, taken positive near $0$, satisfies $u>0$ on $(0,\infty)$, and $v/u$ is $O(r)$ at $0$ and $O(\sqrt r)$ at infinity.

(b) If $\varphi_{\mu_1}\ge\varphi_{\mu_2}$ everywhere, then $a_c(\mu_1)\le a_c(\mu_2)$.

```{=latex}
\end{lemma}
```

<!-- statement
id: lem-facts
label: PROVED
-->

```{=latex}
\begin{proof}
```

Let $\theta$ be a continuous angle with $\tan\theta=v/u$. From (2),
$$\theta'=-\frac kr\sin2\theta+2\cos^2\theta-a\varphi_\mu . \tag{5}$$
Where $\theta\equiv\pi/2$ modulo $\pi$ the right side is $-a\varphi_\mu<0$, so these values are crossed only downwards. Let $\theta_0$ be the angle of the regular solution with $\theta_0(0+)=0$ and $\theta_1$ that of the decaying solution with $\theta_1\to-\pi/2$ at infinity. The last limit is taken from above, because $v/u\to-\infty$. Hence $\theta_0<\pi/2$ and $\theta_1>-\pi/2$ everywhere.

*Monotonicity.* Let $a_1\varphi_1\ge a_2\varphi_2$, where $\varphi_1$ and $\varphi_2$ are the potentials of two charge laws. The difference $\delta$ of two solutions of (5), the first minus the second, satisfies $\delta'=L\delta-(a_1\varphi_1-a_2\varphi_2)$ with a function $L$ which is $-2k/r+O(1)$ at $0$ when both angles are regular. In that case $\delta=O(r)$, the integrating factor behaves like $r^{2k}$, and integration from $0$ gives $\delta\le0$. For the decaying solutions we integrate from a large radius down to $0$ and need $\delta\ge0$ at large radius. If $a_1=a_2$, both potentials are $1/r$ there and $\delta=0$. If $a_1>a_2$, the Wronskian satisfies $(u_1v_2-v_1u_2)'=(a_1-a_2)(u_1u_2+v_1v_2)/r>0$ for large $r$ and tends to $0$, so it is negative, $v_2/u_2<v_1/u_1$ and $\delta>0$. Thus $\theta_0$ is nonincreasing and $\theta_1$ nondecreasing in $a\varphi$, both strictly in $a$.

*Existence.* Put $D(a)=\theta_0(X)-\theta_1(X)$. It is continuous and strictly decreasing, and since two solutions of (5) which differ at one point differ at all points, the sign of $\theta_0-\theta_1$ does not depend on $r$. If $a\le2/m_\mu$, then $(r^kv)'=(2-a\varphi_\mu)r^ku\ge0$ as long as $u>0$, so $v\ge0$, $u$ increases, $\theta_0\in[0,\pi/2)$, and the regular solution does not decay. The decaying solution has $v<0<u$ at large radius, so $\theta_1<0$ there and $D>0$. If $a$ is so large that $k^2-a^2+2aeX\le-4\pi^2$, the comparison of (4) with $u_{tt}=-4\pi^2u$ on $X\le r\le eX$, where $t$ runs over an interval of length $1$, shows that the regular $u$ has a zero there. Then $\theta_0$ crosses $-\pi/2$ or a lower value downwards, and it stays below $-\pi/2<\theta_1$, so $D<0$. Hence $D$ has exactly one zero $a_*$. The regular solution decays exactly when $D\in\pi\mathbb Z$. Since $\theta_0<\pi/2$ and $\theta_1>-\pi/2$ we have $D<\pi$ always, and $D>0$ for $a<a_*$, so $a_*=a_c(\mu)$. For $a\le a_c(\mu)$ we obtain $-\pi/2<\theta_1\le\theta_0<\pi/2$, hence $u>0$. The growth of $v/u$ at $0$ is that of the regular solution. At infinity $v/u$ is either that of the decaying solution or, by (4), that of a growing solution, which is $\sqrt{2r/a}$ to leading order.

*Comparison.* For (b) take a common $X$. By the monotonicity $D_{\mu_1}(a)\le D_{\mu_2}(a)$, and the zeros are ordered as stated.

```{=latex}
\end{proof}
```

**Scaling.** Lengths are now divided by $R$, so that the shell has radius $1$. With $\rho=2R$ the system becomes
$$u'=\frac kr\,u+a\varphi_\mu v,\qquad v'=-\frac kr\,v+(\rho-a\varphi_\mu)u, \tag{6}$$
and $R$ enters only through $\rho$. For $\rho=2R$ this is (2) after the change of variable $r\to r/R$, with the same $a$ and the scaled law, so Lemma \ref{lem:facts} holds for (6) with every $\rho>0$ and the critical coupling is unchanged. One can also repeat the proof directly: the constant $2$ in (2) to (5) is used only through its sign, and the Wronskian identities do not contain it. We write $\varphi_0=\varphi_{\delta_1}$, so $\varphi_0(r)=1/\max(r,1)$, and $a=a_c(\delta_1)$. From here on $u,v$ is the regular solution of (6) for $\mu=\delta_1$ at this $a$, taken positive near $0$. It decays at infinity.

```{=latex}
\begin{lemma}\label{lem:sign}
```

One has $a>\rho$, $u>0$ and $v<0$ on $(0,\infty)$. With $b=a-\rho$, $w=\sqrt{ab}$ and $j=\sqrt{b/a}\in(0,1)$, on $(0,1]$ and up to a common factor
$$u=\sqrt r\,J_{k-1/2}(wr),\qquad v=-j\hat v,\qquad \hat v=\sqrt r\,J_{k+1/2}(wr), \tag{7}$$
where $\hat v>0$ on $(0,1]$, and
$$u'=\frac kr u-w\hat v,\qquad \hat v'=-\frac kr\hat v+wu . \tag{8}$$
Moreover $w>k$, and therefore $a>k$.

```{=latex}
\end{lemma}
```

<!-- statement
id: lem-sign
label: PROVED
-->

```{=latex}
\begin{proof}
```

We have $u>0$ by Lemma \ref{lem:facts} and $(r^kv)'=r^k(\rho-a\varphi_0)u$. If $a\le\rho$, the right side is nonnegative because $\varphi_0\le1$. Then $v\ge0$, $u$ is increasing and does not decay, a contradiction. So $a>\rho$. Then $(r^kv)'$ is negative on $(0,a/\rho)$ and positive afterwards, while $r^kv$ vanishes at $0$ and at infinity. Hence $v<0$ everywhere. On $(0,1)$ the system (6) has constant $\varphi_0=1$, which gives (7) and (8) by the recurrence relations of the Bessel functions; $\hat v=-v/j>0$.

Suppose $w\le k$. For $r\ge1$ the scaled form of (4) is
$$u_{tt}=(k^2-a^2+a\rho r)u=(k^2-w^2+a\rho(r-1))u\ge0,\qquad t=\ln r, \tag{9}$$
because $a^2-a\rho=w^2$. So $u$ is a convex positive function of $t$ which tends to $0$, and $u_t\le0$ at $r=1$. But (8) gives $u_t/u=k-y(w)$ at $r=1$ with
$$y(x)=\frac{x\,J_{k+1/2}(x)}{J_{k-1/2}(x)} , \tag{10}$$
and Lemma \ref{lem:barrier} below, which does not use the present lemma, gives $y(w)<w^2/k\le k$. Hence $u_t>0$ at $r=1$, a contradiction. So $w>k$, and $a>w$ since $j<1$.

```{=latex}
\end{proof}
```

```{=latex}
\begin{lemma}\label{lem:barrier}
```

For $0<x\le k$ one has $J_{k-1/2}(x)>0$ and
$$\frac{x^2}{2k+1}+\frac{x^4}{(2k+1)^2(2k+3)}<y(x)<\frac{x^2}{k}. \tag{11}$$

```{=latex}
\end{lemma}
```

<!-- statement
id: lem-barrier
label: PROVED
-->

```{=latex}
\begin{proof}
```

As long as $J_{k-1/2}>0$, the recurrence relations give
$$x\,y'=x^2-(2k-1)y+y^2,\qquad y\sim\frac{x^2}{2k+1}\quad(x\to0). \tag{12}$$

*Upper bound.* Put $z=x^2/k$. Near $0$ we have $y<z$. Suppose $x\le k$ is the first point with $y=z$, so that $xy'\ge xz'=2x^2/k$ there. Since $z\le k$ we have $z^2\le kz=x^2$, and (12) gives $xy'=x^2-(2k-1)x^2/k+z^2\le x^2/k$, a contradiction. So $y<z\le k$ as long as $J_{k-1/2}>0$, and $J_{k-1/2}$ has no zero in $(0,k]$, since $y\to+\infty$ at its first zero.

*Lower bound.* Put $\alpha=1/(2k+1)$, $\beta=\alpha^2/(2k+3)$ and $z=\alpha x^2+\beta x^4$. Then
$$x^2-(2k-1)z+z^2-xz'=2\alpha\beta x^6+\beta^2x^8>0 .$$
The difference $\delta=y-z$ satisfies $x\delta'=(-(2k-1)+y+z)\delta+(\text{positive})$, and $x^{2k-1}\delta\to0$ at $0$. Multiplying by the integrating factor, which behaves like $x^{2k-1}$ at $0$, and integrating from $0$ gives $\delta>0$.

```{=latex}
\end{proof}
```

# A test inequality {#sec.test}

```{=latex}
\begin{proposition}\label{prop:test}
```

Let $\mu$ be a charge law and
$$Q_\mu=\int_0^\infty\Big[\frac{a\varphi_0^2v^2}{\varphi_\mu}+(\rho-a\varphi_\mu)u^2\Big]dr .$$
If $Q_\mu<0$, then $a_c(\mu)<a_c(\delta_1)$.

```{=latex}
\end{proposition}
```

<!-- statement
id: prop-test
label: PROVED
-->

```{=latex}
\begin{proof}
```

Suppose $a=a_c(\delta_1)\le a_c(\mu)$. By Lemma \ref{lem:facts} the regular solution of (6) for $\mu$ at this $a$ has a finite quotient $\tau=v_\mu/u_\mu$, and
$$\tau'=-\frac{2k}r\tau+(\rho-a\varphi_\mu)-a\varphi_\mu\tau^2 .$$
Since $u'-ku/r=a\varphi_0v$, a direct computation gives
$$\frac{(a\varphi_0v)^2}{a\varphi_\mu}+(\rho-a\varphi_\mu)u^2=(\tau u^2)'+a\varphi_\mu\Big(\frac{\varphi_0v}{\varphi_\mu}-\tau u\Big)^2 . \tag{13}$$
Integrate from $\varepsilon$ to $Y$. At $\varepsilon$ we have $\tau u^2=O(\varepsilon^{2k+1})$. At $Y$ we have $\tau=O(\sqrt Y)$, while $u$ decays like $e^{-2\sqrt{a\rho Y}}$ up to powers. The left side is absolutely integrable, because $\varphi_\mu$ is bounded and is at least $1/\max(r,X)$. Hence $Q_\mu\ge0$.

```{=latex}
\end{proof}
```

For $\mu=\delta_1$ the integrand is $a\varphi_0v^2+(\rho-a\varphi_0)u^2=(uv)'$, so $Q_{\delta_1}=0$. Subtracting this from $Q_\mu$ we get
$$Q_\mu=-a\,\big(G(\mu)-G(\delta_1)\big),\qquad G(\mu)=\int_0^\infty\Big(\varphi_\mu u^2-\frac{\varphi_0^2v^2}{\varphi_\mu}\Big)dr. \tag{14}$$
It is therefore enough to show that $G(\mu)>G(\delta_1)$.

# Reduction to one sphere {#sec.jensen}

By Jensen's inequality for the convex function $x\mapsto1/x$,
$$\frac1{\varphi_\mu(r)}\le\int\max(r,s)\,\mu(ds),$$
so $G(\mu)\ge\int g_0(s)\,\mu(ds)$ with
$$g_0(s)=\int_0^\infty\Big(\frac{u^2}{\max(r,s)}-\varphi_0^2v^2\max(r,s)\Big)dr,\qquad g_0(1)=G(\delta_1).$$
Put
$$U(s)=\int_0^su^2dr,\qquad W(s)=\int_0^s\varphi_0^2v^2dr,\qquad M=U(1)+W(1)=\int_0^1(u^2+v^2)\,dr .$$
Then $g_0'(s)=-U(s)/s^2-W(s)$ and $g_0'(1)=-M$. For $p>0$ let
$$h_p(s)=g_0(s)-g_0(1)+\frac Mp(s^p-1),\qquad h_p(1)=h_p'(1)=0. \tag{15}$$

```{=latex}
\begin{proposition}\label{prop:onesphere}
```

Let $p>0$ and suppose that $h_p(s)>0$ for all $s>0$ with $s\ne1$. Then every charge law with $\int s^pd\mu\le1$ satisfies $a_c(\mu)\le a_c(\delta_1)$, with equality only for $\mu=\delta_1$.

```{=latex}
\end{proposition}
```

<!-- statement
id: prop-onesphere
label: PROVED
-->

```{=latex}
\begin{proof}
```

If $\mu\ne\delta_1$, then
$$G(\mu)-G(\delta_1)\ge\int h_p\,d\mu+\frac Mp\Big(1-\int s^pd\mu\Big)>0,$$
and Proposition \ref{prop:test} with (14) gives $a_c(\mu)<a_c(\delta_1)$.

```{=latex}
\end{proof}
```

The last term in (15) is a Lagrange multiplier for the moment constraint, and $M/p$ is the only value for which $h_p$ can have a minimum at $s=1$. Differentiating, we get $h_p'(s)=-s^{p-1}B(s)$ with
$$B(s)=\frac{U}{s^{p+1}}+\frac{W}{s^{p-1}}-M,\qquad B(1)=0,\qquad B'(s)=-\frac{\Psi(s)}{s^{p+2}}, \tag{16}$$
$$\Psi(s)=(p+1)U+(p-1)s^2W-su^2-\frac{s^3v^2}{\max(s,1)^2}. \tag{17}$$
If $\Psi>0$ on $(0,\infty)$, then $B$ is strictly decreasing, $h_p$ is strictly decreasing on $(0,1)$ and strictly increasing on $(1,\infty)$, and the hypothesis of Proposition \ref{prop:onesphere} holds.

# Proof of shell maximality {#sec.proof}

```{=latex}
\begin{theorem}[shell maximality]\label{thm:shell}
```

Let $k\ge1/2$ be real, $p\ge2k$ and $R>0$. Every charge law $\mu$ with
$$\int s^p\,\mu(ds)\le R^p$$
satisfies $a_c(\mu)\le a_c(\delta_R)$ in the channel $k$, with equality only for the uniform shell $\mu=\delta_R$.

```{=latex}
\end{theorem}
```

<!-- statement
id: thm-shell
label: PROVED
-->

```{=latex}
\begin{proof}
```

By Lyapunov's inequality $\int s^pd\mu\le R^p$ implies $\int s^{2k}d\mu\le R^{2k}$, so it is enough to take $p=2k$. After scaling, $R=1$. We show that $\Psi>0$.

*Inside, $0<s\le1$.* Use (7) and put $\hat W(s)=\int_0^s\hat v^2dr$ and $\vartheta=j^2s^2\in(0,1)$. Then
$$\Psi=(2k+1)U-su^2+\vartheta\big[(2k-1)\hat W-s\hat v^2\big].$$
By (8) the derivative of $s(u^2+\hat v^2)$ is $(2k+1)u^2-(2k-1)\hat v^2$, so
$$s(u^2+\hat v^2)=(2k+1)U-(2k-1)\hat W . \tag{18}$$
We eliminate $s\hat v^2$ and get
$$\Psi=(1-\vartheta)\big[(2k+1)U-su^2\big]+2\vartheta(2k-1)\hat W . \tag{19}$$
By (8) again, $\big((2k+1)U-su^2\big)'=2wsu\hat v>0$, so the bracket is positive. The last term is nonnegative because $k\ge1/2$. Hence $\Psi>0$ on $(0,1]$.

*Outside, $s>1$.* The function $\Psi$ is continuous at $1$. From (6), $uu'+vv'=k(u^2-v^2)/s+\rho uv$, and differentiating (17) we find for every $p$
$$\Psi'=(p-2k)u^2+(p-2+2k)v^2+2(p-1)sW-2\rho s\,uv . \tag{20}$$
For $p=2k$ the first term vanishes, the second and third are nonnegative, and the last is positive because $uv<0$ by Lemma \ref{lem:sign}. So $\Psi$ increases from $\Psi(1)>0$.

```{=latex}
\end{proof}
```

The number $2k$ appears twice, for different reasons. Outside the shell it removes the term $u^2$ from (20). Inside, it is the exponent for which the virial identity (18) turns $\Psi$ into a sum of positive terms.

```{=latex}
\begin{corollary}\label{cor:threshold}
```

For every charge law $a_c(\mu)>k$. If $\mu_R$ denotes $\mu$ with all lengths multiplied by $R$, then $a_c(\mu_R)\to k$ as $R\to0$.

```{=latex}
\end{corollary}
```

<!-- statement
id: cor-threshold
label: PROVED
-->

```{=latex}
\begin{proof}
```

For $\varepsilon\le1/m_\mu$ we have $\varphi_\mu(r)\le\min(m_\mu,1/r)\le\varphi_{\delta_\varepsilon}(r)$. Lemma \ref{lem:facts}(b) and Lemma \ref{lem:sign} give $a_c(\mu)\ge a_c(\delta_\varepsilon)>k$. For the limit, Theorem \ref{thm:shell} gives $a_c(\mu_R)\le a_c(\delta_{cR})$ with $c^{2k}=\int s^{2k}d\mu$, so we may take shells. Fix $b>k$ and put $\nu^2=b^2-k^2$. For $R\le r\le\nu^2/(4b)$ the coefficient in (4) at coupling $b$ is at most $-\nu^2/2$, so by Sturm's theorem the regular solution has a zero in every interval of $t=\ln r$ of length $\sqrt2\pi/\nu$ in this range. When $R$ is small the range is longer than that, and Lemma \ref{lem:facts}(a) gives $a_c(\delta_R)<b$.

```{=latex}
\end{proof}
```

In dimension $d$ the constant is $(d-1)/2$, and in graphene it is $1/2$, the known critical coupling of a point impurity. In the three-dimensional channel $\kappa=-k$ the theorem controls the charge at which the first level of that channel reaches the lower continuum. For $k=1$ it is the theorem of [Per26b] with the exponent $2$; that paper proves more in this case, namely that every exponent $p\ge1.892$ suffices at every radius. For $1/2\le k\le1$, that is for $d=2$ and $d=3$, it includes the root mean square radius. In graphene the lowest channel already has the exponent $1$, so the mean radius $\int s\,d\mu$ is enough.

# Failure of the root mean square radius {#sec.failure}

Put
$$q_k=\frac{J_{k+1/2}(k)}{J_{k-1/2}(k)},\qquad p_k=\frac{2q_k}{(1-q_k)^2}. \tag{21}$$
By Lemma \ref{lem:barrier} with $x=k$, $0<q_k<1$ and
$$q_k>\frac k{2k+1}+\frac{k^3}{(2k+1)^2(2k+3)} . \tag{22}$$

```{=latex}
\begin{lemma}\label{lem:variation}
```

Fix $\rho>0$, $p>0$ and $s>0$ with $s\ne1$. For small $\varepsilon>0$ let
$$\mu_\varepsilon=(1-\varepsilon)\delta_{r_\varepsilon}+\varepsilon\delta_s,\qquad r_\varepsilon^p=\frac{1-\varepsilon s^p}{1-\varepsilon},$$
so that $\int s^pd\mu_\varepsilon=1$, and let $a_\varepsilon=a_c(\mu_\varepsilon)$. Put $M=\int_0^1(u^2+v^2)dr$, $N=u(1)^2+v(1)^2$ and $E(s)=\int_0^\infty(u^2+v^2)/\max(r,s)\,dr$. Then
$$\lim_{\varepsilon\to0}\frac{a_\varepsilon-a}\varepsilon=-\frac{a\,\ell_p(s)}{\int_0^\infty\varphi_0(u^2+v^2)dr},\qquad \ell_p(s)=E(s)-E(1)+\frac Mp(s^p-1). \tag{23}$$
The function $\ell_p$ is twice continuously differentiable on $(0,\infty)$, with $\ell_p(1)=\ell_p'(1)=0$ and $\ell_p''(1)=(p+1)M-N$.

```{=latex}
\end{lemma}
```

<!-- statement
id: lem-variation
label: PROVED
-->

```{=latex}
\begin{proof}
```

*The potentials.* Put $c=(s^p-1)/p$ and $\varphi_\varepsilon=\varphi_{\mu_\varepsilon}$. Then $r_\varepsilon=1-c\,\varepsilon+O(\varepsilon^2)$. Fix $X>\max(1,s)$ with $X>r_\varepsilon$ for all small $\varepsilon$. On $[X,\infty)$ we have $\varphi_\varepsilon=\varphi_0=1/r$. On $[0,X]$
$$\frac{\varphi_\varepsilon-\varphi_0}\varepsilon=\frac1{\max(r,s)}-\frac1{\max(r,r_\varepsilon)}+\frac1\varepsilon\Big(\frac1{\max(r,r_\varepsilon)}-\frac1{\max(r,1)}\Big).$$
The last bracket is at most $|1/r_\varepsilon-1|=O(\varepsilon)$ in absolute value, for every $r$. So the quotient is bounded uniformly in $r\in[0,X]$ and small $\varepsilon$. The kink of $\varphi_\varepsilon$ moves with $\varepsilon$, but for each fixed $r\ne1$ it is eventually on one side of $r$, and the quotient converges to
$$\frac1{\max(r,s)}-\frac1{\max(r,1)}+c\,\mathbf 1_{r<1}. $$

*The solutions.* Since $\varphi_\varepsilon\to\varphi_0$ uniformly, the function $D$ of Lemma \ref{lem:facts} for $\mu_\varepsilon$ converges to that for $\delta_1$ at every coupling. The latter is positive before its zero $a$ and negative after it, so $a_\varepsilon\to a$. Let $u_\varepsilon,v_\varepsilon$ be the regular solution for $\mu_\varepsilon$ at $a_\varepsilon$ with the same normalisation at $0$ as $u,v$. By the integral equation (3) for (6) and continuous dependence, $u_\varepsilon\to u$ and $v_\varepsilon\to v$ uniformly on $[0,X]$. On $[X,\infty)$ both pairs are multiples of the decaying solution $K_{2i\nu}(2\sqrt{a\rho r})$, with parameters that converge as $\varepsilon\to0$. The factors are fixed by the values at $X$ and converge too. Hence $|u_\varepsilon|+|v_\varepsilon|$ has a common bound on $[X,\infty)$ of the form $Ce^{-c'\sqrt r}$ with $c'>0$.

*The limit.* From (6),
$$(uv_\varepsilon-vu_\varepsilon)'=(a\varphi_0-a_\varepsilon\varphi_\varepsilon)(uu_\varepsilon+vv_\varepsilon).$$
The integral of the left side over $(0,\infty)$ is zero. Hence
$$\frac{a_\varepsilon-a}\varepsilon\int_0^\infty\varphi_\varepsilon(uu_\varepsilon+vv_\varepsilon)dr=-a\int_0^X\frac{\varphi_\varepsilon-\varphi_0}\varepsilon(uu_\varepsilon+vv_\varepsilon)dr .$$
By dominated convergence the integral on the left tends to $\int_0^\infty\varphi_0(u^2+v^2)dr>0$, and the integral on the right tends to $E(s)-E(1)+cM=\ell_p(s)$. This is (23).

*Derivatives.* We have $E'(s)=-s^{-2}\int_0^s(u^2+v^2)dr$. Since $u$ and $v$ are continuous, $E'$ is continuously differentiable, with $E'(1)=-M$ and $E''(1)=2M-N$. The other term of $\ell_p$ has first derivative $M$ and second derivative $(p-1)M$ at $s=1$.

```{=latex}
\end{proof}
```

```{=latex}
\begin{lemma}\label{lem:fraction}
```

$q_k\to1$ as $k\to\infty$.

```{=latex}
\end{lemma}
```

<!-- statement
id: lem-fraction
label: PROVED
-->

```{=latex}
\begin{proof}
```

For $i=0,1,2,\dots$ let $c_i=J_{k+1/2+i}(k)/J_{k-1/2+i}(k)$, so that $c_0=q_k$. All $c_i$ are positive by Lemma \ref{lem:barrier} applied with $k+i$ in place of $k$ at $x=k$. The recurrence relation of the Bessel functions gives
$$c_i=\frac1{\alpha_i-c_{i+1}},\qquad \alpha_i=2+\frac{2i+1}k .$$
Since $c_i>0$, we have $0<c_{i+1}<\alpha_i$. Fix $n\ge1$, put $L_n=0$ and $L_i=1/(\alpha_i-L_{i+1})$ for $i=n-1,\dots,0$. The map $t\mapsto1/(\alpha_i-t)$ is increasing for $t<\alpha_i$. So $L_{i+1}\le c_{i+1}$ implies $L_{i+1}<\alpha_i$ and $0<L_i\le c_i$, and downward induction from $L_n=0<c_n$ gives $L_0\le c_0=q_k$. Now let $k\to\infty$ with $n$ fixed. Every $\alpha_i$ with $i<n$ tends to $2$, and $L_0$ tends to the $n$-th iterate of $t\mapsto1/(2-t)$ at $0$. This map takes $m/(m+1)$ to $(m+1)/(m+2)$, so the iterate is $n/(n+1)$. Thus $\liminf_{k\to\infty}q_k\ge n/(n+1)$ for every $n$, while $q_k<1$.

```{=latex}
\end{proof}
```

```{=latex}
\begin{theorem}[failure of low moments]\label{thm:failure}
```

(a) Let $k\ge1/2$ and $0<p<p_k$. For all sufficiently small $R$ there is a charge law $\mu$, carried by two spheres, with $\int s^pd\mu=R^p$ and $a_c(\mu)>a_c(\delta_R)$.

(b) One has $p_k>2.35$ for every real $k\ge3/2$. In particular the shell is not the maximiser at fixed root mean square radius when $R$ is small.

(c) $p_k\to\infty$ as $k\to\infty$. So no fixed moment makes the shell the maximiser at every size in all channels.

```{=latex}
\end{theorem}
```

<!-- statement
id: thm-failure
label: PROVED
-->

```{=latex}
\begin{proof}
```

*Part (a).* Work in the scaled problem and use the notation of Lemma \ref{lem:variation}. We first find the limit of $N/M-1$ for small radius. As $R\to0$, $\rho\to0$ and $a\to k$ by Corollary \ref{cor:threshold}, so $w\to k$ and $j\to1$. The functions $u$ and $v$ on $(0,1]$ converge to those of (7) with $w=k$, $j=1$. For these, (8) gives $(u\hat v)'=w(u^2-\hat v^2)$, so $U(1)-\hat W(1)=u(1)\hat v(1)/k$. With (18) at $s=1$,
$$N=U(1)+\hat W(1)+2k\big(U(1)-\hat W(1)\big)=M+2u(1)\hat v(1),\qquad M=(u(1)-\hat v(1))^2 .$$
Since $\hat v(1)/u(1)=q_k$, the limit of $N/M-1$ is $p_k$. Now make the choices in this order. Given $p<p_k$, there is $R_0>0$ such that $p<N/M-1$ for every $R<R_0$. Fix such an $R$. Then $\ell_p''(1)<0$, and since $\ell_p(1)=\ell_p'(1)=0$ there is $s\ne1$ close to $1$ with $\ell_p(s)<0$. Fix this $s$. By (23), $a_c(\mu_\varepsilon)>a$ for all small $\varepsilon>0$. The law $\mu_\varepsilon$, scaled back by the factor $R$, has the properties stated in (a).

*Part (b).* The right side of (22) has the derivative $(18k^3+37k^2+30k+9)/((2k+1)^3(2k+3)^2)>0$, so it is increasing in $k$, and it equals $105/256$ at $k=3/2$. The function $2q/(1-q)^2$ is increasing on $(0,1)$ and its value at $105/256$ is $53760/22801>2.35$.

*Part (c).* By Lemma \ref{lem:fraction}, $q_k\to1$, so $p_k=2q_k/(1-q_k)^2\to\infty$.

```{=latex}
\end{proof}
```

For $k=1$ the value is $p_1=1.7362\dots$, below $2$, and for $k=1/2$ it is $p_{1/2}=0.9381\dots$, below $1$. Figure 1 shows $p_k$ with the exponent $2k$ of Theorem \ref{thm:shell}. The number $p_k$ tests only charge placed close to the shell, so it is a lower bound for the least sufficient exponent and need not be equal to it.

For $k=1$ much more is known. It is proved in [Per26b] that every exponent $p\ge1.892$ suffices at every radius, and that every positive $p<1.8705$ fails for small $R$. The second statement is stronger than Theorem \ref{thm:failure}(a) at $k=1$: there the shell is beaten by a small charge placed far from it, near the centre, with the threshold $1.8705\dots$ in the limit $R\to0$, while charge close to the shell gives only $p_1$, which is about $1.7362$. So for $k=1$ the open window is $[1.8705,1.892)$, and not the interval from $p_1$ to $2$.

For the other values of $k$ this paper leaves the interval from $p_k$ to $2k$ open. For $k>1$ the exponent $2k$ does not appear to be optimal in the limit $R\to0$: numerical minimisation of $h_p$ (`code/zero_radius_exponent.py`), which is not part of the proof, gives sufficient exponents of about $2.719$, $3.480$ and $4.856$ for $k=3/2,2,3$. For $k=1/2$ it gives nothing below $2k=1$, and here the method itself stops: by (16), $h_p'(s)=Ms^{p-1}-W-U/s^2$ tends to a negative limit when $s\to\infty$ and $p<1$, so $h_p$ is not bounded below, at any $R$. This does not show that the shell fails for such $p$.

![The exponent $p_k$ of Theorem \ref{thm:failure} (certified values, points) and the exponent $2k$ of Theorem \ref{thm:shell} (line). Below the points the shell fails at small radius; on and above the line it is the maximiser at every radius. The dashed line is the root mean square radius, $p=2$.](figures/exponents.png){width=78%}

<!-- audio-description
The horizontal axis is the angular parameter k from one half to ten. The points p k rise from 0.94 at k one half to 10.3 at k ten and cross the level two between k equal to one and three halves. The line two k lies above all points.
-->

Figure 1 shows the gap between the two exponents. For each $k$ on the grid the least sufficient exponent lies between the point and the line. For $k=1$ it lies in $[1.8705,1.892]$ by [Per26b], above the point and below the line.

# Closed equation and certified values {#sec.table}

```{=latex}
\begin{proposition}\label{prop:closed}
```

Let $w=\sqrt{a(a-2R)}$, $\nu=\sqrt{a^2-k^2}$ and $x=\sqrt{8aR}$. Then $a_c(\delta_R)$ is the smallest root $a>2R$ of
$$k-\frac{w\,J_{k+1/2}(w)}{J_{k-1/2}(w)}=\frac{x\,K_{2i\nu}'(x)}{2K_{2i\nu}(x)} . \tag{24}$$

```{=latex}
\end{proposition}
```

<!-- statement
id: prop-closed
label: PROVED
-->

```{=latex}
\begin{proof}
```

In the scaled problem the left side is $u_t/u$ at $r=1$ for the regular solution, by (8), and the right side is the same quantity for the decaying solution $K_{2i\nu}(2\sqrt{a\rho r})$. The roots are therefore couplings at which the regular solution decays, so none is below $a_c(\delta_R)$. At $a_c(\delta_R)$ itself $u>0$ by Lemma \ref{lem:facts}, both sides are finite and the equation holds, and $a_c(\delta_R)>2R$ by Lemma \ref{lem:sign}.

```{=latex}
\end{proof}
```

For $k=1$ the Bessel quotient is elementary. For graphene, $k=1/2$, the left side is $\frac12-wJ_1(w)/J_0(w)$.

The values below come from an interval computation in integer arithmetic. For each law the program encloses the angle of the regular solution and that of the decaying one at the two ends of a bracket, with signs that force the zero of the function $D$ of Lemma \ref{lem:facts} into it. It covers the shell, the uniform ball $3s^2ds/X^3$ on $(0,X)$ with the same root mean square radius, $X=\sqrt{5/3}\,R$, and the uniform ball with the same moment of order $2k$, $X=((2k+3)/3)^{1/(2k)}R$. The unit of length is $\hbar/mc=386.15926796$ fm and the couplings are multiplied by $\alpha^{-1}=137.035999084$, so for integer $k$ they are nuclear charges. The rows with half-integer $k$ solve the same equation (2) in the same units, the Compton length of the electron and the factor $\alpha^{-1}$. They allow a comparison between channels and are not charges of a nucleus in three dimensions; for graphene the natural units are those of the last table of this section.

|  $k$  | $R$ (fm) |  shell  | ball, same rms | ball, same moment $2k$ |
|:---:|---:|---:|---:|---:|
| $1/2$ | 1 | 90.3198 | 90.1270 | 90.3007 |
|  | 20 | 124.0153 | 123.1692 | 123.8718 |
| $1$ | 1 | 154.3898 | 154.3462 | 154.3462 |
|  | 20 | 187.2268 | 186.9544 | 186.9544 |
| $3/2$ | 1 | 220.3402 | **220.3889** | 220.2761 |
|  | 20 | 252.0445 | **252.1887** | 251.6621 |
|  | 100 | 315.5856 | 315.5597 | 313.9384 |
| $2$ | 1 | 287.1490 | **287.2585** | 287.0693 |
|  | 20 | 317.7819 | **318.2395** | 317.3106 |
|  | 100 | 380.6089 | **381.5803** | 378.6974 |
| $5/2$ | 1 | 354.4296 | **354.5813** | 354.3383 |
|  | 20 | 384.1058 | **384.8072** | 383.5635 |
| $3$ | 1 | 422.0008 | **422.1832** | 421.9009 |
|  | 20 | 450.8317 | **451.7283** | 450.2327 |

: Critical couplings times $\alpha^{-1}$, truncated to four decimals. Bold: the ball exceeds the shell of the same root mean square radius. The file `results/cert_all_channels.txt` has narrower enclosures and the rows for 7 fm; the rows for 100 fm were computed for $k\le2$.

In the last column the ball is always below the shell, as Theorem \ref{thm:shell} requires. In the fourth column the failure of Theorem \ref{thm:failure} is visible for the most ordinary comparison shape, the uniform ball, and at the size of real nuclei. In the channel $k=2$, which is $\kappa=-2$ in three dimensions, the ball exceeds the shell at 1, 7, 20 and 100 fm. In the channel $k=3/2$ it does so at 1, 7 and 20 fm but not at 100 fm (Figure 2).

![Critical coupling of the uniform ball minus that of the shell with the same root mean square radius, relative to the shell, from the certified values. Above zero the shell is not the maximiser.](figures/ball_minus_shell.png){width=78%}

<!-- audio-description
Six curves against the radius from 1 to 100 femtometres. The curves for k one half and k one lie below zero. The curves for k two, five halves and three lie above zero. The curve for k three halves is above zero up to 20 femtometres and slightly below at 100.
-->

For graphene the length $\hbar/mv_F$ replaces $\hbar/mc$, where $2mv_F^2$ is the gap. The next table gives $a_c$ itself; the limit for $R\to0$ is $1/2$.

| $R$ | 1/1000 | 1/100 | 1/20 | 1/10 | 1/4 | 1/2 |
|:---|---:|---:|---:|---:|---:|---:|
| shell | 0.62718 | 0.72991 | 0.89935 | 1.03642 | 1.35768 | 1.82494 |
| ball, same mean radius | 0.62709 | 0.72961 | 0.89834 | 1.03439 | 1.35143 | 1.80786 |
| ball, same rms radius | 0.62619 | 0.72741 | 0.89332 | 1.02661 | 1.33606 | 1.77980 |

: Critical coupling $a_c$ in the channel $k=1/2$ of the gapped sheet, truncated to five decimals, with $R$ in units of $\hbar/mv_F$.

The approach to $1/2$ is slow. By (4) it is governed by the condition that $\nu\ln(1/R)$ be of order one, so $a_c-1/2$ decreases like $(\ln R)^{-2}$. This is a remark on orders of magnitude, not a proved rate.

![Critical coupling of a shell-shaped impurity centred on a gapped graphene sheet, from the certified values. The dotted line is the point impurity value $1/2$.](figures/graphene.png){width=78%}

<!-- audio-description
The horizontal axis is the shell radius on a logarithmic scale from one thousandth to one half of the reduced Compton length of the sheet. The curve rises from 0.63 to 1.82. A dotted line marks one half.
-->

Figure 3 shows this slow approach: at $R=1/1000$ the certified value for the shell is still about $0.62718$, more than $25\%$ above the point-impurity limit $1/2$.

# Concluding remarks {#sec.end}

The thin shell is the weakest attractor of its size in every angular channel, provided that size is measured by a moment of order at least $2k$. The higher the angular momentum, the more the wave function is concentrated away from the centre, and the higher the moment that is needed. The root mean square radius, which is what electron scattering measures, is high enough for $k=1/2$ and $k=1$, but not for any $k\ge3/2$.

The result concerns the kernel $1/\max(r,s)$ and spherical laws. Charges confined to the graphene sheet, screening, channels with the opposite sign of the angular parameter, and the true electrostatic potential in dimension $d\ge4$ are not covered. The least exponent that suffices at every radius for a given $k$ is at least $p_k$ and at most $2k$; its value is not determined here. For $k=1$ the results of [Per26b] place it in the much shorter interval $[1.8705,1.892]$.

# Code and data {#sec.code .unnumbered}

The code and data are archived at https://github.com/mik-tf/dirac-coulomb-shell-all-channels (DOI: 10.5281/zenodo.25641775).

The files that accompany the paper are the following.

- `code/cert_all_channels.c` computes the enclosures of Section [7](#sec.table) and of $q_k$ and $p_k$. It uses 512-bit fixed-point integers with outward rounding and no floating-point type. The arithmetic core is that of [Per26b].
- `code/run_cert.sh` compiles with gcc 13.3.0 and `-ffp-contract=off -frounding-math -fno-fast-math -mno-fma -fno-builtin` at `-O0` and at `-O2`, compares the two outputs, which are byte-identical, and checks in the disassembly that there is no fused multiply-add, no square root instruction, no x87 instruction and no floating arithmetic. The rounding mode of the processor therefore plays no part.
- `code/crosscheck.py` recomputes all 124 brackets with mpmath at 45 digits by a different route, and 16 of them also by numerical integration of (2). It finds no violation. This is a check, not a proof.
- `lean/` contains 27 theorems in Lean 4.36.0 without Mathlib, without `sorry` and without custom axioms. They cover the algebra of (13), (14), (16) to (20), the form of Jensen's inequality and of Proposition \ref{prop:onesphere} for finite laws, with non-strict inequality, and the signs in the proof of Theorem \ref{thm:shell}. For Lemma \ref{lem:barrier} they cover only the sign of the algebraic defect of the two comparison functions in the Riccati equation, not the comparison argument that turns this sign into a bound for the quotient of Bessel functions. For (21) they cover only the implication that $2/5<q<1$ gives $2(1-q)^2<2q$, that is $2q/(1-q)^2>2$. The bounds $q_k>105/256$ and $p_k>2.35$, Lemmas \ref{lem:variation} and \ref{lem:fraction} and Theorem \ref{thm:failure} are proved by hand. Derivatives enter as hypotheses given by the differential equations. Existence and decay of solutions, the integrals, general measures and the interval computation are not formalised.
- `code/zero_radius_exponent.py` computes the sufficient exponents quoted at the end of Section [6](#sec.failure) in floating point; it supports no theorem.
- `results/` holds the recorded outputs, and `figures/` the scripts of the figures.

```
bash code/run_cert.sh
python3 code/crosscheck.py
cd lean
lake build
lake env lean AllChannels/Axioms.lean
```

The theorems rest on the proofs written above, and the certified numbers on the first program; the other computations are checks or illustrations.

# Use of AI {#sec.ai .unnumbered}

Claude (Anthropic), Gemini (Google) and Grok (xAI) were used in December 2026, under the author's direction, for exploratory computation, derivations, code, checks, figures, literature search and drafting.

# References {#sec.references .unnumbered}

[AQ26] H. Ammari, J. Qiu, *The concentration conjecture for Dirac-Coulomb operators*, preprint (2026), arXiv:2610.28193.

[DES00] J. Dolbeault, M. J. Esteban, E. Séré, *On the eigenvalues of operators with gaps. Application to Dirac operators*, J. Funct. Anal. **174** (2000), 208-226, doi:10.1006/jfan.1999.3542.

[DRT08] D. A. Dicus, W. W. Repko, V. L. Teplitz, *Critical charges on strange quark nuggets and other extended objects*, Phys. Rev. D **78** (2008), 094006, doi:10.1103/PhysRevD.78.094006.

[ELS21b] M. J. Esteban, M. Lewin, E. Séré, *Dirac-Coulomb operators with general charge distribution II. The lowest eigenvalue*, Proc. London Math. Soc. **123** (2021), 345-383, doi:10.1112/plms.12396.

[ELS23] M. J. Esteban, M. Lewin, E. Séré, *Which nuclear shape generates the strongest attraction on a relativistic electron? An open problem in relativistic quantum mechanics*, in: Mathematics Going Forward, Lecture Notes in Mathematics **2313**, Springer (2023), 487-497, doi:10.1007/978-3-031-12244-6_34.

[GGG09] O. V. Gamayun, E. V. Gorbar, V. P. Gusynin, *Supercritical Coulomb center and excitonic instability in graphene*, Phys. Rev. B **80** (2009), 165429, doi:10.1103/PhysRevB.80.165429, arXiv:0907.5409.

[GMD02] X. Y. Gu, Z. Q. Ma, S. H. Dong, *Exact solutions to the Dirac equation for a Coulomb potential in $D+1$ dimensions*, Int. J. Mod. Phys. E **11** (2002), 335-346, doi:10.1142/S0218301302000879, arXiv:physics/0209039.

[KMNFLP15] V. M. Kuleshov, V. D. Mur, N. B. Narozhny, A. M. Fedotov, Yu. E. Lozovik, V. S. Popov, *Coulomb problem for a $Z>Z_{\rm cr}$ nucleus*, Phys. Usp. **58** (2015), 785-791, doi:10.3367/UFNe.0185.201508d.0845.

[Per26] M. Perreault, *The critical charge of the Dirac equation with a finite nucleus: comparison theorems and a certified table*, preprint (2026), doi:10.5281/zenodo.25571369.

[Per26b] M. Perreault, *Shell maximality for the critical Dirac charge of a finite nucleus at fixed root mean square radius*, preprint (2026), doi:10.5281/zenodo.25610954.

[PG69] W. Pieper, W. Greiner, *Interior electron shells in superheavy nuclei*, Z. Physik **218** (1969), 327-340, doi:10.1007/BF01670014.

[PKC08] V. M. Pereira, V. N. Kotov, A. H. Castro Neto, *Supercritical Coulomb impurities in gapped graphene*, Phys. Rev. B **78** (2008), 085101, doi:10.1103/PhysRevB.78.085101, arXiv:0803.4195.

[PNC07] V. M. Pereira, J. Nilsson, A. H. Castro Neto, *Coulomb impurity problem in graphene*, Phys. Rev. Lett. **99** (2007), 166802, doi:10.1103/PhysRevLett.99.166802, arXiv:0706.2872.

[PS45] I. Pomeranchuk, Ya. Smorodinsky, *On energy levels in systems with $Z>137$*, J. Phys. USSR **9** (1945), 97.

[RG77] J. Reinhardt, W. Greiner, *Quantum electrodynamics of strong fields*, Rep. Prog. Phys. **40** (1977), 219-295, doi:10.1088/0034-4885/40/3/001.

[SKL07] A. V. Shytov, M. I. Katsnelson, L. S. Levitov, *Vacuum polarization and screening of supercritical impurities in graphene*, Phys. Rev. Lett. **99** (2007), 236801, doi:10.1103/PhysRevLett.99.236801, arXiv:0705.4663.

[SMR74] G. Soff, B. Müller, J. Rafelski, *Precise values for critical fields in quantum electrodynamics*, Z. Naturforsch. A **29** (1974), 1267-1275, doi:10.1515/zna-1974-0905.

[ZP72] Ya. B. Zeldovich, V. S. Popov, *Electronic structure of superheavy atoms*, Sov. Phys. Usp. **14** (1972), 673-694, doi:10.1070/PU1972v014n06ABEH004735.
