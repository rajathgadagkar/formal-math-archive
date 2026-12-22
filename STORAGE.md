# External Storage & Google Drive Archive Policy

To keep this Git repository lightweight, fast to clone, and easy to build in CI, **Git stores only text source files**:
- Markdown dossiers (`problems/*/README.md`)
- Metadata (`catalog/problems.json`, `problems/*/metadata.json`)
- Lean 4 source files (`FormalMathArchive/**/*.lean`)
- Verification scripts and GitHub Actions workflows

## Companion Google Drive Archive (5 TB)

The maintainer hosts a dedicated **Google Drive Archive** for large companion artifacts that do not belong in Git:

| Folder | Purpose | Google Drive Link |
| :--- | :--- | :--- |
| **`formal-math-archive/`** *(root)* | Top-level archive directory | [Open Folder](https://drive.google.com/drive/folders/179yGy_-nh83bXBH1BDbGUqz1VMpZB5fv) |
| **`papers/`** | Full preprints, monographs, and PDF manuscripts | [Open Folder](https://drive.google.com/drive/folders/1vf5L9vO9lnH2GbAWf30PZsgFdjwtPnwq) |
| **`lean-bundles/`** | Multi-million-line Lean 4 proof exports & `.tar.zst` bundles | [Open Folder](https://drive.google.com/drive/folders/1hJZztsnf6FJmJlVGUDB4lI2l1fME06k-) |
| **`verification-logs/`** | Independent kernel replay & `#print axioms` audit transcripts | [Open Folder](https://drive.google.com/drive/folders/1fj8lV5s02m4pCoKY73N2q2xdQ4Zyp2Uy) |
| **`datasets/`** | Polynomial counterexamples, SAT certificates, & tensor tables | [Open Folder](https://drive.google.com/drive/folders/1a0EPF7qUHHSr9V-DYSUYyjBPewOiJBaa) |
| **`lean4_proof_verifier.ipynb`** | Google Colab Lean 4 verification & archiving notebook | [Open in Colab](https://colab.research.google.com/drive/1xt4wtXdAT0alN-kS1VFudWCV9lZm3SzN) |

*(Note: Folders are private to the maintainer by default; individual verified artifacts are shared read-only as they are audited and linked from problem dossiers.)*

## How to Link External Assets

When linking a Google Drive artifact from a problem's `README.md` or `metadata.json`:

1. Record the **filename**, **size**, **SHA-256 checksum**, and **read-only share URL** in the dossier's `External Artifacts` table.
2. Never commit binary `.pdf`, `.zip`, `.tar.gz`, `.zst`, or `.olean` files to Git (these are blocked by `.gitignore`).
3. Ensure every archived Lean proof bundle includes the exact `lean-toolchain` version and `#print axioms` verification log so anyone can independently reproduce the check.

## Cloud Verification (Zero Local Disk Footprint)

All Lean 4 compilation and verification for this repository runs automatically in **GitHub Actions** (`.github/workflows/lean-verify.yml`), requiring zero local disk space for contributors or maintainers working on storage-constrained machines.
