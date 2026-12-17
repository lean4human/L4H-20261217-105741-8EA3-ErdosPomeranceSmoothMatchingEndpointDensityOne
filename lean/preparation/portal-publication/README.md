# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Equality of smooth and full matching endpoints for almost all positive integers

## Original statement

    For each positive integer $n$, let $f(n)$ be the least integer $M\ge n$ such that each integer $d$ from $1$ to $n$ can be assigned a multiple $b(d)$ in $(n,M]$, with distinct integers assigned distinct multiples. Let $f_0(n)$ be the least endpoint for the same matching requirement restricted to those integers $d$ whose every prime divisor $p$ satisfies $p\le\log n$.
    
    Does the set of positive integers $n$ for which $f_0(n)=f(n)$ have natural density one? In other words, does the following limit hold as $X$ tends to infinity through the positive integers?
    
    $$
    \lim_{X\to\infty}\frac{\#\bigl\{n\in\mathbb{N}\mid 1\le n\le X,\ f_0(n)=f(n)\bigr\}}{X}=1.
    $$

## Source or original work

    Paul Erdős and Carl Pomerance. Matching the natural numbers up to n with distinct multiples in another interval. Indagationes Mathematicae / Proceedings A 83(2) (1980), pp. 147–161. Section 6 (Other Problems), printed p. 160 (PDF p. 14), paragraph defining the least matching endpoint for logarithmically smooth integers, final question, almost-all clause. Section 1, printed p. 147 (PDF p. 1), defines the full matching endpoint.

## Definitions and assumptions

    Here $\log$ is the natural logarithm. The smooth selection includes $1$, which has no prime divisors. For either selection, $b(d)=(n+1)d$ gives distinct multiples greater than $n$ and at most $n(n+1)$. The least feasible endpoint is therefore attained among the integers from $n$ through $n(n+1)$.
