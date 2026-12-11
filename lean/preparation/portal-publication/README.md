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

    Shaima’a Freewan and Mostafa Hayajneh, Mathematical Inequalities & Applications 27 (2024), pages 193–200. Conjecture 2 is on printed page 194. DOI 10.7153/mia-2024-27-15.

## Definitions and assumptions

    All $A_i$ and $B_i$ are complex positive definite matrices of the same finite size. Real matrix powers are defined by spectral functional calculus. A unitarily invariant norm satisfies $\lVert\!\lvert UXV\rvert\!\rVert=\lVert\!\lvert X\rvert\!\rVert$ for all unitary $U,V$ and all $X$, in addition to the usual norm axioms. The Lean target includes $n=0$, where the inequality is trivially true, and requires $m\ge1$.

## Source attribution

Authors: Shaima’a Freewan, Mostafa Hayajneh

Location: Conjecture 2, printed p. 194 of Mathematical Inequalities & Applications 27 (2024), 193–200.

Freewan and Hayajneh state Conjecture 2 on printed page 194 of their 2024 paper. That paper cites their 2023 article for a restricted result. Trureturing refutes the complete conjecture using two pairs of two-by-two positive definite matrices.

Previous manuscript commit: `a3743a4a0d2e7f4d7880557cdf5fec3928c203df`

## 中文题面

设 $M_n(\mathbb C)$ 为 $n\times n$ 复矩阵空间，$P_n$ 为正定矩阵锥。对 $X,Y\in P_n$ 及 $t\in[0,1]$，定义加权几何均值
$$
X\#_tY=X^{1/2}\bigl(X^{-1/2}YX^{-1/2}\bigr)^tX^{1/2}.
$$
问对任意正整数 $n,m$、任意两族正定矩阵 $A_i,B_i\in P_n$（$1\le i\le m$）、任意 $t\in[0,1]$、满足 $2r\ge1$ 的实数 $r$、任意 $p>0$ 及 $M_n(\mathbb C)$ 上任意酉不变范数 $\lVert\!\lvert\cdot\rvert\!\rVert$，下列不等式是否成立？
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

## 中文来源说明

Shaima’a Freewan 与 Mostafa Hayajneh，《Mathematical Inequalities & Applications》第 27 卷（2024 年），第 193–200 页。猜想 2 见印刷第 194 页。DOI 10.7153/mia-2024-27-15。
