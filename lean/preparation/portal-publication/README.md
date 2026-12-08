# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Chung’s extra valuation bound for exceptional even rows

## Original statement

    Let $n>2$ be an even integer with $n\ne 6$ and suppose $n$ is not a prime power. Let $P=p^e$ be the largest prime power at most $n$, with $p$ prime and $e\ge 1$. Set
    
    $$B_1(n)=\left\{\binom{n}{k}: k\in\mathbb Z,\ n-P<k<P,\ \gcd(n,k)=1\right\},\qquad G(n)=\gcd B_1(n).$$
    
    For every prime $q$, let $\nu_q(m)$ be the exponent of $q$ in the positive integer $m$, and set
    
    $$\delta_q(n)=\nu_q(G(n))-\nu_q(np).$$
    
    If $G(n)\ne np$, is $\delta_q(n)\le 2$ for every prime $q$?

## Source or original work

    Chan-Liang Chung, On the greatest common divisor of central binomial coefficients with coprime lower and upper indices, arXiv:2612.11603v1 (7 December 2026), DOI 10.48550/arXiv.2612.11603. §5, p. 11, unnumbered Problem, third question.

## Definitions and assumptions

    The central band is strict and the lower index $k$ is coprime to $n$. The paper excludes $n=6$ because $B_1(6)$ is empty. Lemma 1.1 ensures $G(n)>0$ on the stated domain, and Corollary 3.6 gives $np\mid G(n)$. The baseline is $\nu_q(np)=\nu_q(n)+1$ when $q=p$ and $\nu_q(n)$ otherwise.
