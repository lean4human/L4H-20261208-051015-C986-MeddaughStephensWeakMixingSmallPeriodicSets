# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Meddaugh–Stephens Question 5.6 on Weak Mixing and Neighborhood Shadowing Without Dense Small Periodic Sets

## Original statement

    Does there exist a nonempty compact metric space $(X,d)$, a continuous map $f:X\to X$, and an integer $N>1$ such that $(X,f)$ is weakly mixing, has neighborhood $N$-shadowing, and lacks dense small periodic sets?
    
    Weak mixing means that $f\times f$ is topologically transitive. For any nonempty open $U,V\subseteq X\times X$, there is an $n\ge 0$ with $(f\times f)^n(U)\cap V\ne\varnothing$.
    
    Neighborhood $N$-shadowing means that for every $\varepsilon>0$ there is a $\delta>0$ such that every sequence $(x_i)_{i\ge 0}$ in $X$ with $d(f(x_i),x_{i+1})<\delta$ for all $i\ge 0$ admits a single nonempty finite set $A\subseteq X$ with $|A|\le N$ and $\operatorname{diam}(A)<\varepsilon$ for which
    $$
    \inf_{a\in A} d\bigl(x_i,f^i(a)\bigr)<\varepsilon
    \qquad\text{for every } i\ge 0.
    $$
    
    Dense small periodic sets means that every nonempty open $U\subseteq X$ contains a nonempty compact set $B$ with $f^p(B)=B$ for some integer $p\ge 1$.
    

## Source or original work

    Jonathan Meddaugh and Elyssa Stephens, Shadowing with small diameter sets of bounded cardinality, arXiv:2509.04312v1 [math.DS], 4 September 2025. DOI 10.48550/arXiv.2509.04312. Section 5, Question 5.6. Definition 2.1 and the definition preceding Proposition 4.3.

## Definitions and assumptions

    Pseudo-orbits run over all nonnegative integers. The bound $N$ is fixed for the system, and the diameter bound applies to the initial tracing set. Section 4's printed density definition omits nonemptiness for the open set and the compact periodic set. Here both are explicitly nonempty, as used in the proof of Proposition 4.3 when the authors choose a point from a periodic set inside an open ball.
    
