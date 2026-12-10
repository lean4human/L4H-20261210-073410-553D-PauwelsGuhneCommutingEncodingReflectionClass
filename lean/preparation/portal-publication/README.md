# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Pauwels–Gühne question on commuting product and reflection encodings of qubit states

## Original statement

    Let $n\ge 1$ be an integer, let $N=2^n$, and let $\psi$ be a unit vector in $(\mathbb C^2)^{\otimes n}$. A commuting product encoding of $\psi$ is a family of $N$ operators $U_a=\bigotimes_{j=1}^n U_{a,j}$, with $U_{a,j}\in\mathrm{U}(2)$ for $1\le a\le N$ and $1\le j\le n$, such that for every $a,b$,
    $$
    U_aU_b=U_bU_a,\qquad \langle U_a\psi,U_b\psi\rangle=\delta_{ab}.
    $$
    A commuting-reflection encoding satisfies the same conditions and has $U_{a,j}^\dagger=U_{a,j}$ and $U_{a,j}^2=I_2$ for every $a,j$.
    
    For every $n$ and every $\psi$ as above, does $\psi$ admit a commuting product encoding if and only if it admits a commuting-reflection encoding?

## Source or original work

    Jef Pauwels and Otfried Gühne, The Entanglement Content of Quantum Measurement Bases, arXiv:2608.21185v1 (2026), DOI 10.48550/arXiv.2608.21185. §VI, “Discussion,” PDF p. 14, the central open question’s branch on commuting families with arbitrary local unitary factors. The encoding conditions are in §II, Definitions 2–3, pp. 3–4.

## Definitions and assumptions

    In computational-basis coordinates, $\sum_{x\in\{0,1\}^n}|\psi(x)|^2=1$. The $N$ encoded vectors form a complete orthonormal basis. Commutation applies to the full tensor-product operators. Each one-qubit factor can depend on the whole label $a$. The two existence statements may use distinct encoding families of the same state.
