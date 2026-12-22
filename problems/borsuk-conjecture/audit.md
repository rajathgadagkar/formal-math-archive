# Lean 4 Verification Audit — Discrete Borsuk Conjecture 3 Counterexample

| Field | Value |
| :--- | :--- |
| **Verification Status** | **Verified (Lean 4)** *(Discrete Borsuk Conjecture 3 Counterexample)* |
| **Verified By** | Rajath Gadagkar (Google Colab + Google Drive Pipeline) |
| **Verification Timestamp (UTC)** | `2026-12-22T09:22:41Z` |
| **Lean 4 Toolchain** | `leanprover/lean4:v4.30.0` |
| **Mathlib Cache Exit Code** | `0` |
| **Source Commit SHA** | `c03d9915394e6e4906f1447680ed62eda0a023b7` |
| **Subdirectory** | `problems/p3-moonshot/borsuk/lean` |
| **`lake build` Exit Code** | `0` (`8483 jobs` completed successfully) |
| **`sorry` / `admit` in `Borsuk/`** | `0` *(verified sorry-free in `Borsuk/` and `scripts/CheckAxioms.lean`)* |
| **Archived Bundle (Google Drive)** | `lean-bundles/borsuk-discrete-conj3-c03d991.tar.zst` (`15.86 MB`) |
| **Bundle SHA-256** | `c84cad07aea09bb4c5dab5e63c36810dec8685646bbcfebce02f3c2319690a4a` |
| **Full Log (Google Drive)** | `verification-logs/borsuk-discrete-conj3-20261222T092241Z.log` |

---

## Build Transcript Excerpt

```text
✔ [8475/8483] Built Borsuk.Smoke (124s)
✔ [8476/8483] Built Borsuk.Defs (124s)
✔ [8477/8483] Built Borsuk.Unimodular (16s)
✔ [8478/8483] Built Borsuk.SegmentGcd (18s)
✔ [8479/8483] Built Borsuk.WitnessA (5.6s)
✔ [8480/8483] Built Borsuk.HullSeven (7.7s)
✔ [8481/8483] Built Borsuk.Main (5.4s)
✔ [8482/8483] Built Borsuk (5.5s)
Build completed successfully (8483 jobs).
```

## Audit Notes
- All 8 project modules (`Smoke`, `Defs`, `Unimodular`, `SegmentGcd`, `WitnessA`, `HullSeven`, `Main`, `Borsuk`) compiled cleanly with zero errors and zero `sorry` placeholders.
- Verifies the explicit 4-point counterexample $S_A = \{(0,0), (1,0), (0,1), (3,5)\}$ with $|\operatorname{conv}(S_A) \cap \mathbb{Z}^2| = 7$ and $\beta_{\mathbb{Z}}(S_A) = 4 = 2^2$.
