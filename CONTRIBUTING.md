# Contributing to Formal Math Archive

Thank you for your interest in contributing to **Formal Math Archive**! This project is an open, community-friendly library of landmark problems and proofs across mathematics, computer science, physics, and the mathematical sciences—combining historical context, clear human-readable proofs, and machine-checked **Lean 4** formalizations.

The project is maintained by **Rajath Gadagkar**, and contributions of all kinds are welcome: new problem entries, historical essays, human-readable proof expositions, Lean 4 formalizations, axiom audits, and status updates.

---

## Ways to Contribute

1. **Add a New Problem Dossier** — Create a folder under `problems/<slug>/` with `README.md` and `metadata.json`, and register it in `catalog/problems.json`.
2. **Write or Improve Human-Readable Proofs** — Expand explanations, intuition, proof sketches, or complete step-by-step proofs in Markdown with clear LaTeX notation.
3. **Submit or Extend Lean 4 Formalizations** — Add or strengthen Lean 4 definitions, lemmas, and complete proofs under `FormalMathArchive/Problems/<ProblemName>.lean`.
4. **Verify & Audit Proofs** — Run independent Lean 4 kernel checks, verify `#print axioms` output, eliminate `sorry` placeholders, or port large external proofs.
5. **Update Problem Statuses** — Keep the catalog accurate as new proofs, counterexamples, peer reviews, or formalizations emerge.

---

## Verification Standards

A proof is only marked **`Verified (Lean 4)`** in this archive when it meets **all** of the following criteria:

1. **Zero `sorry` / `admit`:** Every theorem in the claimed proof compiles cleanly under `lake build` with no `sorry` or `admit`.
2. **Standard Axioms Only:** `#print axioms <TheoremName>` reports only Lean's three standard foundational axioms:
   - `propext`
   - `Classical.choice`
   - `Quot.sound`
3. **Statement Fidelity:** The formalized Lean 4 statement faithfully matches the standard mathematical statement of the problem (no vacuous hypotheses, degenerate edge cases, or hidden assumptions).
4. **CI Passing:** The GitHub Actions workflow (`Lean 4 Verification & Catalog Audit`) passes cleanly on the pull request.

If a Lean file formalizes the **problem statement** and **verified foundational lemmas** without yet containing the full multi-module proof, its Lean status must be listed as `Statement & Lemmas` or `In Progress`, never `Verified (Lean 4)`.

---

## Repository Structure

```text
formal-math-archive/
├── README.md                          # Master dashboard and live status tracker
├── catalog/problems.json              # Machine-readable catalog of all tracked problems
├── problems/<slug>/
│   ├── README.md                      # Dossier: history, explanation, human proof, Lean notes
│   └── metadata.json                  # Structured metadata for the problem
├── FormalMathArchive.lean             # Root Lean 4 library module
├── FormalMathArchive/Problems/        # Lean 4 modules compiled by CI
└── scripts/update_readme_stats.py     # Catalog validator & README stats sync script
```

---

## Pull Request Workflow

1. **Fork** the repository and create a descriptive branch (e.g., `dossier/collatz-conjecture` or `lean/cap-set-slice-rank`).
2. **Make your changes** following the folder structure above.
3. **Run the catalog validator** locally:
   ```bash
   python3 scripts/update_readme_stats.py --check
   ```
4. **Test Lean 4 changes** (either locally with `lake build` if you have Lean 4 installed, or by opening a draft PR to let GitHub Actions compile and verify your `.lean` files in the cloud).
5. **Open a Pull Request** using the PR template and link any relevant issues or papers.

---

## Large Assets & External Storage

Please **do not commit** large PDFs, multi-hundred-megabyte proof dumps, `.olean` caches, or datasets directly to Git. See [STORAGE.md](STORAGE.md) for how large companion archives are linked via Google Drive with SHA-256 checksums.

---

## License

By contributing to this repository, you agree that your contributions will be licensed under the **Apache License 2.0** (see [LICENSE](LICENSE)).
