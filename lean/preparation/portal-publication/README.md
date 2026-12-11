# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Do all V-toothpick counts lie strictly between their limiting quadratic bounds?

## Original statement

    Let \(a(n)\) be the total number of V-toothpicks after \(n\) rounds of Cloitre's honeycomb growth, with \(a(0)=0\). Let \(\kappa\) be the density constant in Theorem 24, given equivalently by the absolutely convergent series in Equation 25 specified below. Theorem 32 establishes
    \[
    \liminf_{n\to\infty}\frac{a(n)}{n^2}=\frac{9\kappa}{8},\qquad
    \limsup_{n\to\infty}\frac{a(n)}{n^2}=\frac{3\kappa}{2}.
    \]
    Is it true that for every integer \(n\ge 3\),
    \[
    \frac{9\kappa}{8}<\frac{a(n)}{n^2}<\frac{3\kappa}{2}?
    \]
    Both inequalities must be strict at every such index.

## Source or original work

    Benoît Cloitre, On the V-toothpick sequence, arXiv preprint 2611.23172v1 (2026). Section Nine, page thirty, second sentence of the opening paragraph.

## Definitions and assumptions

    The honeycomb vertices are \(A(x,y)=(0,x,y)\) and \(B(x,y)=(1,x,y)\), with \(x,y\in\mathbb Z\). The neighbors of \(A(x,y)\) are \(B(x,y), B(x-1,y), B(x,y-1)\). The adjacency is undirected.
    
    For a retained domain containing the seed \(A(0,0)\), the seed is born at time zero and every other vertex is initially intact. At each tick, vertices born at the preceding tick send one proposal to each retained neighbor. An intact vertex receiving exactly one proposal is born. An intact vertex receiving two or three proposals is blocked. Born and blocked vertices keep their status forever and ignore later proposals. Only a vertex born at the preceding tick emits.
    
    For the global V-toothpick count, use the whole honeycomb and restrict the seed's own emission to \(B(0,0)\) and \(B(-1,0)\). By Lemma 5, the pieces placed at round \(n\ge1\) are counted by births at time \(n-1\). Thus \(a(n)\) counts all vertices born at times \(0,\ldots,n-1\). The Lean definition computes this in the finite box \(|x|,|y|\le n\), which contains every vertex reached within those times because a lattice step changes either coordinate by at most one.
    
    For the cone of size \(r\ge1\), retain precisely
    \[
    K_r=\{(p,x,y):p\in\{0,1\},\ x,y\in\mathbb Z,\ x,y\ge0,\ 2x+y+p<r\}.
    \]
    Run the ordinary growth rule on this cone, with the seed emitting to every retained neighbor. Write \(C_r(z)\) for its birth polynomial, whose coefficient at \(z^t\) counts births at time \(t\), and set \(C_0=0\). Put \(c_r=C_r(1)\), the total number of vertices ever born in the cone. In a finite domain with \(N\) vertices a birth time is at most \(N-1\), as explained in Remark 4, so the Lean definition counts all vertices born by time \(\#K_r\).
    
    Equation 25 gives the exact density constant
    \[
    \kappa=\frac56-\frac16\sum_{k=1}^{\infty}\frac{c_{2^k}-c_{2^k-1}}{4^k}.
    \]
    The series converges absolutely by the estimates in the proof of Theorem 25 and Appendix A. Its subtraction and division are real-valued. The Lean target uses this series, reindexed from zero.
