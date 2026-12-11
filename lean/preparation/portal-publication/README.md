# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Signature independence of Adinkra invariant factors

## Original statement

    Fix a finite Adinkra's underlying edge-colored graph $G=(V,E)$. For any two totally odd signatures $\mu,\nu$ on $G$, do the signed Laplacians $L_\mu$ and $L_\nu$ have the same invariant factors over $\mathbb Z$, with multiplicity?
    
    Equivalently, in a common vertex order, are there square integer matrices $U,W$ indexed by $V$ with $\det U,\det W\in\{-1,1\}$ and $U L_\mu W=L_\nu$?

## Source or original work

    Kevin Iga, Caroline Klivans, Jordan Kostiuk, and Chi Ho Yuen, Eigenvalues and Critical Groups of Adinkras, first arXiv version, February 2022. Section Eight, Independence of Signatures, Conjecture One, printed page thirty.

## Definitions and assumptions

    The underlying graph $G$ is finite, nonempty, simple and bipartite. It has $N\ge 1$ edge colors, with exactly one edge of each color at every vertex. The subgraph formed by any two distinct colors is a disjoint union of four-cycles. An integer height function $h$ satisfies $|h(v)-h(w)|=1$ for every edge $vw$. The graph may be disconnected.
    
    A signature assigns a sign in $\{-1,1\}$ to each undirected edge. It is totally odd if the product of the four edge signs on each bicolor cycle is $-1$. The two signatures vary independently subject to this condition.
    
    For a signature $\sigma$, the signed adjacency matrix $A_\sigma$ has entry $\sigma(vw)$ at adjacent vertices and zero elsewhere. The signed Laplacian is $L_\sigma=NI-A_\sigma$. The invariant factors are the full nonnegative diagonal entries of its Smith normal form over $\mathbb Z$, including entries equal to one or zero.
