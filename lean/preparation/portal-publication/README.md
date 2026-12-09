# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Chorge, Dixit and Kumar’s Question on the Order of the Mittag–Leffler Function in Its Second Parameter

## Original statement

    Show that for every fixed $z\in\mathbb C$, the entire function $b\mapsto E_{2,b}(z)$ of the complex variable $b$ has order $1$.

## Source or original work

    Shashank Chorge, Atul Dixit, and Gaurav Kumar, An inversion formula for the Lambert series of log^k(n), a mean-value theorem, and the Mittag-Leffler function E_{2,b}(z), arXiv:2612.05967v1 (3 December 2026). Section 10, item (2), p. 34, the question on the order in the variable b for fixed z.

## Definitions and assumptions

    Fix $z\in\mathbb C$ and use the series in (1.21) with first parameter $2$.
    
    $$E_{2,b}(z)=\sum_{n=0}^{\infty} z^n\,\frac{1}{\Gamma(b+2n)}\qquad(b\in\mathbb C).$$
    
    Here $1/\Gamma$ is the entire reciprocal Gamma function, with zeros at the nonpositive integers. For $r\ge 0$, set $M_z(r)=\max_{|b|\le r}|E_{2,b}(z)|$. The order is
    
    $$\limsup_{r\to+\infty}\frac{\log\log\max\{e,M_z(r)\}}{\log r}.$$
