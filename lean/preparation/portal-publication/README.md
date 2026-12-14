# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Diviánszky–Márton–Bene–Vértesi question on tightness of the general symmetric detection-efficiency bound

## Original statement

    Is the upper bound $1/K_D$ tight for the general symmetric detection-efficiency threshold? In the model defined below, decide whether
    $$\eta_{\mathrm{gen}}=\frac{1}{K_D}.$$
    
    > Hence, we can say that the most general symmetric detection efficiency threshold is upper bounded by $1/K_D$, and it is an open problem whether this upper bound is tight or not.
    
    In the same paragraph, the authors first ask whether keeping no detection as a third outcome can lower the threshold. They also point out that the general binary qubit maximum $Q(M)$ in Eq. (7) can exceed the rank-one projective maximum $q(M)$ in Eq. (8). The benchmark $1/K_D$ uses $q(M)$.
    
    For each finite real matrix $M\in\mathbb R^{n\times m}$ let $S(M)=\sum_{x,y}M_{xy}$. The quantities in Eqs. (8), (12) and (19)–(20) are
    $$
    \begin{aligned}
    q(M)&=\max_{a_x,u_y\in S^2}\sum_{x,y}M_{xy}\,a_x\cdot u_y,\\
    L_2(M)&=\max_{f,g}\sum_{x,y}M_{xy}\,g(f(x),y),\\
    K_D&=\sup_{\substack{n,m\ge1,\ M\in\mathbb R^{n\times m}\\ L_2(M)>S(M)}}\frac{q(M)-S(M)}{L_2(M)-S(M)}.
    \end{aligned}
    $$
    Here $S^2$ is the unit sphere in $\mathbb R^3$, $f:[n]\to\{0,1\}$ and $g:\{0,1\}\times[m]\to\{+1,-1\}$. The supremum ranges over all finite sizes.
    
    For this formulation of the general model, take arbitrary qubit density matrices $\rho_x$ and arbitrary three-outcome qubit POVMs $(E_{o\mid y})_{o\in A}$, with $E_{o\mid y}$ positive semidefinite and $\sum_{o\in A}E_{o\mid y}=I$. The full conditional distribution and symmetry condition are
    $$P(o\mid x,y)=\operatorname{tr}(\rho_xE_{o\mid y}),\qquad P(\bot\mid x,y)=1-\eta\quad\text{for every }x,y.$$
    The symmetry condition applies to the chosen preparations. For the same sizes and outcomes, let $C_A(n,m)$ be the convex hull of the deterministic one-bit behaviors
    $$P(o\mid x,y)=\mathbf 1_{\{o=g(f(x),y)\}},\qquad f:[n]\to\{0,1\},\quad g:\{0,1\}\times[m]\to A.$$
    Define $\eta_{\mathrm{gen}}$ as the infimum of the efficiencies $\eta\in[0,1]$ for which some finite experiment above has $P\notin C_A(n,m)$. For rank-one projective measurements with independent loss, assigning every no-detection event to $+1$ gives the binary threshold $1/K_D$ in Eqs. (37)–(38). Merging $\bot$ with $+1$ preserves classical one-bit simulability, so every violation in that binary model gives a violation in the full three-outcome model at the same efficiency. Thus $\eta_{\mathrm{gen}}\le 1/K_D$.
    
    Let $\eta_3$ denote the threshold when $\bot$ is kept and Bob uses rank-one projective measurements with independent erasure of probability $1-\eta$. Under the pointwise symmetry above, $\eta_3=\eta_{\mathrm{gen}}$. One can rescale the intersection of the Bloch ball with the affine hull of the preparation vectors, express the conditional click statistics by binary qubit effects, and implement those effects by projective measurement and classical relabeling of clicks. Such relabeling preserves the classical one-bit set. In this formulation, a strict improvement from the third outcome is therefore equivalent to $\eta_{\mathrm{gen}}<1/K_D$.
    
    In §III.D (p. 12), the authors adapt the Gisin–Gisin model (Ref. [27]) to simulate the three-outcome rank-one statistics with one classical bit at efficiency $1/2$. Mixing preparations and adding independent erasure extend the simulation to mixed states and lower efficiencies. The threshold relation then gives $1/2\le\eta_{\mathrm{gen}}\le 1/K_D$.

## Source or original work

    Péter Diviánszky, István Márton, Erika Bene, and Tamás Vértesi. Certification of qubits in the prepare-and-measure scenario with large input alphabet and connections with the Grothendieck constant. Scientific Reports 13, 13200 (2023). DOI 10.1038/s41598-023-39529-0. arXiv:2211.17185v2 (29 August 2023). §II.C, printed and PDF p. 6, unnumbered question in the paragraph after Eq. (38) that compares general qubit measurements with rank-one projective measurements.

## Definitions and assumptions

    Consider a prepare-and-measure experiment with finitely many preparations $x\in[n]=\{1,\ldots,n\}$ and measurement settings $y\in[m]=\{1,\ldots,m\}$, where $n,m\ge1$. Alice sends a qubit. The outcomes are $A=\{+1,-1,\bot\}$, where $\bot$ records no detection. A single efficiency $\eta\in[0,1]$ applies to every preparation and setting. The classical comparison allows one bit of communication and shared randomness.
