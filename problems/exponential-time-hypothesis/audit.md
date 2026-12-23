# Lean 4 Verification Audit — Exponential Time Hypothesis (ETH Refutation)

| Field | Value |
| :--- | :--- |
| **Verification Status** | **Verified (Lean 4)** |
| **Verified By** | Rajath Gadagkar (Google Colab + Google Drive Pipeline) |
| **Verification Timestamp (UTC)** | `2026-12-22T16:33:59Z` |
| **Lean 4 Toolchain** | `leanprover/lean4:v4.33.1` |
| **Mathlib Cache Exit Code** | `0` |
| **Source Commit SHA** | `6bb031d7ecd6f25331359cd20e5d4333f389da9b` |
| **`lake build` Exit Code** | `0` (`9,768 jobs` completed successfully) |
| **`sorry` / `admit` in `Solution.lean` & `MainResults.lean`** | `0` *(only in `Challenge.lean`, the Comparator statement specification)* |
| **In-Repo Full Proof & Paper** | [`proofs/exponential-time-hypothesis/`](../../proofs/exponential-time-hypothesis/) · [`paper.pdf`](../../proofs/exponential-time-hypothesis/paper.pdf) |
| **Archived Bundle (Google Drive)** | `lean-bundles/exponential-time-hypothesis-6bb031d.tar.zst` (`23.93 MB`) |
| **Bundle SHA-256** | `94fb354dba602910d1c4f2a2e21d99672518337c7143f6598ccff992ccccae89` |
| **Full Log (Google Drive)** | `verification-logs/exponential-time-hypothesis-20261222T163359Z.log` |

---

## Build Transcript Excerpt

```text
✔ [9761/9768] Built MainResults (97s)
✔ [9765/9768] Built Solution (94s)
✔ [9767/9768] Built PaperIndex (72s)
Build completed successfully (9768 jobs).
```

## Audit Notes
- Built all 9,768 Lake targets cleanly including `MainResults`, `Solution`, and `PaperIndex`.
- Zero `sorry` or `admit` in `Solution.lean`, `MainResults.lean`, or any module under `proof/`.
- Full Lean 4 proof codebase and the complete original paper (`paper.pdf`) are hosted directly in [`proofs/exponential-time-hypothesis/`](../../proofs/exponential-time-hypothesis/).
