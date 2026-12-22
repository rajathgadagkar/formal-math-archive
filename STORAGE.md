# External Storage & Google Drive Archive Policy

To keep this Git repository lightweight, fast to clone, and easy to build in CI, **Git stores only text source files**:
- Markdown dossiers (`problems/*/README.md`)
- Metadata (`catalog/problems.json`, `problems/*/metadata.json`)
- Lean 4 source files (`FormalMathArchive/**/*.lean`)
- Verification scripts and GitHub Actions workflows

## What Belongs in the Google Drive Companion Archive?

The maintainer maintains a dedicated **Google Drive Archive (5 TB)** for large companion artifacts that do not belong in Git:

1. **Full Preprints & Monographs (PDF)** — Multi-hundred-page papers (e.g., 166-page Navier–Stokes manuscripts, 896-page BSD manuscripts, historical monographs).
2. **Massive Proof Snapshots & Export Bundles** — Multi-million-line Lean 4 proof archives, kernel export files, and compressed `.tar.zst` bundles.
3. **Precompiled `.olean` Caches & Build Artifacts** — Archived verification snapshots for reproducibility across Lean 4 toolchain versions.
4. **Computational Witnesses & Datasets** — Large polynomial counterexamples, SAT solver certificates, or tensor decomposition tables.

## How to Link External Assets

When linking a Google Drive artifact from a problem's `README.md` or `metadata.json`:

1. Record the **filename**, **size**, **SHA-256 checksum**, and **read-only share URL** in the dossier's `External Artifacts` table.
2. Never commit binary `.pdf`, `.zip`, `.tar.gz`, `.zst`, or `.olean` files to Git (these are blocked by `.gitignore`).
3. Ensure every archived Lean proof bundle includes the exact `lean-toolchain` version and `#print axioms` verification log so anyone can independently reproduce the check.

## Cloud Verification (Zero Local Disk Footprint)

All Lean 4 compilation and axiom verification for this repository runs automatically in **GitHub Actions** (`.github/workflows/lean-verify.yml`) using precompiled Mathlib caches (`lake exe cache get`), requiring zero local disk space for contributors or maintainers working on storage-constrained machines.
