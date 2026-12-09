# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Anzis et al. Conjecture 5.10 on an upper bound for Schur vanishing

## Original statement

    Let $F$ be a finite field of cardinality $q$, and let $\lambda=(\lambda_1,\ldots,\lambda_k)$ be a nonempty partition. Specialize the ring of symmetric functions over $\mathbb Z$ to $F$ by choosing the images of the complete homogeneous generators independently and uniformly. Let $M$ be uniform among all $k\times k$ matrices over $F$, and let $\mathrm{GL}_k(F)$ denote the group of invertible matrices of that size.
    
    Does the following bound hold for every such $F$ and $\lambda$?
    
    $$
    \Pr(s_\lambda\mapsto 0)\le \Pr(\det M=0)
    =1-\frac{\lvert\mathrm{GL}_k(F)\rvert}{q^{k^2}}
    =1-\prod_{j=1}^{k}(1-q^{-j}).
    $$

## Source or original work

    Ben Anzis, Shuli Chen, Yibo Gao, Jesse Kim, Zhaoqi Li, and Rebecca Patrias, Jacobi–Trudi Determinants over Finite Fields, arXiv:1611.00216v1 (1 November 2016), DOI 10.48550/arXiv.1611.00216. §5.4, Conjecture 5.10 (Upper Bound), printed and PDF p. 15.

## Definitions and assumptions

    The partition has $k\ge 1$ positive parts with $\lambda_1\ge\cdots\ge\lambda_k>0$. Put $m=\lambda_1+k-1$. To evaluate $s_\lambda$, choose a single uniform tuple $(a_1,\ldots,a_m)\in F^m$, where $a_r$ is the image of $h_r$. Set $a_0=1$ and $a_r=0$ for $r<0$. The Jacobi–Trudi identity gives the specialized value
    
    $$
    J_\lambda(a)=\det\bigl(a_{\lambda_i-i+j}\bigr)_{1\le i,j\le k}.
    $$
    
    Every positive index in the determinant is at most $m$, and repeated indices use the same coordinate. The Lean target compares the number of tuples with $J_\lambda(a)=0$ and the number of singular $k\times k$ matrices after clearing the denominators $q^m$ and $q^{k^2}$.
