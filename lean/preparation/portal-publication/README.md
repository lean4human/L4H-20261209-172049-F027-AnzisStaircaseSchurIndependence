# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Anzis et al. Conjecture 8.7 on the mutual independence of staircase Schur vanishing

## Original statement

    Prove Conjecture 8.7 in its finite counting form. For every finite field $F$ of cardinality $q$, every positive integer $N$, and every pair $Z\subseteq S\subseteq\{1,\ldots,N\}$ with all indices in $S$ of the same parity, prove
    
    $$
    \#\bigl\{h\in F^{2N-1}:\ \forall k\in S,\ J_k(h)=0\iff k\in Z\bigr\}
    =q^{2N-1-|S|}(q-1)^{|S|-|Z|}.
    $$
    
    With a uniform choice of the common tuple $h$, the formula is equivalent to joint probability $(1/q)^{|Z|}(1-1/q)^{|S|-|Z|}$ for the indicated zero and nonzero events. Thus the odd-indexed family and the even-indexed family each consist of mutually independent vanishing events.

## Source or original work

    Ben Anzis, Shuli Chen, Yibo Gao, Jesse Kim, Zhaoqi Li, and Rebecca Patrias, Jacobi–Trudi Determinants over Finite Fields, arXiv:1611.00216v1 (1 November 2016), DOI 10.48550/arXiv.1611.00216. §8.2, Conjecture 8.7, printed and PDF p. 32. Staircase notation is on p. 31, and the specialization and Jacobi–Trudi identity are in §2, Theorem 2.2 and the paragraph immediately following it, p. 4.

## Definitions and assumptions

    For $k\ge1$, the staircase partition is $\delta_k=(k,k-1,\ldots,1)$. Use a single shared tuple $h=(h_1,\ldots,h_{2N-1})$ for all the selected sizes. Its coordinates are the images of the complete homogeneous symmetric functions under the same specialization to $F$. Set $h_0=1$ and $h_j=0$ for $j<0$. The specialized Schur function $s_{\delta_k}$ is the Jacobi–Trudi determinant
    
    $$
    J_k(h)=\det\bigl(h_{k+1-2i+j}\bigr)_{1\le i,j\le k}.
    $$
    
    For $k\le N$, the largest index used is $2k-1\le 2N-1$. The selection $S$ may be empty.
