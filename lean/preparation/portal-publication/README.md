# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Elvey Price’s question on Stieltjes moments of permutation avoidance counts

## Original statement

    Fix a single classical permutation pattern $\sigma\in S_k$ of length $k\ge 2$. For each $n\ge 0$, let $a_n=|\operatorname{Av}_n(\sigma)|$, the number of permutations in $S_n$ that avoid $\sigma$. Is $(a_n)_{n\ge 0}$ always a Stieltjes moment sequence? In other words, for every such $\sigma$, does there exist a nonnegative Borel measure $\mu$ supported on $[0,\infty)$ whose $n$th moment equals $a_n$ for every $n\ge 0$? The required identity is
    $$
    a_n=\int_{[0,\infty)} x^n\,d\mu(x)\qquad(n\ge 0)
    $$

## Source or original work

    Jinting Liang and Bruce E. Sagan, Log-concavity and log-convexity via distributive lattices, arXiv:2408.02782v2 (2026), §8.2, Question 8.7, p. 35. They attribute the question to Andrew Elvey Price’s 2018 thesis [Elv18].

## Definitions and assumptions

    A permutation contains $\sigma$ if some subsequence at strictly increasing positions has the same relative order as $\sigma$. The positions may have gaps. At $n=0$ the unique empty permutation avoids $\sigma$, giving $a_0=1$.
