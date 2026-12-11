# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Binary erasure upper bound for Rényi information combining with quantum side information

## Original statement

    Does the following upper bound hold for every real order $\alpha\in(0,2)\cup(3,\infty)$ and every pair of independent, equiprobable binary classical–quantum inputs described below?
    
    Let $H_i=\widetilde H_\alpha^\downarrow(X_i\mid B_i)_{\rho_i}$ and $H_\oplus=\widetilde H_\alpha^\downarrow(X_1\oplus X_2\mid B_1B_2)_\tau$. For $\alpha\ne 1$, set $\delta_\alpha=2^{1-\alpha}$ and $K_i=\exp((1-\alpha)H_i)$. The proposed bound is
    
    $$
    H_\oplus\le
    \begin{cases}
    \dfrac{1}{1-\alpha}\log\!\left(\delta_\alpha+
    \dfrac{(K_1-\delta_\alpha)(K_2-\delta_\alpha)}{1-\delta_\alpha}\right),
    &\alpha\ne 1,\\[6pt]
    H_1+H_2-\dfrac{H_1H_2}{\log 2},&\alpha=1.
    \end{cases}
    $$
    
    The order-one expression is the continuous limit. Two binary erasure channels with erasure probabilities $\varepsilon_1,\varepsilon_2$ attain the bound. For $\alpha\ne1$ their input moments are $K_i=1-\varepsilon_i+\varepsilon_i\delta_\alpha$, and the parity erasure probability is $\varepsilon_1+\varepsilon_2-\varepsilon_1\varepsilon_2$.

## Source or original work

    Christoph Hirche, Xinyue Guan and Marco Tomamichel. Chain Rules for Rényi Information Combining. arXiv:2305.02589v1, 2023. Page 7, Section Five, subsection B, the upper-bound clause of Conjecture Five dot 6 in equation Five dot 16 and the erasure-channel equality sentence that follows.

## Definitions and assumptions

    The systems $B_1$ and $B_2$ have arbitrary finite dimensions. For $i\in\{1,2\}$ and $x\in\{0,1\}$, let $\sigma_x^{(i)}$ be a positive semidefinite, trace-one complex matrix on $B_i$. The input state is $\rho_1\otimes\rho_2$ with
    
    $$
    \rho_i=\tfrac12\sum_{x=0}^1 |x\rangle\langle x|\otimes\sigma_x^{(i)}.
    $$
    
    Apply a controlled-NOT to the classical registers and trace out $X_2$. The two blocks of the resulting state of the parity and side information are
    
    $$
    T_y=\tfrac14\sum_{x=0}^1\sigma_x^{(1)}\otimes\sigma_{x\oplus y}^{(2)}
    \qquad (y=0,1).
    $$
    
    For a binary block-diagonal classical–quantum state with subnormalized blocks $A_0,A_1$ and side marginal $R=A_0+A_1$, the conditional entropy is the sandwiched down-arrow Rényi entropy. With $\beta=(1-\alpha)/(2\alpha)$ its block formula is
    
    $$
    \widetilde H_\alpha^\downarrow(X\mid B)=
    \frac{\log\!\left(\sum_{x=0}^1\operatorname{Tr}\bigl[(R^\beta A_x R^\beta)^\alpha\bigr]\right)}
    {1-\alpha}
    \qquad(\alpha\ne1).
    $$
    
    Use natural logarithms, with negative powers acting on the support and vanishing on its orthogonal complement. At order one the conditional entropy is $S(A_0)+S(A_1)-S(R)$, where $S(A)=-\operatorname{Tr}(A\log A)$ and the scalar value at zero is defined by continuity.
