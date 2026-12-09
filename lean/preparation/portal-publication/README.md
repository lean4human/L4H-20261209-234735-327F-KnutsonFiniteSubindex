# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Finite subsets for the Knutson index (Johnston–Martín Duro–Rumynin, Question 2.5)

## Original statement

    For $x\in R$, let $\mathcal{K}_r(x)$ be the nonnegative integer $m$ with $Rx\cap\mathbb{Z}r=m\mathbb{Z}r$. For a finite subset $S\subseteq R$, put $S(x)=\{s\in S:sx\in\mathbb{Z}r\}$. Define $\mathcal{K}_r^S(x)$ to be the nonnegative greatest common divisor of the integers $m$ with $sx=mr$ for some $s\in S(x)$, with $\mathcal{K}_r^S(x)=\infty$ if $S(x)=\varnothing$. The greatest common divisor of a nonempty collection consisting only of zeros is zero.
    
    For every such choice of $R,\alpha,r$, does there exist a finite subset $S\subseteq R$ such that $\mathcal{K}_r(x)=\mathcal{K}_r^S(x)$ for every $x\in R$?

## Source or original work

    Dylan Johnston, Diego Martín Duro and Dmitriy Rumynin. Global Representation Ring and Knutson Index. arXiv:2403.18498v6 (2025). Section 2, Question 2.5 (p. 3). The hypotheses and Definition 2.1 are on p. 2. Definition 2.2 and the reduced-ring case in Proposition 2.6 are on p. 3.

## Definitions and assumptions

    Let $R$ be a finitely generated commutative $\mathbb{Z}$-algebra with a dimension homomorphism $\alpha\colon R\to\mathbb{Z}$, meaning a unital ring homomorphism. Let $r\in R$ be regular for $\alpha$, so $\alpha(r)\ne 0$ and $yr=\alpha(y)r$ for every $y\in R$.
