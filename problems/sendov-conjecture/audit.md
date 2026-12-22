# Lean 4 Verification Audit — Sendov's Conjecture

| Field | Value |
| :--- | :--- |
| **Verification Status** | **Verified (Lean 4)** |
| **Verified By** | Rajath Gadagkar (Google Colab + Google Drive Pipeline) |
| **Verification Timestamp (UTC)** | `2026-12-22T08:25:52Z` |
| **Lean 4 Toolchain** | `leanprover/lean4:v4.34.0-rc1` |
| **Mathlib Cache Exit Code** | `0` |
| **Source Commit SHA** | `1ddea92d89f951a0a7cbbffa6c267cf7e6640b1d` |
| **`lake build` Exit Code** | `0` |
| **Headline Theorem** | `Sendov.sendov` |
| **`#print axioms` Output** | `[propext, Classical.choice, Quot.sound]` *(zero `sorryAx`)* |
| **Archived Bundle (Google Drive)** | `lean-bundles/sendov-conjecture-1ddea92.tar.zst` (`0.41 MB`) |
| **Bundle SHA-256** | `eda3379eb904f432f4ceee68afad7e5556781e91994d341550292096f3d6357d` |
| **Full Log (Google Drive)** | `verification-logs/sendov-conjecture-20261222T082552Z.log` |

---

## Axiom Audit Output

```lean
import Sendov
#print axioms Sendov.sendov
-- 'Sendov.sendov' depends on axioms: [propext, Classical.choice, Quot.sound]
```

## Audit Notes
- Full end-to-end compilation of `Sendov.sendov` passed with exit code `0`.
- `#print axioms Sendov.sendov` confirms zero reliance on `sorryAx` or custom axioms—strictly Lean's three standard foundational axioms.
