# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Mathar’s six-step recurrence conjecture for the three-hit ménage numbers

## Original statement

    Define the ménage hit polynomials $U_n(t)\in\mathbb Q[t]$ by
    
    $$
    U_0(t)=1,\qquad
    U_n(t)=\sum_{k=0}^{n}\frac{2n}{2n-k}\binom{2n-k}{k}(n-k)!(t-1)^k
    \quad(n\ge 1).
    $$
    
    For $n\ge3$, let $a(n)=[t^3]U_n(t)$, the coefficient of $t^3$. This is the diagonal $\mathrm{A058087}(n,n-3)$ listed in OEIS A000159.
    
    Does Mathar’s recurrence hold for every natural number $n\ge9$?
    
    $$
    \begin{aligned}
    &2(-252307n+1041077)a(n)\\
    &\quad +(504614n^2-3362985n+5118150)a(n-1)\\
    &\quad +(1280831n^2-7397886n+6461565)a(n-2)\\
    &\quad +(746598n^2-2913543n-1336090)a(n-3)\\
    &\quad +(-405481n^2+6175011n-15469320)a(n-4)\\
    &\quad +(-375862n^2+4098537n-8846430)a(n-5)\\
    &\quad +2(-187931n+560630)a(n-6)=0.
    \end{aligned}
    $$

## Source or original work

    R. J. Mathar, The On-Line Encyclopedia of Integer Sequences, A000159, FORMULA, first entry, 2 November 2015. See NAME and OFFSET for the sequence and A058087 for the hit polynomial.

## Definitions and assumptions

    The sum includes both endpoints. For $1\le n$ and $0\le k\le n$, the denominator $2n-k$ is positive. The polynomial and recurrence use rational arithmetic. The A058087 rows list coefficients in descending degree, and the first A000159 index is $3$. The bound $n\ge9$ places all seven indices $n,n-1,\ldots,n-6$ in that range.
