# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Shapiro’s Conjecture 1(iii) on identity words in finite trees

## Original statement

    Let $T$ be any finite simple tree, and let $w=(e_1,\ldots,e_{2|E(T)|})$ be a word in its edges that uses every edge of $T$. For an edge $e=\{u,v\}$, write $\tau_e=(u\,v)$ for the transposition of its endpoints.
    
    Shapiro’s conjecture states that $\tau_{e_1}\cdots\tau_{e_{2|E(T)|}}=1$ if and only if both of the following hold.
    
    1. Each edge of $T$ occurs exactly twice in $w$.
    2. For every vertex $x$ of $T$, the subword obtained by keeping the edges incident to $x$ in their original order is a noncrossing double occurrence word.
    
    A double occurrence word uses each of its letters twice. It is noncrossing if it has no subsequence $a,b,a,b$ with distinct letters $a$ and $b$. In particular, nested pairs are allowed.

## Source or original work

    Boris Shapiro, Transposition Cayley Spectra and Subgraph Counts, arXiv:2610.14373v1 (9 October 2026). §4.1, p. 14, Conjecture 1(iii), “For a tree T”; §3.1, p. 4, defines edge transpositions and the word product.

## Definitions and assumptions

    The product is taken in the symmetric group on $V(T)$, with $(\sigma\rho)(v)=\sigma(\rho(v))$. For the one-vertex tree, the word is empty and its product is the identity.
