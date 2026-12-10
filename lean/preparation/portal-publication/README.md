# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s OEIS A204061 conjecture on the companion Pell exponential modulo 5

## Original statement

    Let $q_n$ be half the $n$th companion Pell number, so $q_0=q_1=1$ and $q_{n+2}=2q_{n+1}+q_n$ for $n\geq 0$. Define $a(n)$ by the ordinary generating series
    $$
    \sum_{n\geq 0}a(n)x^n=\exp\!\left(\sum_{k\geq 1}\frac{q_k^2}{k}x^k\right).
    $$
    Prove that for every $n\geq 0$ the coefficient $a(n)$ is a $5$-adic integer. Its residue modulo $5$ is $1$ if the base-$5$ expansion of $n$ has no digit $2$, and $0$ if it has a digit $2$.

## Source or original work

    Paul D. Hanna, The On-Line Encyclopedia of Integer Sequences, A204061 (entry dated January 10, 2012). OEIS A204061, first COMMENTS (%C) paragraph. NAME (%N), OFFSET (%O), and EXAMPLE (%e) give the defining series and the indexing from zero.

## Definitions and assumptions

    The exponential is evaluated as a formal power series over $\mathbb{Q}_5$. The exponent has zero coefficient in degree zero. For a coefficient in $\mathbb{Z}_5$, its residue is its image in $\mathbb{Z}/5\mathbb{Z}$. Index zero belongs to the case with no digit $2$.
