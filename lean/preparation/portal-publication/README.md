# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Ghosh–Ramachandran’s question on Fekete polynomials and minimum lemniscate area for connected sets

## Original statement

    For every compact connected $K\subseteq\mathbb C$ and every integer $n\geq 1$, does every degree-$n$ Fekete polynomial $F_a$ of $K$ minimize unit-lemniscate area among the polynomials in $P_n(K)$? Equivalently, is it always true that
    $$
    m(\Lambda_{F_a})\leq m(\Lambda_p)
    \qquad\text{for every }p\in P_n(K)?
    $$

## Source or original work

    Subhajit Ghosh and Koushik Ramachandran, “A note on the Erdős minimal area problem,” arXiv:2604.03036v3 (27 August 2026), DOI 10.1090/proc/17897. §3, p. 10, first paragraph, immediately after the proof of Proposition 3.6 (“While the above proposition proves … We leave this as an open question”). Section 1, p. 1, defines the area problem. Section 3, p. 4, defines Fekete tuples and their polynomials.

## Definitions and assumptions

    Let $P_n(K)$ be the monic complex polynomials of degree $n$ whose zeros all lie in $K$, with repeated zeros allowed. Let $\Lambda_p=\{z\in\mathbb C:|p(z)|<1\}$ and let $m$ denote planar Lebesgue measure.
    
    An $n$-tuple $a=(a_1,\dots,a_n)\in K^n$ is Fekete if it maximizes $\prod_{1\leq i<j\leq n}|a_i-a_j|$ over all of $K^n$. The associated polynomial is $F_a(z)=\prod_{i=1}^n(z-a_i)$. For $n=1$ the pairwise product is the empty product $1$.
