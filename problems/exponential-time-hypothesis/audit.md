# Lean 4 Verification Audit — Exponential Time Hypothesis (ETH)

| Field | Value |
| :--- | :--- |
| **Repo Lean 4 Status** | `Statement & Lemmas` |
| **Repo CI Module** | `FormalMathArchive.Problems.ExponentialTimeHypothesis` |
| **Repo Lean 4 Toolchain** | `leanprover/lean4:v4.37.1` |
| **Repo CI `lake build`** | **Passing** (zero `sorry` / `admit`, standard axioms only) |
| **Full External Proof Audit** | *Pending independent Colab + Google Drive verification* |

---

## Scope of Current Verification
- The repository module `FormalMathArchive.Problems.ExponentialTimeHypothesis` compiles cleanly in GitHub Actions CI with zero unproven placeholders.
- Once a complete end-to-end external Lean 4 proof (where one exists) is independently compiled and audited in `scripts/lean4_proof_verifier.ipynb`, this file will record the exact commit SHA, `#print axioms` output, and Google Drive bundle SHA-256 checksum.
