# Proof Exposition — The Poincaré Conjecture

**Theorem (Perelman, 2002–2003):** Every simply connected, closed 3-manifold $M^3$ is homeomorphic to the 3-sphere $S^3$.

## Proof Architecture (Hamilton–Perelman Ricci Flow with Surgery)

1. **Ricci Flow (Hamilton, 1982):** Evolve an initial Riemannian metric $g(0)$ on $M^3$ by $\partial_t g = -2\mathrm{Ric}(g)$.
2. **Perelman's $\mathcal{W}$-Entropy & No Local Collapsing:** The entropy functional $\mathcal{W}(g, f, \tau)$ is monotonically non-decreasing along Ricci flow, guaranteeing a uniform lower bound on local volume ratios and ruling out collapsed singularity models.
3. **Canonical Neighborhoods & Surgery:** High-curvature regions near a finite-time singularity are modeled on $\varepsilon$-necks ($S^2 \times I$), $\varepsilon$-caps, or spherical quotients. Performing surgical excision along $S^2$ cross-sections and capping with $3$-balls continues the flow with discrete surgery times.
4. **Finite-Time Extinction:** Because $\pi_1(M^3) = 1$, a min-max 2-sphere area argument forces the entire manifold to become extinct in finite time, proving $M^3$ is a connected sum of spherical pieces and hence $M^3 \cong S^3$. $\blacksquare$
