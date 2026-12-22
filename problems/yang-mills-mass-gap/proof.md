# Proof Exposition — Yang–Mills Existence and Mass Gap (Open)

**Problem (Jaffe–Witten, 2000):** For any compact simple gauge group $G$, construct a non-trivial quantum Yang–Mills theory on $\mathbb{R}^4$ satisfying the Wightman / Osterwalder–Schrader axioms with strictly positive mass gap $\Delta > 0$:

```math
\mathrm{spec}(H) \subseteq \{0\} \cup [\Delta, \infty).
```

## 1. Classical Formulation & Asymptotic Freedom

Given a $\mathfrak{g}$-valued gauge connection $A_\mu$ with curvature $F_{\mu\nu} = \partial_\mu A_\nu - \partial_\nu A_\mu + [A_\mu, A_\nu]$, the Euclidean Yang–Mills action is $S_{\mathrm{YM}}[A] = \frac{1}{4g^2} \int_{\mathbb{R}^4} \mathrm{Tr}(F_{\mu\nu} F^{\mu\nu}) \, d^4x$. By Gross–Wilczek–Politzer (1973), the one-loop beta function is negative ($\beta(g) = -b_0 g^3 < 0$), proving **asymptotic freedom** at short distances while generating a strong-coupling infrared scale $\Lambda_{\mathrm{YM}} > 0$.

## 2. Status

While Wilson's lattice gauge theory (1974) and Balaban's ultraviolet stability program provide rigorous finite-volume control, taking the infinite-volume continuum limit on $\mathbb{R}^4$ with a proved mass gap remains **open**.
