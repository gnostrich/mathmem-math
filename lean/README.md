# Lean 4 Standalone Proofs

Every `.lean` file in `lean/MathMem/` is **completely self-contained** (no Mathlib build or external package required) and type-checks directly under `Lean (version 4.28.0, x86_64-unknown-linux-gnu, commit 7e01a1bf5c70fc6167d49c345d3bf80596e9a79b, Release)` with `0 sorry` and `0 admit`.

## Directory Layout (Priority Order)

1. `MathMem/OpenProblems/` — 28 theorems across 8 Track A theories (subfactors, finite-depth commuting squares, overlap quivers, planar/reflection algebras).
2. `MathMem/ExternalMath/` — 26 theorems across 18 theories deterministically ingested from `github.com/openai/math`, Paradigma Flywheel, and Mathlib4.
3. `MathMem/SelfAlgebra/` — 4 theorems on `OrganismWiringAlgebra` (the equational wiring calculus governing MathMem's own neural rewrites).
4. `MathMem/GeneralAlgebra/` — 40 top Pareto-nondominated theorems across 23 named algebraic & categorical theories.

## Verification

```bash
./verify_all.sh
```

Machine-readable metadata for every file is indexed in [`catalog.json`](catalog.json).
