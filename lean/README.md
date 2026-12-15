# Lean 4 Standalone Proofs

Every `.lean` file in `lean/MathMem/` is **completely self-contained** (no Mathlib build or external package required) and type-checks directly under `Lean (version 4.28.0, x86_64-unknown-linux-gnu, commit 7e01a1bf5c70fc6167d49c345d3bf80596e9a79b, Release)` with `0 sorry` and `0 admit`.

## Directory Layout (Priority Order)

1. `MathMem/OpenProblems/` — 28 theorems across 8 Track A theories (subfactors, finite-depth commuting squares, overlap quivers, planar/reflection algebras).
2. `MathMem/ExternalMath/` — 15 theorems across 9 theories deterministically ingested from `github.com/openai/math` and Mathlib4.
3. `MathMem/SelfAlgebra/` — 3 theorems on `OrganismWiringAlgebra` (the equational wiring calculus governing MathMem's own neural rewrites).
4. `MathMem/GeneralAlgebra/` — 40 top Pareto-nondominated theorems across 23 named algebraic & categorical theories.

## Verification

Run the standalone check script from the repository root:

```bash
./verify_all.sh
```

Or check any single file directly:

```bash
lean lean/MathMem/OpenProblems/FiniteDepthCommutingSquare/<file>.lean
```

Machine-readable metadata for every file is indexed in [`catalog.json`](catalog.json).
