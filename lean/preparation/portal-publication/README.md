# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Alhejji and Knill’s question on ordered-word traces and non-integer Schatten norms

## Original statement

    Let $A_0,A_1,B_0,B_1$ be positive semidefinite operators on a common finite-dimensional complex inner product space. Write $\lambda(X)$ for the eigenvalue list of a self-adjoint operator $X$, in decreasing order with multiplicities. Suppose that
    $$
    \lambda(A_0)=\lambda(B_0),\qquad \lambda(A_1)=\lambda(B_1).
    $$
    For every finite binary word $s=(s_1,\ldots,s_k)$, define $\Pi_s(A_0,A_1)=A_{s_1}\cdots A_{s_k}$ and $\Pi_s(B_0,B_1)=B_{s_1}\cdots B_{s_k}$. The empty word gives the identity operator. Assume that for every such $s$ the trace $\operatorname{tr}\Pi_s(A_0,A_1)$ is real and
    $$
    \operatorname{tr}\Pi_s(A_0,A_1)\ge \left|\operatorname{tr}\Pi_s(B_0,B_1)\right|.
    $$
    Must the inequality
    $$
    \lVert A_0+A_1\rVert_p\ge \lVert B_0+B_1\rVert_p
    $$
    hold for every real $p\in[1,\infty)$? Here $\lVert X\rVert_p=(\operatorname{tr}|X|^p)^{1/p}$ and $|X|=(X^*X)^{1/2}$.

## Source or original work

    Mohammad A. Alhejji and Emanuel Knill, Towards a resolution of the spin alignment problem, arXiv:2307.06894v3 (5 March 2024), Commun. Math. Phys. 405, 119 (2024), DOI 10.1007/s00220-024-04980-1. Section VI, item 1, “Schatten norms of non-integer order”, PDF p. 30. Section II defines the finite-dimensional complex setting and eigenvalue lists on p. 7 and the Schatten norm in Eq. (II.10) on pp. 11–12.

## Definitions and assumptions

    The matrix order is arbitrary. For Hermitian matrices, equality of characteristic polynomials is equivalent to equality of the ordered eigenvalue lists with multiplicities. The left-hand trace in the hypothesis has imaginary part zero. The modulus on the right is the complex absolute value.
