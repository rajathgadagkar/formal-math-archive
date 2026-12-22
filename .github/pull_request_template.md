## Summary
<!-- Briefly describe what this PR adds or updates -->

## Problem(s) Affected
<!-- List problem slugs, e.g., riemann-hypothesis, cap-set-problem -->

## Checklist
- [ ] `catalog/problems.json` is updated and valid (`python3 scripts/update_readme_stats.py --check`)
- [ ] Problem dossier (`problems/<slug>/README.md`) includes clear history, explanation, and proof details
- [ ] Any Lean 4 code compiles cleanly under `lake build`
- [ ] Any proof marked `Verified (Lean 4)` has zero `sorry` and uses only standard axioms (`propext`, `Classical.choice`, `Quot.sound`)
- [ ] No large binary/PDF/cache files are committed (see `STORAGE.md`)
