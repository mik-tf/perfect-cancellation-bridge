---
title: "Perfect Cancellation: Minimal Balance and the Threshold of Wholeness"
description: "An ontological bridge essay on five proved results about roots of unity: the minimal vanishing sums of weights 17 to 21, the machine-checked completeness of weight 17, and the complete answer to which cyclotomic polytopes are normal."
author: "Michaël Perreault"
date: "2026-12-11"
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
header_title: "Perfect Cancellation: Minimal Balance and the Threshold of Wholeness"
---

**Abstract.** This Ontological Bridge Essay reads five mathematical results about roots of unity as one study of perfect cancellation. Two concern sums of roots of unity that add up to exactly zero: two minimal vanishing sums of weight 17 that a conjectural classification had missed, with exact counts for weights 17 to 21 [MT17], and a machine-checked proof that the 8260 minimal vanishing sums of weight 17 are all of them [W17]. Three concern the polytope spanned by the $m$-th roots of unity: it fails to be normal for odd $m$ with at least three distinct primes divisible by 3 or by 385 [NN3], then for every odd $m$ with at least three distinct primes [NNO], and it is normal exactly when $m$ has at most two distinct odd prime factors [NCP]. Part A is the mathematical floor, and states only what those papers prove. Part B reads them through the rationalist account of zero given in *The God Series* [GS]: sufficient reason, the ontological zero, Euler's formula and the four-fold balance of positive, negative, real and imaginary. Part B is synthesis. It is argued, not proved, and none of it follows from the theorems.

**Keywords.** roots of unity, minimal vanishing sums, cyclotomic polytopes, normal polytopes, perfect cancellation, ontological mathematics.

*Version 1.0.2, 2026-12-11. This text is licensed under CC BY 4.0.*

# Introduction {#sec.intro .unnumbered}

This essay rests on five mathematical papers whose results are strictly proved, four of them with their central theorems checked in Lean 4:

- **[MT17]** *Missing types in the conjectural classification of minimal vanishing sums of roots of unity of weights 17 to 21*,
- **[W17]** *A machine-checked proof that the 8260 minimal vanishing sums of roots of unity of weight 17 are complete*,
- **[NN3]** *Non-normal cyclotomic polytopes for odd m with at least three distinct primes and $3 \mid m$ or $385 \mid m$*,
- **[NNO]** *Non-normality of all odd cyclotomic polytopes with at least three distinct prime factors*, and
- **[NCP]** *Complete characterization of normal cyclotomic polytopes*.

The essay keeps two registers apart. **Part A** states only what those papers prove, with their exact numbers and their exact scope. **Part B** is interpretation: it reads the five results as studies of one question, how a whole can add up to zero, and where the parts stop being enough to build the whole. It is offered as synthesis; no sentence in it should be read as a theorem.

# Part A: What Is Strictly Proved (Sums That Vanish, Polytopes That Fill) {#sec.partA .unnumbered}

All five papers work with the $m$-th roots of unity, the $m$ points $\zeta_m^k=e^{2\pi i k/m}$ evenly spaced on the unit circle. The first two ask which finite collections of such points add up to zero. The last three ask how the convex hull of all of them fills out under dilation.

## A.1 Vanishing sums of roots of unity {#sec.A1 .unnumbered}

A *vanishing sum of weight $n$* is a list of $n$ roots of unity, repetitions allowed, whose sum is $0$. It is *minimal* if no proper nonempty sub-list also sums to $0$. Two sums that differ by a rotation, multiplication of every term by one root of unity, are counted as one. Sums related by a Galois automorphism are counted separately.

The smallest examples fix the vocabulary. The four points $1,i,-1,-i$ sum to zero, but the sum is not minimal: it splits into two opposite pairs, $(1+(-1))+(i+(-i))$, each already zero. The cube roots $R_3: 1+\omega+\omega^2=0$ and the fifth roots $R_5: 1+\zeta+\zeta^2+\zeta^3+\zeta^4=0$ are minimal: no proper part of either vanishes. There is no minimal sum of weight 4.

\begin{figure}[H]
\centering
\includegraphics[width=0.96\linewidth]{figures/fig1_pairs_vs_wholes.pdf}
\caption{Pairs versus wholes. (a) The four points $\pm1$, $\pm i$ sum to zero only because each pair of opposites already does: the sum is not minimal. (b) and (c) The cube roots and the fifth roots sum to zero with no proper part vanishing; the head-to-tail polygons close only when every term is used.}
\end{figure}

Minimal sums are the atoms of the subject: every vanishing sum is a sum of minimal ones. Christie, Dykema and Klep [CDK] classify the minimal sums by hand up to weight 16, and for weights 17 to 21 give a list of *types*, recipes that build sums out of smaller ones, obtained by a floating point program and stated as conjectural. At weight 17 their list has 51 types.

**Theorem ([MT17]).** *The two sums of types $(R_7 : 1+\nu_{15} : (R_5 : 2R_3))$ and $(R_7 : 1+\nu_{15}^4 : (R_5 : 2R_3))$, of weight 17 and relative order 210, vanish and are minimal, and neither belongs to a type in the list of [CDK]. Hence that list is incomplete at weight 17.*

The second proof is short. The list contains the type built on $1+\nu_{15}^2$, and a Galois automorphism of $\mathbb{Q}(\zeta_{210})$ carries it to a minimal sum of the same weight whose type is absent from the list. A complete list would be closed under that automorphism.

[MT17] also replaces the floating point search by an exact one. Its counts of minimal sums up to rotation, beside the counts that the listed types give when written out as sums (a count made in [MT17], since [CDK] gives types and no count of sums), are:

| Weight | 17 | 18 | 19 | 20 | 21 |
|:--|--:|--:|--:|--:|--:|
| Exact search [MT17] | 8260 | 22349 | 56819 | 147137 | 401896 |
| Types of [CDK] written out | 8258 | 22325 | 56639 | 145587 | 388920 |

The total 8260 at weight 17 had been reported earlier, as a provisional total without a proof, by Ward, Daugherty and Ryan [WDR].

**Theorem ([W17]).** *There are exactly 8260 minimal vanishing sums of roots of unity of weight 17, up to rotation: a list of 8260 exists, each is of weight 17, no two are rotations of one another, and every minimal vanishing sum of weight 17, of any order, is a rotation of one of them.*

**Formal status.** [W17] is a Lean 4 proof with Mathlib: 458 modules, no `sorry`, no `native_decide`, about 6.2 CPU hours. The search is written in Lean and proved sound and complete; the kernel checks its run for every weight from 2 to 17, and at weight 17 it also checks that the 8260 sums are pairwise distinct. The counts for weights 18 to 21 rest on the exact search of [MT17] and are not part of the formal theorem.

## A.2 Cyclotomic polytopes and normality {#sec.A2 .unnumbered}

Let $L_m=\mathbb{Z}[\zeta_m]$, a lattice of rank $\varphi(m)$ in $V_m=L_m\otimes\mathbb{R}\cong\mathbb{R}^{\varphi(m)}$. The *cyclotomic polytope* $C_m$ is the convex hull of the $m$-th roots of unity in $V_m$, studied by Beck and Hoşten [BH06], who show that its lattice points are its vertices and the origin. A lattice polytope $P$ is *normal* if for every $k\ge1$ every lattice point of $kP$ is a sum of $k$ lattice points of $P$. Beck and Hoşten asked which $C_m$ are normal.

**Theorem ([NN3]).** *Let $m$ be odd with at least three distinct prime factors, and suppose $3\mid m$ or $385\mid m$. Then $C_m$ is not normal. For $m=105$ there is an explicit lattice point $\alpha\in 13\,C_{105}$ that is not a sum of 13 lattice points of $C_{105}$.*

The witness lives on one face of $C_{105}$, cut out by an exact rational linear functional, and the statement about $C_{105}$ is a Lean 4 theorem. [NN3] ends with a conjecture: every odd $m$ with at least three distinct prime factors gives a non-normal $C_m$.

**Theorem ([NNO]).** *For every odd $m$ with at least three distinct prime factors, $C_m$ is not normal.*

**Formal status.** [NNO] proves the conjecture of [NN3] with 14 core Lean 4 theorems, no `sorry`, and exact zero-float checks of the constructions up to $C_{4199}$. It settles the odd half of the question of [BH06].

**Theorem ([NCP]).** *$C_m$ is normal if and only if $m$ has at most two distinct odd prime factors.*

**Formal status.** [NCP] has 18 Lean 4 theorems, no `sorry`, and 12 of 12 exact zero-float checks up to $C_{2310}$. With it the question of [BH06] has a complete answer.

The factor 2 never matters, and neither does any exponent: $C_8$ is normal, and so are $C_{45}$ and $C_{60}$, each with the two odd primes 3 and 5. One more odd prime, and normality fails, even for $m=210=2\cdot3\cdot5\cdot7$, an even number with three odd primes.

\begin{figure}[H]
\centering
\includegraphics[width=0.96\linewidth]{figures/fig3_normality_threshold.pdf}
\caption{The normality threshold. Left: with at most two distinct odd primes, every lattice point of $kC_m$ splits into $k$ lattice points of $C_m$. Right: from three odd primes on it does not. The ticks show which paper's theorem covers each example: [NN3] needs $m$ odd with $3\mid m$ or $385\mid m$, [NNO] covers every odd $m$, and [NCP] every $m$.}
\end{figure}

The threshold in Figure 2 is sharp: the count of distinct odd primes alone decides normality, and the line falls between two and three.

## A.3 What is not claimed {#sec.A3 .unnumbered}

None of the five papers proves anything about physical systems, about minds or about being. [MT17] and [W17] are statements about finite lists of complex numbers, and only the weight-17 count is formally complete. [NN3], [NNO] and [NCP] are statements about lattice polytopes in $\mathbb{R}^{\varphi(m)}$. The vanishing sums and the polytopes are linked by their common material, the roots of unity, and by one technical thread: both turn on how an integer combination of roots can be split into smaller integer combinations. Neither family of results implies the other. Part B asks what their shared theme might mean.

# Part B: Ontological and Physical Interpretation {#sec.partB .unnumbered}

*Everything below is synthesis. It is argued, not proved.*

## B.1 Mathematics and physics of balance {#sec.B1 .unnumbered}

**Two ways to reach zero.** A sum of unit vectors can vanish in two ways. It can vanish by pairs, each term met by its exact opposite, as in $1+i+(-1)+(-i)$. Or it can vanish as a whole, with no term meeting its opposite and no part vanishing alone, as in $R_3$ and $R_5$. Physics knows both. A neutral pair of charges, or two waves of equal amplitude in antiphase, cancel by opposition. Three phases of an alternating current, equal in amplitude and $120^\circ$ apart, carry no net current in the neutral wire, yet no phase is the negative of another: the cancellation belongs to the three together. The cube roots of unity are exactly this arrangement. In both cases the zero is exact, but in the second case it is a property of the configuration, not of any pair inside it.

**The four-fold ledger inside a minimal sum.** The following observation is elementary and is this essay's own; it is not a claim of the five papers. Every vanishing sum vanishes componentwise: its real parts add to zero and its imaginary parts add to zero. Each axis therefore carries its own positive side and its own negative side, so every vanishing sum keeps a four-fold ledger, $+x$ against $-x$ and $+iy$ against $-iy$. In $R_5$ the real parts are $1$, $\cos72^\circ$ twice and $\cos144^\circ$ twice, and
$$
1+2\cos72^\circ=\varphi\approx1.618,\qquad 2\cos144^\circ=-\varphi,\qquad \varphi=\tfrac{1+\sqrt5}{2},
$$
while the imaginary parts balance as $\sin72^\circ+\sin144^\circ=\tfrac12\sqrt{5+2\sqrt5}\approx1.539$ against its negative. No term of $R_5$ has its opposite in the sum, yet each axis balances exactly.

\begin{figure}[H]
\centering
\includegraphics[width=0.96\linewidth]{figures/fig2_fourfold_inside_minimal.pdf}
\caption{The four-fold ledger inside a minimal sum. Left: the fifth roots of unity and their shadows on the real axis. Right: on the real axis $1+2\cos72^\circ=\varphi$ balances $2\cos144^\circ=-\varphi$; on the imaginary axis $\zeta$ and $\zeta^2$ balance $\zeta^3$ and $\zeta^4$. Each axis balances at zero although no single term is cancelled by its opposite.}
\end{figure}

**Orthogonal and non-orthogonal balance.** The four-fold cross balances along two orthogonal axes separately, and within each axis by direct opposition. A minimal sum such as $R_5$ also balances on both axes, but its terms do not sit on the axes: each term has a real and an imaginary part at once, and the axis balance is spread across terms at oblique angles. The first is balance by orthogonal pairs; the second is balance by a non-orthogonal whole. The ledger is the same, $+x=-x$ and $+iy=-iy$; the way it is kept is different.

**Wholes that do not split.** Normality asks a question of the same shape for polytopes. A lattice point of $kC_m$ is a combination of roots of unity that is large enough to have been built from $k$ single steps. Normality says it always was: it splits into $k$ lattice points of $C_m$, each a root or the origin. Part A says this holds while $m$ has at most two odd primes and fails from three on. Beyond that threshold some points of $kC_m$ are wholes that the polytope reaches but that cannot be assembled from its own building blocks. The threshold is sharp, and it is set by arithmetic alone.

## B.2 Metaphysics: from sufficient reason to perfect cancellation {#sec.B2 .unnumbered}

**The rationalist method.** Ontological mathematics, as the God Series develops it, does not begin from observation. It begins from one principle and asks what reality must be like if that principle holds without exception. What follows sets out its account of zero as five steps and marks where Part A supplies an exact instance. Steps 1, 2 and 3 restate the God Series; Steps 4 and 5 are this essay's own bridges, and say so.

**Step 1: Sufficient reason forces a zero.** The Principle of Sufficient Reason (PSR) states: "Nothing exists, or can exist, without a sufficient reason for its existence." [GS, Book 3]. Apply it to the total of existence. Any particular non-zero total would be arbitrary: "There is no sufficient reason why any objective property of the universe should not be conserved at zero." [GS, Book 6], and "Any number other than zero would involve a symmetry violation." [GS, Book 6]. Hence "nothing is the compulsory rational ground state of existence" [GS, Book 14]. The God Series calls this "the Ground State", and says that "its total energy is permanently zero" [GS, Book 6]. The same principle asks for economy: "there's no sufficient reason for any law more complex than is necessary" and "Reality is as economic as possible." [GS, Book 26]. This ontological zero is no empty void. It is full: "it is zero as the resultant of a perfect balance of numerically opposite energies" [GS, Book 3]. It persists because "It endures eternally because it needs nothing, expends nothing and is always equal to nothing." [GS, Book 21], under what the God Series calls "the inviolable Law of the Conservation of Nothing" [GS, Book 21].

**Step 2: A zero with content requires Euler's formula.** A zero that holds infinitely many terms cannot be a lucky cancellation. The God Series argues: "In order for zero to be the inevitable and inescapable net result of the combination of infinite numbers, all of the numbers must conform with the most powerful analytic formula in the whole of mathematics" [GS, Book 14], namely Euler's formula $e^{i\theta}=\cos\theta+i\sin\theta$. At $\theta=\pi$ it gives $e^{i\pi}+1=0$, which Book 19 calls "the most famously beautiful, elegant and astounding equation in all of mathematics" [GS, Book 19]: the God Equation is "infallibly equal to zero, point by point and also averaged across all of its states" [GS, Book 19]. What the formula secures is balance: "What's so remarkable about Euler's Formula is that it produces *perfect* balance between negative and positive numbers, between real and imaginary numbers and between zero and infinity." [GS, Book 14], and "No element is privileged over any other." [GS, Book 14]. Its carrier is the circle: "The circle (and the wave) offer perfect symmetry, the perfect means to ensure that the universe's objective properties ALWAYS cancel to zero." [GS, Book 6].

**Step 3: The four-fold balance.** The God Series makes the balance four-fold. "The four types of energy sum to zero overall but each can operate separately to infinite extent." [GS, Book 3]. These are the positive and negative reals and the positive and negative imaginaries, the $+x$, $-x$, $+iy$ and $-iy$ of the complex plane: "Everything is mandated to cancel to zero thanks to perfect symmetry between positive and negative numbers, and between real and imaginary numbers" [GS, Book 32]. The cancellation is exact, "Positive is always perfectly cancelled by negative." [GS, Book 3], and yet it allows local imbalance: "There can be local symmetry violations", "but no overall symmetry violation" [GS, Book 3]. On this account "Mathematics, the most remarkable thing there is, can conceal infinity in zero thanks to perfect symmetry." [GS, Book 3]. The answer to why there is something rather than nothing becomes one that "answers that something *is* nothing" [GS, Book 32]: what exists is "two somethings that have perfectly balanced each other" [GS, Book 32], and "Symmetry demands it, and symmetry is the quintessence of the PSR." [GS, Book 32]. Part A gives finite, exact images of this ledger. Every vanishing sum of roots of unity is a finite set of unit vectors whose four sides balance, and the observation of B.1 shows the ledger kept in full inside each minimal sum.

**Step 4: Perfect cancellation by pairs and by wholes (this essay's bridge).** Here the essay adds a distinction the God Series quotes above do not draw in these terms. There are two ways to honour the four-fold ledger. The orthogonal way pairs each term with its opposite along a fixed axis: $+x$ with $-x$, $+iy$ with $-iy$, and the zero is a sum of zeros. The non-orthogonal way, the way of $R_3$ and $R_5$, keeps the same ledger with no term ever meeting its opposite: the zero belongs only to the whole, and removing any part leaves a remainder. Both satisfy the requirement that "Positive is always perfectly cancelled by negative." [GS, Book 3]. They differ in where the reason for the zero sits. In a sum of pairs the reason is local, carried by each pair. In a minimal sum it is global, carried by the configuration and by nothing smaller. Part A shows that the second kind is not rare: at weight 17 alone there are exactly 8260 such indivisible zeros up to rotation [W17], and a list made by careful hands and floating point search missed two of them [MT17]. Exact reason found what approximation could not.

**Step 5: The threshold of wholeness (this essay's bridge).** The normality theorems invite a parallel reading. With at most two odd primes, every lattice point of $kC_m$ is assembled from $k$ building blocks: the whole is the sum of its parts. From three odd primes on, some wholes are reached that no assembly of $k$ blocks produces [NN3, NNO, NCP]. On this reading the arithmetic of $m$ sets an exact threshold beyond which a structure built of roots of unity holds more than its parts can supply one by one. The minimal vanishing sums show the same feature at the level of zero, and the polytopes at the level of growth. Neither theorem says anything about reality. The bridge is an analogy that the essay proposes, and its value is that both sides of it are exact.

**Rational necessity and empirical contingency.** These results were not found by experiment and cannot be revised by one. The God Series draws the line: "Mathematicians look to eternal, necessary truths and scientists to temporal, contingent observations." [GS, Book 14]. Each theorem of Part A is a necessary truth of the first kind. It was discovered, not invented: no one chose that weight 17 should have 8260 minimal sums, or that the threshold for normality should fall between two and three odd primes; they were found to be so. The only contingency in Part A is in the history of the search: which types a list happened to contain, and which machine checked which case. The Galois argument of [MT17] shows the difference. A list of types is an empirical record of what a search returned; a Galois automorphism is a necessity, and once it is applied the record must yield.

**What the bridge does not claim.** The theorems of Part A are not evidence for ontological mathematics, and the essay does not offer them as such. They hold under any philosophy of mathematics. What the bridge offers is a reading: if reality at bedrock is a zero kept in perfect four-fold balance, as the God Series argues from the PSR, then the exact mathematics of vanishing sums is the natural grammar of that balance, and Part A shows how rich and how sharply structured that grammar already is in the finite case.

Read together, the five results describe two layers of one subject. At the first, zero is reached either by opposite pairs or by indivisible wholes, and the indivisible wholes can be counted exactly. At the second, the wholes built from roots of unity either split into their parts or do not, and the boundary is fixed by the number of odd primes. In both layers the balance is perfect and the structure is forced, and Part A shows it holding without remainder.

# Use of AI {#sec.ai .unnumbered}

Claude (Anthropic) and Gemini (Google) were used in December 2026, under the author's direction, for literature and primary-source search, figures, checks and drafting.

# References {#sec.refs .unnumbered}

[BH06] M. Beck, S. Hoşten, "Cyclotomic polytopes and growth series of cyclotomic lattices", Math. Res. Lett. 13 (2006), no. 4, 607-622; arXiv:math/0508136, [doi:10.48550/arXiv.math/0508136](https://doi.org/10.48550/arXiv.math/0508136).

[CDK] L. Christie, K. J. Dykema, I. Klep, "Classifying minimal vanishing sums of roots of unity", arXiv:2008.11268 (v2, December 2025), [doi:10.48550/arXiv.2008.11268](https://doi.org/10.48550/arXiv.2008.11268).

[GS] M. Hockney, *The God Series*, 32 vols.: Books 3 (*The Last Man Who Knew Everything*), 6 (*The God Equation*), 14 (*The Mathematical Universe*), 19 (*Mind and Life, Form and Content*), 21 (*Causation and the Principle of Sufficient Reason*), 26 (*The Forbidden History of Science*), 32 (*How to Create the Universe*).

[MT17] M. Perreault, *Missing types in the conjectural classification of minimal vanishing sums of roots of unity of weights 17 to 21*, v1.0.6, 2026, [doi:10.5281/zenodo.24562183](https://doi.org/10.5281/zenodo.24562183).

[NCP] M. Perreault, *Complete characterization of normal cyclotomic polytopes*, v1.0.1, 2026, [doi:10.5281/zenodo.24963996](https://doi.org/10.5281/zenodo.24963996).

[NN3] M. Perreault, *Non-normal cyclotomic polytopes for odd m with at least three distinct primes and $3 \mid m$ or $385 \mid m$*, v1.0.1, 2026, [doi:10.5281/zenodo.24940663](https://doi.org/10.5281/zenodo.24940663).

[NNO] M. Perreault, *Non-normality of all odd cyclotomic polytopes with at least three distinct prime factors*, v1.0.1, 2026, [doi:10.5281/zenodo.24962130](https://doi.org/10.5281/zenodo.24962130).

[W17] M. Perreault, *A machine-checked proof that the 8260 minimal vanishing sums of roots of unity of weight 17 are complete*, v1.0.5, 2026, [doi:10.5281/zenodo.24663507](https://doi.org/10.5281/zenodo.24663507).

[WDR] G. J. Ward, B. W. Daugherty, S. M. Ryan, *Minimal vanishing sums of roots of unity: counts to weight 16, restricted conductor-210 enumerations to weight 27, rational dimension up to seventeen, and bonds of $K_{p,q}$ for the minimal sums of 2pq-th roots*, Zenodo, 2026, [doi:10.5281/zenodo.23483793](https://doi.org/10.5281/zenodo.23483793).
