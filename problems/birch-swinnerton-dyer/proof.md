# Proof Exposition — Birch and Swinnerton-Dyer Conjecture

**Conjecture (Birch & Swinnerton-Dyer, 1965):** For every elliptic curve $E / \mathbb{Q}$, the algebraic rank of $E(\mathbb{Q})$ equals the analytic rank $\mathrm{ord}_{s=1} L(E, s)$:

```math
r_{\mathrm{alg}}(E) = r_{\mathrm{an}}(E).
```

## 1. Established Milestones ($r_{\mathrm{an}} \in \{0, 1\}$)

1. **Modularity (Wiles; Breuil–Conrad–Diamond–Taylor, 2001):** Every elliptic curve $E / \mathbb{Q}$ is modular, so $L(E, s)$ admits analytic continuation to all of $\mathbb{C}$ and satisfies a functional equation relating $s$ and $2 - s$.
2. **Gross–Zagier Formula (1986):** Relates the derivative $L'(E, 1)$ to the canonical Néron–Tate height of a Heegner point $P_K \in E(K)$.
3. **Kolyvagin's Euler System (1989):** Proves that whenever a Heegner point has infinite order (or $L(E, 1) \neq 0$), the Mordell–Weil rank matches the analytic rank ($r_{\mathrm{alg}} = r_{\mathrm{an}} \in \{0, 1\}$) and $\mathrm{Sha}(E)$ is finite.

## 2. December 2026 Claimed Proof of the Rank Part

In December 2026, an 896-page manuscript and companion Lean 4 repository claimed a proof of $r_{\mathrm{alg}}(E) = r_{\mathrm{an}}(E)$ for all elliptic curves over $\mathbb{Q}$. Independent mechanical verification and full community peer review are ongoing; the refined leading-coefficient formula remains open.
