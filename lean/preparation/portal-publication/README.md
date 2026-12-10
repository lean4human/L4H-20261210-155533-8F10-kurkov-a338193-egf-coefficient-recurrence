# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kurkov’s conjecture on the exponential generating function coefficients of OEIS A338193

## Original statement

    Write $a(n)=n![x^n]A(x)$ for the coefficients of the exponential generating function in OEIS A338193, so $a(0)=1$. Kurkov conjectured that for every integer $n\ge 1$,
    $$
    a(n)=f(0,n-1),
    $$
    where $A$ and the two-index recurrence $f$ are specified below.

## Source or original work

    The On-Line Encyclopedia of Integer Sequences, A338193. Vaclav Kotesovec’s entry heading gives the integral equation. The FORMULA section contains Mikhail Kurkov’s conjecture dated 26 October 2024.

## Definitions and assumptions

    Let $A(x)\in\mathbb{Q}[[x]]$ have $A(0)=1$ and satisfy the formal integral equation
    $$
    A(x)=1+\int_0^x \frac{\bigl(t/A(t)\bigr)'}{\bigl(t/A(t)^2\bigr)'}\,dt .
    $$
    The primes denote formal differentiation with respect to $t$, and the integral means the formal antiderivative with zero constant term.
    
    Define $f:\mathbb{N}\times\mathbb{N}\to\mathbb{N}$ by the recurrences
    $$
    \begin{aligned}
    f(j,0)&=1 &&(j\ge 0),\\
    f(0,m+1)&=f(0,m)+(m+1)f(1,m) &&(m\ge 0),\\
    f(j+1,m+1)&=f(j,m+1)+(m+1)\bigl(f(j+1,m)+f(j+2,m)\bigr) &&(j,m\ge 0).
    \end{aligned}
    $$
