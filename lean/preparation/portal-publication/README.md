# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Pascadi’s twelve-letter return count for prime moduli

## Original statement

    For a prime $p$, work in $\mathrm{SL}_2(\mathbb F_p)$ with
    $$
    T=\begin{pmatrix}1&1\\0&1\end{pmatrix},\qquad
    S=\begin{pmatrix}0&-1\\1&0\end{pmatrix}.
    $$
    Let $R_{12}(p,H)$ be the number of ordered integer tuples $(h_1,\ldots,h_{12})$ with $|h_i|\le H$ for every $i$, for which
    $$
    T^{h_1}S\,T^{h_2}S\cdots T^{h_{12}}S=I.
    $$
    The identity is equality of matrices over $\mathbb F_p$. Both alternating exponent coefficients are $1$. The intervals are closed and different integer tuples count separately even if they reduce to the same tuple modulo $p$.
    
    For every fixed real $B\ge 1$ and every $\varepsilon>0$, does there exist $C=C(B,\varepsilon)>0$ such that, for every prime $p$ and every real $H$ with $1\le H\le Bp$,
    $$
    R_{12}(p,H)\le C p^\varepsilon\left(H^5+\frac{H^{12}}{p^3}\right)?
    $$
    
    The count is the sum in the prime-modulus formula of §2.5 with $q=12$. The proposed bound uses the scale predicted by (6.2) for $q=12$ and $H_1=H_2=H$.

## Source or original work

    Alexandru Pascadi, Non-abelian amplification and bilinear forms with Kloosterman sums, arXiv:2511.08445v2 (21 June 2026), §2.5, the prime-modulus specialization of (2.2) and the paragraph naming q=12. The quantitative scale and width regime come from §6, Conjecture 6.1, (6.1)–(6.2).

## Definitions and assumptions

    $p$ is prime and $H$ is real. For fixed $B\ge1$, the same $C(B,\varepsilon)$ must work for all $p$ and $H$ with $1\le H\le Bp$.
