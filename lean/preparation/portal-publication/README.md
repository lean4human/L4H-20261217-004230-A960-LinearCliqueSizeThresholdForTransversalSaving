# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Linear growth of the maximal clique size threshold for a transversal saving (Erdős Problem 611)

## Original statement

    For a finite simple graph $G$, let $\tau(G)$ be the least size of a set of vertices meeting every inclusion-maximal clique. Fix $0<c<1$. For each positive integer $n$, let $k_c(n)$ be the least nonnegative integer $k$ such that every graph $G$ on $n$ vertices in which each maximal clique has at least $k$ vertices satisfies $\tau(G)<(1-c)n$. Is $k_c(n)=\Theta_c(n)$ for every such $c$?

## Source or original work

    Erdős Problems 611, second question, attributed to Paul Erdős, Tibor Gallai and Zsolt Tuza. Cinna Davis’s manuscript The order of the clique threshold in Erdős 611 states the linear order as its proposed answer.

## Definitions and assumptions

    Maximality is under inclusion. The comparison means that there are positive real constants $a_c,b_c$ and an integer $N_c$ such that $a_c n\le k_c(n)\le b_c n$ for every $n\ge N_c$. The constants may depend on the fixed $c$.
