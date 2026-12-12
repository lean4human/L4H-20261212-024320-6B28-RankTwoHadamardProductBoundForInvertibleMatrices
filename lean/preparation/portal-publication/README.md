# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Zhang and Li’s rank-two Hadamard product comparison over invertible matrices

## Original statement

    For every family $N=(N_n)_{n\ge1}$ of normalized unitarily invariant norms, does there exist a real constant $c_2\ge1$, depending only on $N$, such that for all integers $n\ge1$ and all $G\in\mathbb C^{n\times n}$ with $\operatorname{rank}(G)=2$,
    $$
    c_2 \inf_{W\in\operatorname{GL}_n(\mathbb C)}
    N_n(W\circ G)\,N_n(W^{-1}\circ G^{\mathsf T})
    \;\ge\;
    \min_{P\in\mathcal P_n} N_n(P\circ G)^2.
    $$

## Source or original work

    Lei-Hong Zhang and Ren-Cang Li, On a Conjecture Related to Eigenvalue Perturbations, 2026 preprint, Section Five, printed page nine. The authors ask about equation one point two for matrices of rank exactly two.

## Definitions and assumptions

    Each $N_n$ is a norm on complex $n\times n$ matrices and satisfies $N_n(UAV)=N_n(A)$ for every matrix $A$ and all unitary matrices $U$ and $V$ of that size. It agrees with the spectral norm on rank-one matrices, where the spectral and Frobenius norms coincide. The symbol $\circ$ denotes entrywise multiplication, $G^{\mathsf T}$ is the ordinary transpose, $\mathcal P_n$ is the set of permutation matrices, and $\operatorname{GL}_n(\mathbb C)$ is the set of invertible complex $n\times n$ matrices.
