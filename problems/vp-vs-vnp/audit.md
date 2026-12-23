# Lean 4 Verification Audit — VP vs VNP ($\mathrm{VP} \neq \mathrm{VNP}$)

| Field | Value |
| :--- | :--- |
| **Verification Status** | **Verified (Lean 4)** |
| **Verified By** | Rajath Gadagkar (Google Colab + Google Drive Pipeline) |
| **Verification Timestamp (UTC)** | `2026-12-22T15:41:29Z` |
| **Lean 4 Toolchain** | `leanprover/lean4:v4.37.0-rc1` |
| **Source Commit SHA** | `a71de8404b1f212991a10c6365677dd611ca79ed` |
| **`lake build` Exit Code** | `0` (`18,946 jobs` completed successfully) |
| **`sorry` / `admit` in `Solution.lean` & `Paper/`** | `0` *(only in `Challenge.lean`, the Comparator statement specification)* |
| **In-Repo Full Proof** | [`proofs/vp-vs-vnp/`](../../proofs/vp-vs-vnp/) |
| **Archived Bundle (Google Drive)** | `lean-bundles/vp-vs-vnp-a71de84.tar.zst` (`1.67 MB`) |
| **Bundle SHA-256** | `13697881dbe4e062d3296f319d8bfab6834c15a5a55b831a2f7a59d4dac69d18` |
| **Full Log (Google Drive)** | `verification-logs/vp-vs-vnp-20261222T154129Z.log` |

---

## Build Transcript Excerpt

```text
✔ [18941/18946] Built Paper (6.9s)
✔ [18944/18946] Built Solution (7.2s)
Build completed successfully (18946 jobs).
```

## Audit Notes
- Built all 18,946 Lake targets cleanly including `Paper` and `Solution`.
- Zero `sorry` or `admit` in `Solution.lean`, `Paper.lean`, `Paper/`, `NS1/`, `Nc/`, or `Ov/`.
- Full Lean 4 proof codebase is mirrored directly in [`proofs/vp-vs-vnp/`](../../proofs/vp-vs-vnp/).
