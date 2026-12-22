# Proof Exposition — Navier–Stokes Existence and Smoothness

**Equations (3D Incompressible Navier–Stokes):**

```math
\partial_t u + (u \cdot \nabla) u = -\nabla p + \nu \Delta u + f, \qquad \nabla \cdot u = 0.
```

## 1. Complete Proof of Scaling Invariance & 3D Energy Supercriticality

For any $\lambda > 0$, define $u_\lambda(x, t) = \lambda u(\lambda x, \lambda^2 t)$ and $p_\lambda(x, t) = \lambda^2 p(\lambda x, \lambda^2 t)$. By the chain rule, every term in the unforced Navier–Stokes equation scales by $\lambda^3$ and $\nabla \cdot u_\lambda = \lambda^2 (\nabla \cdot u) = 0$. Changing variables $y = \lambda x$ ($dy = \lambda^d dx$) gives the kinetic-energy scaling law:

```math
\|u_\lambda(\cdot, t)\|_{L^2(\mathbb{R}^d)}^2 = \int_{\mathbb{R}^d} \lambda^2 |u(\lambda x, \lambda^2 t)|^2 \, dx = \lambda^{2 - d} \|u(\cdot, \lambda^2 t)\|_{L^2(\mathbb{R}^d)}^2.
```

Thus $d = 2$ is **energy-critical** ($2 - 2 = 0$, enabling Ladyzhenskaya's 1959 global regularity proof), while $d = 3$ is **energy-supercritical** ($2 - 3 = -1 < 0$, machine-checked in `FormalMathArchive.Problems.NavierStokes`).

## 2. September 2026 Claimed Singularity

In September 2026, a 166-page manuscript and partial Lean 4 formalization claimed a finite-time blow-up for smooth forced 3D incompressible flow; official Clay Institute and community peer review remain ongoing.
