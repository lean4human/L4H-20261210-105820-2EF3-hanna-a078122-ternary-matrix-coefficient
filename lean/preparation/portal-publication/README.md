# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s ternary matrix coefficient conjecture (OEIS A078122)

## Original statement

    There exists a matrix satisfying the conditions below. For every such matrix $M$ and all integers $n>0$ and $0\le k<n$, the coefficient identity is
    
    $$
    M(n,k)=[x^{3^n-3^{n-k}}]\prod_{j=0}^{n-k}\frac{1}{1-x^{3^j}}.
    $$

## Source or original work

    Paul D. Hanna, The On-Line Encyclopedia of Integer Sequences, A078122, second FORMULA entry. The AUTHOR field dates the sequence entry to 18 November 2002.

## Definitions and assumptions

    Let $M=(M(i,j))_{i,j\ge 0}$ be an infinite lower triangular matrix with nonnegative integer entries. Its first column and diagonal satisfy $M(i,0)=M(i,i)=1$ for all $i\ge 0$. For each $m\ge 0$, let $B_m=(M(i,j))_{0\le i,j\le m}$ be the leading principal block. Require that, for every $0\le i,j\le m$,
    
    $$
    (B_m^3)_{ij}=M(i+1,j+1).
    $$
    
    Here $[x^r]$ denotes the coefficient of $x^r$ in a formal power series over $\mathbb{Q}$.
