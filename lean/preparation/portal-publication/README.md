# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Zelinsky’s Question Three on Positive Norton Second Differences after Record Prime Gaps

## Original statement

    For $n\ge 3$, define the signed second difference $$f(n)=a(n+1)+a(n-1)-2a(n).$$ Are there infinitely many indices $n\ge 3$ at which the gap immediately before $p_n$ sets a record and $f(n)>0$? Equivalently, does every $B\in\mathbb{N}$ admit an $n\ge\max\{3,B\}$ satisfying both conditions?

## Source or original work

    Joshua Zelinsky, On the Total Number of Prime Factors of an Odd Perfect Number, Integers, volume twenty-one, 2021, article A76. Section Five, Question Three on printed page forty-five.

## Definitions and assumptions

    Let $p_n$ be the $n$th prime in increasing order, with $p_1=2$. For each $n\ge 2$, Norton’s length $a(n)$ is the positive integer $k$ determined by
    
    $$\prod_{i=0}^{k-2}\frac{p_{n+i}}{p_{n+i}-1}<2<\prod_{i=0}^{k-1}\frac{p_{n+i}}{p_{n+i}-1}.$$
    
    The product with no factors is $1$. The gap immediately before $p_n$ sets a record if it is strictly greater than every earlier gap between consecutive primes, including the gap from $2$ to $3$. Thus
    
    $$p_j-p_{j-1}<p_n-p_{n-1}\qquad\text{for every }2\le j<n.$$
