# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Ibarra et al.’s Conjecture 4.1 on unimodality of delayed star plucking polynomials

## Original statement

    Let $T$ be a finite plane rooted star with $n$ rays. Assign each ray a delay of $1$ or $2$, in arbitrary order. Then the delayed plucking polynomial $Q(T,f)$ is unimodal. In other words, there is a nonnegative coefficient index up to which the coefficients weakly increase and after which they weakly decrease.

## Source or original work

    Dionne Ibarra, Alex Landry, Gabriel Montoya-Vega and Józef H. Przytycki, Exploring Unimodality of the Plucking Polynomial with Delay Function, arXiv:2311.18059v1 (2023). Conjecture 4.1 is on p. 12. Definition 1.7 and Example 1.8 on p. 4 give the recursion and a mixed-delay example. Proposition 2.5 on p. 7 gives the equivalent product formulation.

## Definitions and assumptions

    The root-only star has polynomial $1$. On a nonempty star, index the current rays from right to left starting at zero. For each ray of delay $1$ at index $i$, delete it and keep the order of the surviving rays. Replace each surviving delay $d$ by $\max(1,d-1)$, multiply the resulting star’s polynomial by $q^i$, and sum over the eligible rays. The empty sum is $0$. Coefficients beyond the degree are zero, and the zero polynomial is unimodal.
