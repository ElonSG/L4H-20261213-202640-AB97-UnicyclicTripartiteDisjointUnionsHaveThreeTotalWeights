# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Lau’s conjecture on local antimagic total coloring of unicyclic tripartite graphs and their finite disjoint unions

## Original statement

    Prove or disprove the conjunction of the following two assertions from Lau’s conjecture.
    
    1. Every connected unicyclic tripartite graph $G$ satisfies $\chi_{\mathrm{lat}}(G)=3$.
    2. For every nonempty finite index set $I$ and every family $(G_i)_{i\in I}$ of connected unicyclic tripartite graphs, the disjoint union satisfies
       $$\chi_{\mathrm{lat}}\!\left(\bigsqcup_{i\in I}G_i\right)=3.$$

## Source or original work

    Gee-Choon Lau, Cut-and-merge constructions for graphs with small local antimagic total chromatic number, Part Two on graphs with pendant vertices, first arXiv version, 2026. Page thirteen, Conjecture Three dot One, both sentences.

## Definitions and assumptions

    The graphs are finite, simple and loopless. Each graph in the connected class has exactly one cycle and ordinary chromatic number three. For a connected unicyclic graph this means that its unique cycle has odd length. The second assertion covers families with one or more members.
    
    For any graph $H$, a total labeling is a bijection $h\colon V(H)\sqcup E(H)\to\{1,\ldots,|V(H)|+|E(H)|\}$. The weight of a vertex $v$ is
    $$w_h(v)=h(v)+\sum_{\substack{e\in E(H)\\v\in e}}h(e).$$
    The labeling is local antimagic if $w_h(u)\ne w_h(v)$ for every edge $uv$. The number $\chi_{\mathrm{lat}}(H)$ is the minimum of $|\{w_h(v):v\in V(H)\}|$ over these labelings. For a disjoint union, use one labeling on the whole graph.
