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

    Andrea Tononi and Maciej Lewenstein, Temporal Bell inequalities in non-relativistic many-body physics, fourth arXiv version, Methods on page seven, equation fifteen.

## Definitions and assumptions

    The chain has open boundary conditions and $N\ge2$. The operators are the Jordan–Wigner fermionic operators on the full occupation space, the vacuum is the all-empty state, and the endpoint string is ordered by increasing site index. The Hamiltonian and Heisenberg evolution use the signs and convention displayed in the statement. The propagator is the matrix exponential $G(t)=e^{ith}$ of the stated one-particle hopping matrix. Here the propagator gives the coefficients of time-evolved creation operators in the site basis. This fixes the sign convention by the stated Hamiltonian. In the same site basis, the alternating site sign in the printed spectral expression corresponds to the opposite hopping sign.

## Source attribution

Authors: Andrea Tononi, Maciej Lewenstein

Location: Fourth arXiv version, printed page seven, Methods, third subsection of the derivation of equation five, equation fifteen and the preceding conjecture sentence.

Tononi and Lewenstein posed equation fifteen and reported finite-chain checks. Trureturing subsequently proved the claim for every admissible chain length under the creation-operator propagation convention for the open XX Hamiltonian.

Previous manuscript commit: `9ff22107ae06129da474dbdfdeaaec929acea570`

## 中文题面

对每个整数 $N\ge 2$ 及任意实数 $J,\mu,t$，设 $f_j$ 是全占据空间 $(\mathbb C^2)^{\otimes N}$ 上的 Jordan–Wigner 湮灭算子，$|0\rangle$ 是空真空态，并用下式定义哈密顿量。
$$
H=-J\sum_{j=1}^{N-1}(f_j^\dagger f_{j+1}+f_{j+1}^\dagger f_j)-\mu\sum_{j=1}^N f_j^\dagger f_j
$$
令单粒子矩阵 $h$ 的对角元为 $h_{jj}=-\mu$，相邻非对角元为 $h_{j,j+1}=h_{j+1,j}=-J$，其余元为零，并令 $G(t)=e^{ith}$。定义
$$
\sigma_N^x=\left[\prod_{j<N}(1-2f_j^\dagger f_j)\right](f_N^\dagger+f_N),
\qquad \sigma_N^x(t)=e^{itH}\sigma_N^x e^{-itH},
$$
其中乘积按站点递增顺序排列。证明下列恒等式。
$$
\operatorname{Re}\!\left[\langle0|f_Nf_1\sigma_N^x(t)f_1^\dagger|0\rangle+\langle0|f_Nf_1\sigma_N^x(t)f_N^\dagger|0\rangle\right]
=\operatorname{Re}\!\left[G_{NN}(t)-G_{1N}(t)\right]
$$

## 中文假设

链具有开放边界且 $N\ge2$。算子是全占据空间上的 Jordan–Wigner 费米算子，真空态为全空态，端点弦算子按站点递增顺序排列。哈密顿量采用题面中的符号，海森堡演化采用题面中的约定。传播子是题面单粒子跃迁矩阵的矩阵指数 $G(t)=e^{ith}$。 此处传播子给出产生算子在站点基底中的海森堡演化系数，其符号由上述哈密顿量确定。在同一站点基底下，原文印刷谱式中的交替站点符号对应相反的跃迁符号。

## 中文来源说明

安德烈亚·托诺尼与马切伊·莱文斯坦，《Temporal Bell inequalities in non-relativistic many-body physics》，arXiv 第四版，印刷第七页方法部分，式十五。
