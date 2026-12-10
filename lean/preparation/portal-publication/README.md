# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Tononi–Lewenstein temporal Bell endpoint contraction identity

## Original statement

    For every integer $N\ge 2$ and all real $J,\mu,t$, let $f_j$ be the Jordan–Wigner annihilation operators on the full occupation space $(\mathbb C^2)^{\otimes N}$, let $|0\rangle$ be its empty vacuum, and set
    $$
    H=-J\sum_{j=1}^{N-1}(f_j^\dagger f_{j+1}+f_{j+1}^\dagger f_j)-\mu\sum_{j=1}^N f_j^\dagger f_j.
    $$
    Let $h$ be the one-particle matrix with $h_{jj}=-\mu$, $h_{j,j+1}=h_{j+1,j}=-J$, and all other entries zero, and let $G(t)=e^{ith}$. Define
    $$
    \sigma_N^x=\left[\prod_{j<N}(1-2f_j^\dagger f_j)\right](f_N^\dagger+f_N),
    \qquad \sigma_N^x(t)=e^{itH}\sigma_N^x e^{-itH},
    $$
    where the product is in increasing site order. Prove that
    $$
    \operatorname{Re}\!\left[\langle0|f_Nf_1\sigma_N^x(t)f_1^\dagger|0\rangle+\langle0|f_Nf_1\sigma_N^x(t)f_N^\dagger|0\rangle\right]
    =\operatorname{Re}\!\left[G_{NN}(t)-G_{1N}(t)\right].
    $$

## Source or original work

    Andrea Tononi and Maciej Lewenstein, “Temporal Bell inequalities in non-relativistic many-body physics,” arXiv:2409.17290v4, Methods §D.3, printed p. 7, Eq. (15).

## Definitions and assumptions

    The chain has open boundary conditions and $N\ge2$. The operators are the Jordan–Wigner fermionic operators on the full occupation space, the vacuum is the all-empty state, and the endpoint string is ordered by increasing site index. The Hamiltonian and Heisenberg evolution use the signs and convention displayed in the statement. The propagator is the matrix exponential $G(t)=e^{ith}$ of the stated one-particle hopping matrix.
