# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Ishikawa–Koutschan Conjecture 9(i) on Pfaffians of the Motzkin triangle

## Original statement

    For positive integers $k$ and $r$, let $\mathcal M^{(k)}_r$ count the paths from $(0,0)$ to $(r-1,k-1)$ with steps $(1,1)$, $(1,0)$ and $(1,-1)$ that stay on or above the horizontal axis.
    
    For positive integers $k,n$, let $A$ be the skew-symmetric $2n\times 2n$ matrix with entries $A_{ij}=(j-i)\mathcal M^{(k)}_{i+j-2}$ for $1\le i,j\le 2n$ and $i\ne j$, and $A_{ii}=0$. The Pfaffian is the signed sum over pair partitions of $\{1,\ldots,2n\}$. List each pair increasingly and order the pairs by their first elements. The contribution of each partition is the sign of the resulting permutation times the product of the corresponding entries.
    
    The conjecture asserts that for every such $k,n$,
    
    $$
    \operatorname{Pf}(A)=
    \begin{cases}
    \displaystyle\prod_{a=0}^{m-1}\prod_{b=0}^{k-1}(4ka+2b+k)
      & \text{if } k\mid n,\quad m=n/k,\\[6pt]
    \displaystyle\left(\prod_{b=1}^{\lfloor k/2\rfloor}\frac{1}{2b-k}\right)
       \prod_{a=0}^{m-1}\prod_{b=1}^{k}(4ka+2b-k)
      & \text{if } k \text{ is odd and } k\mid n+\lfloor k/2\rfloor,\quad
          m=(n+\lfloor k/2\rfloor)/k,\\[6pt]
    0 & \text{otherwise.}
    \end{cases}
    $$

## Source or original work

    Masao Ishikawa and Christoph Koutschan, “Zeilberger’s Holonomic Ansatz for Pfaffians,” arXiv:1201.5253v2 (16 May 2012). Section 6, Conjecture 9(i), PDF p. 6.

## Definitions and assumptions

    Both $k$ and $n$ are positive integers. The equality is over $\mathbb Q$, with empty products equal to $1$. Take the first branch when $k\mid n$. The two product branches overlap only when $k=1$, in which case they agree.
