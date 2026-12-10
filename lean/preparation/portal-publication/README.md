# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Spriet–Langrenez–Brummelhuis–De Bièvre conjecture on the Kirkwood–Dirac reality of symmetric logarithmic derivatives

## Original statement

    For every integer $d\ge 1$, let $A=(a_j)_{j=1}^d$ and $B=(b_k)_{k=1}^d$ be orthonormal bases of $\mathbb C^d$ with $\langle a_j,b_k\rangle\ne 0$ for every $j,k$. Call a Hermitian operator $C$ Kirkwood–Dirac real for these bases if every entry of its left Kirkwood–Dirac symbol
    $$
    \widetilde Q^{\mathrm{KD},\ell}_{j,k}(C)
    =\frac{\langle a_j,Cb_k\rangle}{\langle a_j,b_k\rangle}
    $$
    is real. Let $\rho$ be a density operator, meaning $\rho$ is positive semidefinite and $\operatorname{Tr}(\rho)=1$, and let $X$ be Hermitian. Assume $\rho$ and $X$ are both Kirkwood–Dirac real for $A,B$.
    
    A symmetric logarithmic derivative of $\rho_X(\theta)=e^{-i\theta X}\rho e^{i\theta X}$ at $\theta=0$ is a Hermitian operator $L$ satisfying
    $$
    \tfrac12(L\rho+\rho L)=i(\rho X-X\rho).
    $$
    The quantum Fisher information is $I_{\mathrm{QF}}(0)=\operatorname{Tr}(\rho L^2)$. The conjecture asserts that a symmetric logarithmic derivative exists and that every such $L$ with $I_{\mathrm{QF}}(0)\ne 0$ fails to be Kirkwood–Dirac real for the same bases.

## Source or original work

    Matéo Spriet, Christopher Langrenez, Raymond Brummelhuis, and Stephan De Bièvre. What is special about the Kirkwood-Dirac distributions? Only they produce natural conditional expectations. arXiv:2511.01996v2 (2026). DOI 10.48550/arXiv.2511.01996. §6.3, p. 43, the unnumbered conjecture immediately after (6.23) and before Lemma 6.4. The open mixed-state case is stated again on p. 45.

## Definitions and assumptions

    The bases are joint eigenbases of two complementary complete sets of commuting observables in the sense of Definition 5.2. Complementarity is the nonzero-overlap condition. The density operator may be singular. In this case the conjecture quantifies over every Hermitian solution of the symmetric logarithmic derivative equation, and Appendix E shows that the quantum Fisher information is independent of this choice.
