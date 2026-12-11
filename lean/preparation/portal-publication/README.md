# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Positivity of Sun’s greatest common divisor determinants in OEIS A228884

## Original statement

    For each positive integer $n$, define the integer matrix $M_n$ and its determinant by
    
    $$
    M_n=\bigl(\gcd(i-j,n)\bigr)_{1\le i,j\le n},
    \qquad a(n)=\det M_n.
    $$
    
    Then $a(n)>0$ for every positive integer $n$.

## Source or original work

    Zhi-Wei Sun, OEIS A228884, September 6, 2013. Sun posed the positivity assertion in conjecture (i) of the Comments. The TrureTuring dossier reports a separate published proof by Petrov.

## Definitions and assumptions

    The row and column indices $i$ and $j$ run from $1$ through $n$. The difference $i-j$ is taken in $\mathbb{Z}$ and $\gcd(i-j,n)$ denotes the nonnegative greatest common divisor.
