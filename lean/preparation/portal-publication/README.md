# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Freewan–Hayajneh Conjecture 2 on weighted geometric means and sums under unitarily invariant norms

## Original statement

    Let $M_n(\mathbb C)$ be the complex $n\times n$ matrices and let $P_n$ be the cone of positive definite matrices. For $X,Y\in P_n$ and $t\in[0,1]$, define the weighted geometric mean by
    $$
    X\#_tY=X^{1/2}\bigl(X^{-1/2}YX^{-1/2}\bigr)^tX^{1/2}.
    $$
    For every pair of positive integers $n,m$, every two families $A_i,B_i\in P_n$ ($1\le i\le m$), all $t\in[0,1]$, $r\in\mathbb R$ with $2r\ge1$, $p>0$, and every unitarily invariant norm $\lVert\!\lvert\cdot\rvert\!\rVert$ on $M_n(\mathbb C)$, is the following inequality true?
    $$
    \left\lVert\!\left\lvert\sum_{i=1}^m (A_i^2\#_t B_i^2)^r\right\rvert\!\right\rVert
    \le
    \left\lVert\!\left\lvert
    \left[
     \left(\sum_{i=1}^m A_i\right)^{(1-t)pr}
     \left(\sum_{i=1}^m B_i\right)^{2tpr}
     \left(\sum_{i=1}^m A_i\right)^{(1-t)pr}
    \right]^{1/p}
    \right\rvert\!\right\rVert.
    $$

## Source or original work

    Freewan and Hayajneh, Mathematical Inequalities & Applications 27 (2024), pp. 193–200, Conjecture 2, printed p. 194, DOI 10.7153/mia-2024-27-15. The 2024 restatement is quoted in the fixed TrureTuring dossier.

## Definitions and assumptions

    All $A_i$ and $B_i$ are complex positive definite matrices of the same finite size. Real matrix powers are defined by spectral functional calculus. A unitarily invariant norm satisfies $\lVert\!\lvert UXV\rvert\!\rVert=\lVert\!\lvert X\rvert\!\rVert$ for all unitary $U,V$ and all $X$, in addition to the usual norm axioms. The Lean target includes $n=0$, where the inequality is trivially true, and requires $m\ge1$.
