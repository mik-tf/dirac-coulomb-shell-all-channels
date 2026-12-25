---
title: "How to spread a charge so that it binds as weakly as possible"
description: "A plain-language introduction to a theorem on critical charges: the thin shell is the weakest attractor of its size, and what size means depends on how fast the electron turns around the centre."
author: "Michaël Perreault"
date: "2026-12-25"
format: "article"
mainfont: "Latin Modern Roman"
mainfontoptions: "SmallCapsFont=Latin Modern Roman Caps"
sansfont: "Latin Modern Sans"
monofont: "Latin Modern Mono"
greekfont: "cmunrm.otf"
greekfontoptions: "BoldFont=cmunbx.otf,ItalicFont=cmunti.otf,BoldItalicFont=cmunbi.otf"
toc: false
header_footer_policy: "all"
footer: "© 2026 Michaël Perreault · CC BY 4.0"
pageof: true
date_footer: "YYYY-MM-DD"
header_title: "How to spread a charge"
header-includes:
  - \usepackage{float}
  - \floatplacement{figure}{H}
---

Michaël Perreault, ORCID 0009-0003-0017-7658, Independent researcher.

**Abstract.** This companion introduction explains the ideas behind *Shell maximality for the critical Dirac charge in every angular channel, in graphene and in higher dimensions*: what a critical charge is, why the thin shell holds an electron less tightly than any other spherical charge of the same size, and why the right notion of size changes with the angular momentum of the electron.

**Keywords.** Critical charge, heavy nucleus, graphene, Dirac equation, extremal problem.

*Version 1.0.1, 2026-12-25. DOI: [10.5281/zenodo.25641775](https://doi.org/10.5281/zenodo.25641775). CC BY 4.0; the accompanying code is MIT-licensed.*

# The question {#sec.question}

An electron near a heavy nucleus is held by the electric attraction. The more charge there is in the nucleus, the more tightly the electron is held and the lower its energy. In the theory of Dirac, which combines quantum mechanics with relativity, the energy cannot go down for ever. When the charge reaches a certain value, called the *critical charge*, the lowest level meets a sea of states of negative energy, and the picture of one electron bound to one nucleus no longer applies. Pomeranchuk and Smorodinsky understood in 1945 [PS45] that this value depends on the size of the nucleus. For realistic nuclei it is near 170, well above any element ever made.

Graphene, a sheet of carbon one atom thick, offers a second place to look. Its electrons obey an equation of the same form, with a much stronger effective attraction, so that a small charge is already critical [PNC07], [SKL07], [PKC08].

It also depends on the *shape*. Take a fixed amount of charge and a fixed size, and spread the charge over a solid ball, or over a thin shell, or over several nested layers. Which arrangement holds the electron least, so that the most charge is needed to reach the critical point?

The answer is the thin shell. An earlier paper [Per26b] proved this for the lowest state in ordinary space. The new paper proves it for every angular channel, for a charged impurity centred on a graphene sheet that has an energy gap, and for the lowest channel in every higher dimension. On the way it finds that one has to be careful about the word "size".

# Why a shell {#sec.shell}

Newton showed that a spherical shell of charge acts on the outside as if all its charge were at the centre, and exerts no force inside. If the electron comes closer to the centre than the shell, it gains nothing more.

Now compare the shell with a law that has some charge further in and some further out. The inner part attracts an electron near the centre more strongly. The outer part attracts it less. The two effects compete, and the theorem says that, for a fair definition of size, the inner part always wins: spreading the charge inwards and outwards makes the attraction stronger on the whole. So the shell is the weakest attractor, and the only one.

# Which size {#sec.size}

There are many ways to define the size of a cloud of charge. One can take the average distance to the centre. One can average the squares of the distances and take the square root, which gives the *root mean square radius*, the size that is measured by scattering electrons on nuclei. One can average the cubes, or any power $p$. A larger $p$ gives more weight to the charge that lies far out.

The electron does not feel all distances equally. If it turns around the centre, it is kept away from the centre, as a stone on a string is kept away from the hand. The paper labels this turning by a number $k$. In ordinary space $k$ is $1$ for the lowest state and then $2, 3$ and so on; in graphene it starts at $1/2$. The larger $k$ is, the further out the electron lives and the more the outer charge matters. The definition of size must follow.

The theorem says that the power $p=2k$ is always enough. If size is measured by the average of the power $2k$ of the distance, or by any higher power, the shell is the weakest attractor at every size, from the smallest to the largest. For the lowest state in ordinary space, $2k=2$ and this is the root mean square radius. In a space of dimension $d$, the lowest channel needs the power $d-1$.

The converse part is what makes the statement interesting. From $k=3/2$ on, the root mean square radius is *not* enough. When the size is small, one can find a charge law made of two shells which has the same root mean square radius as the single shell and holds the electron less tightly. And no single power works for all $k$ at once: whichever one you choose, it fails when the electron turns fast enough.

# The idea of the proof {#sec.idea}

The proof tests every charge law with the same object, the state of the electron at the critical charge of the shell. This state is known in a closed form. Feeding it into the problem for another law gives a simple criterion: if a certain average is favourable, the other law reaches the critical point sooner than the shell.

This average can be computed one layer at a time. A layer placed at distance $s$ contributes an amount that depends only on $s$. So a question about all possible charge laws becomes a question about one curve. The curve must stay above a comparison curve built from the power $2k$, and touch it only at the radius of the shell. On both sides of the shell, the difference of the two curves can be written as a sum of terms whose sign is visible. That is the heart of the paper, and it uses no computer.

For the failure of the root mean square radius, the same curve is examined when the shell is very small. Close to the shell, it bends in a way described by one number $p_k$. If the chosen power is below $p_k$, a two-shell law beats the shell. For $k=1$ this number is about $1.74$, below $2$, so there is no conflict with the theorem. In that channel the earlier paper [Per26b] settles more: at small size a little charge near the centre beats the shell for every power below $1.8705$, and every power from $1.892$ up works at all sizes. Only the short interval between these two numbers is open there. For $k=3/2$ it is about $2.44$, above $2$, and the root mean square radius fails.

# The numbers {#sec.numbers}

The effect can be seen by comparing two familiar shapes, a uniform solid ball and a thin shell, with the same root mean square radius of $20$ femtometres. This is about three times the size of a very heavy nucleus. The size is exaggerated so that the difference is easy to read.

![Critical charge of the uniform ball minus critical charge of the thin shell, at the same root mean square radius of 20 femtometres. In the first channel the ball becomes critical sooner, as the theorem says. From $k=3/2$ on it is the other way round. All bars use the same units, those of an electron near a nucleus; the bars for $k=3/2$ and $k=5/2$ belong to the same equation but not to a real nucleus.](figures/ball_against_shell.png){width=78%}

<!-- audio-description: A bar chart with five bars, one for each angular channel k equal to one, three halves, two, five halves and three. The bar for k equal to one goes down, to minus 0.27. The other four go up: 0.14, 0.46, 0.70 and 0.90. The horizontal axis is the angular channel, the vertical axis is the ball minus the shell in units of the elementary charge, that is the coupling divided by the fine structure constant. The bars for three halves and five halves use the same units but are not nuclear charges. -->

The lengths are converted with the electron value $\hbar/mc=386.15926796$ femtometres and the couplings with $\alpha^{-1}=137.035999084$. For whole $k$ the results are nuclear charges. For $k=3/2$ and $k=5/2$ they solve the same equation in the same units, which makes the bars comparable, but no nucleus in three dimensions has these channels. For $k=1$ the shell needs a charge of $187.23$ and the ball $186.95$: the ball becomes critical first. For $k=2$ the shell needs $317.78$ and the ball $318.24$, so the shell has lost its privilege. If the two are compared at the same average of the fourth power, as the theorem asks for $k=2$, the ball needs $317.31$ and the shell wins again.

These differences are small, a few tenths of a percent at most. For that reason the paper does not rely on ordinary floating-point arithmetic. Each value is computed with whole numbers, and each rounding is made in a safe direction, so that the true value is guaranteed to lie in a printed interval.

The paper also shows that however the charge is spread, the critical coupling is always larger than $k$, and that it comes down to $k$ as the size shrinks to zero. For graphene the limit is $1/2$, the known value for a point charge.

# Concluding remarks {#sec.conclusion}

Among spherical charges of a given size, the thin shell holds the electron least, in every channel. The price is that size has to be measured with a power that grows with the angular momentum. For the lowest state of an atom the usual root mean square radius is enough. For states that turn faster it is not.

The theorem concerns charges with spherical symmetry. In graphene, it applies to a charged ball or shell centred on the sheet, not to charges lying in the sheet, and it leaves out the screening by the other electrons. In dimension four and higher the attraction is assumed to fall off as one over the distance, which is a mathematical choice and not the law of electricity in those dimensions.

# Use of AI {#sec.ai .unnumbered}

Claude (Anthropic), Gemini (Google) and Grok (xAI) were used in December 2026, under the author's direction, for drafting, figures and checks.

# Read the research paper {#sec.read .unnumbered}

The statements, proofs, certified values and code are in the research paper: M. Perreault, *Shell maximality for the critical Dirac charge in every angular channel, in graphene and in higher dimensions*, version 1.0, 2026.

# References {#sec.references .unnumbered}

**[Per26b]** M. Perreault, *Shell maximality for the critical Dirac charge of a finite nucleus at fixed root mean square radius*, preprint (2026), doi:10.5281/zenodo.25610954.

**[PKC08]** V. M. Pereira, V. N. Kotov, A. H. Castro Neto, *Supercritical Coulomb impurities in gapped graphene*, Phys. Rev. B **78** (2008), 085101, doi:10.1103/PhysRevB.78.085101, arXiv:0803.4195.

**[PNC07]** V. M. Pereira, J. Nilsson, A. H. Castro Neto, *Coulomb impurity problem in graphene*, Phys. Rev. Lett. **99** (2007), 166802, doi:10.1103/PhysRevLett.99.166802, arXiv:0706.2872.

**[PS45]** I. Pomeranchuk, Ya. Smorodinsky, *On energy levels in systems with $Z>137$*, J. Phys. USSR **9** (1945), 97.

**[SKL07]** A. V. Shytov, M. I. Katsnelson, L. S. Levitov, *Vacuum polarization and screening of supercritical impurities in graphene*, Phys. Rev. Lett. **99** (2007), 236801, doi:10.1103/PhysRevLett.99.236801, arXiv:0705.4663.
