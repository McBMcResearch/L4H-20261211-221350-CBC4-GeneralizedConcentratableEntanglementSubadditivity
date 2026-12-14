# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Subadditivity of generalized concentratable entanglement

## Original statement

    For every finite number $n$ of qubits, every normalized pure state $|\psi\rangle$ of those qubits, every real $K>1$, and every pair of disjoint nonempty subsystems $s,t\subseteq S$, prove or disprove
    $$
    \mathcal C_\psi^{(K)}(s\cup t)\le \mathcal C_\psi^{(K)}(s)+\mathcal C_\psi^{(K)}(t).
    $$

## Source or original work

    Xiaoyu Liu, Johannes Knörzer, Zherui Jerry Wang and Jordi Tura. Generalized Concentratable Entanglement via Parallelized Permutation Tests. arXiv preprint 2406.18517, version one, June 2024. Page four, Properties of GCE, item two of Conjecture Six. Definition One and Equation One appear on page one.

## Definitions and assumptions

    Let $S=\{1,\dots,n\}$ be the qubit label set of $|\psi\rangle\in(\mathbb C^2)^{\otimes n}$. For $\alpha\subseteq S$, let $\rho_\alpha$ be the reduced density matrix obtained from $|\psi\rangle\langle\psi|$ by taking the partial trace over $S\setminus\alpha$. The matrix power $\rho_\alpha^K$ is defined spectrally, and the term for the empty subset is $\operatorname{Tr}(\rho_\varnothing^K)=1$. For each nonempty subsystem $u\subseteq S$, define
    $$
    \mathcal C_\psi^{(K)}(u)
    =\frac{1}{K-1}\left(1-\frac{1}{2^{|u|}}\sum_{\alpha\subseteq u}\operatorname{Tr}(\rho_\alpha^K)\right).
    $$

## Source attribution

Authors: Xiaoyu Liu, Johannes Knörzer, Zherui Jerry Wang, Jordi Tura

Location: Page four, Properties of GCE, item two of Conjecture Six. Definition One and Equation One appear on page one.

Liu, Knörzer, Wang and Tura pose the conjecture in their 2024 preprint. They credit Beckey, Gigena, Coles and Cerezo with the case where the parameter equals two. Averaging the Tsallis entropy subadditivity inequality credited to Audenaert in Appendix B gives the general case. The fixed TrureTuring problem dossier also credits Luo, Guo, Meng and Bai with a later proof.

Previous manuscript commit: `b827891da02ac24fde90b487fa2d644e84285ac4`

## 中文题名

广义可集中纠缠的次可加性

## 中文题面

对任意有限个量子比特、其上的任意归一化纯态 $|\psi\rangle$、任意实数 $K>1$，以及任意一对互不相交的非空子系统 $s,t\subseteq S$，证明或否证下列不等式。
$$
\mathcal C_\psi^{(K)}(s\cup t)\le \mathcal C_\psi^{(K)}(s)+\mathcal C_\psi^{(K)}(t).
$$
