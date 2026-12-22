# Navier–Stokes Existence and Smoothness

| Field | Value |
| :--- | :--- |
| **Domain** | Mathematical Physics / Partial Differential Equations |
| **Year Posed** | 2000 (Clay Mathematics Institute; equations 1822–1845) |
| **Mathematical Status** | **Claimed (Under Review)** *(Forced 3D blow-up claimed Sep 2026; Clay Institute review pending)* |
| **Repo Lean 4 Status** | `Statement & Lemmas` *(Partial external Lean 4 formalizations under review)* |
| **Lean Module** | [`FormalMathArchive.Problems.NavierStokes`](../../FormalMathArchive/Problems/NavierStokes.lean) |
| **Artifacts** | [Proof (`proof.md`)](proof.md) · [LaTeX (`proof.tex`)](proof.tex) · [Audit (`audit.md`)](audit.md) · [PDF (Drive)](https://drive.google.com/file/d/1KqldMSfPYaw657kFLEbMgfPzjjmtC7RH/view) |

---

## 1. Statement of the Problem

The motion of a 3D incompressible viscous fluid with velocity field $u(x, t) \in \mathbb{R}^3$, scalar pressure $p(x, t) \in \mathbb{R}$, kinematic viscosity $\nu > 0$, and external force $f(x, t)$ is governed by the **Navier–Stokes equations**:

```math
\frac{\partial u}{\partial t} + (u \cdot \nabla) u = -\nabla p + \nu \Delta u + f, \qquad \nabla \cdot u = 0.
```

> **Millennium Problem (Fefferman, 2000):** Either prove that for any smooth, divergence-free, rapidly decaying initial velocity $u_0$ on $\mathbb{R}^3$ (with $f = 0$), a smooth, globally defined finite-energy solution exists for all $t \ge 0$; **or** exhibit a smooth initial velocity $u_0$ (and/or smooth force $f$, depending on the exact problem variant) for which no smooth global solution exists (finite-time blow-up).

---

## 2. Historical Timeline

- **1934 — Jean Leray:** Proved global existence of finite-energy **weak** solutions in 3D (uniqueness and smoothness remain unknown for general weak solutions).
- **1959 — Olga Ladyzhenskaya:** Proved global existence and uniqueness of smooth solutions in **2D**.
- **1982 — Caffarelli, Kohn, & Nirenberg:** Proved the 1D parabolic Hausdorff measure of any singular set in 3D is zero.
- **2016 — Terence Tao:** Constructed a finite-time blow-up for an *averaged* 3D Navier–Stokes equation, demonstrating a "supercriticality barrier" against purely energy-based regularity proofs.
- **September 2026 — Claimed Finite-Time Singularity:** OpenAI released a 166-page manuscript and partial Lean 4 formalization claiming a finite-time blow-up for a smooth 3D incompressible fluid with a smooth external force, alongside complementary human advances (Buckmaster, Alpöge) in fluid blow-up regimes. Official Clay Mathematics Institute status remains active pending thorough traditional peer review.

---

## 3. Scaling Supercriticality (Verified in This Repo)

If $(u(x, t), p(x, t))$ solves the unforced Navier–Stokes equations, then for any $\lambda > 0$, the rescaled pair

```math
u_\lambda(x, t) = \lambda u(\lambda x, \lambda^2 t), \qquad p_\lambda(x, t) = \lambda^2 p(\lambda x, \lambda^2 t)
```

is also a solution. In spatial dimension $d$, the kinetic energy $\|u_\lambda(\cdot, t)\|_{L^2(\mathbb{R}^d)}^2$ scales by $\lambda^{2 - d}$:
- $d = 2$ (**critical**): $\lambda^{2 - 2} = \lambda^0 = 1$ (energy controls small scales!).
- $d = 3$ (**supercritical**): $\lambda^{2 - 3} = \lambda^{-1} \to 0$ as $\lambda \to \infty$ (zooming into a singularity shrinks the energy, so energy conservation alone cannot prevent blow-up).

---

## 4. Lean 4 Formalization in This Repository

See [`FormalMathArchive/Problems/NavierStokes.lean`](../../FormalMathArchive/Problems/NavierStokes.lean).

Currently verified in CI (no unproven placeholders):
- Exact scaling-exponent model (`energyScalingExponent d := 2 - d`).
- `dim2_is_energy_critical` (`2 - 2 = 0`) and `dim3_is_energy_supercritical` (`2 - 3 = -1 < 0`).
- `incompressible_scaling_preserves_div_zero`: Abstract verification that rescaling preserves the divergence-free condition.
