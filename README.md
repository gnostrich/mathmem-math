# MathMem Formal Archive

This repository contains curated, machine-discovered formal theorems with **standalone Lean 4 (`0 sorry`)** and **Cubical Agda (`--cubical --safe`)** proofs produced by [MathMem](https://rohanb1995--mathmem-live-feed-web.us-east.modal.run/).

Rather than dumping all 20,521 verified lemmas from MathMem's internal search library, this archive exports a high-signal, priority-ordered subset selected by a deterministic, parameter-free structural filter and independently re-checked with `Lean (version 4.28.0, x86_64-unknown-linux-gnu, commit 7e01a1bf5c70fc6167d49c345d3bf80596e9a79b, Release)` and `Agda version 2.6.3`.

## Navigating the archive

- See [`CONTENTS.md`](CONTENTS.md) for the complete index of all **98 verified `.lean` files** and **98 Cubical Agda (`--safe`) certificates** in priority order.
- See [`lean/README.md`](lean/README.md), [`agda/README.md`](agda/README.md), and [`lean/catalog.json`](lean/catalog.json) for standalone verification instructions and machine-readable metadata.
- See [`history.md`](history.md) for release history across discovery waves.
- Interactive proof DAG mirror on [Paradigma Flywheel](https://flywheel.paradigma.inc/node/b10635b7-50f4-4fb3-a25d-2592009be1fd).
- Live discovery map, benchmarks, and public problem submission live at [MathMem Live](https://rohanb1995--mathmem-live-feed-web.us-east.modal.run/).

## Priority families

| Priority | Folder | Theories | Exported Proofs | Scope |
| --- | --- | ---: | ---: | --- |
| 1 | [`lean/MathMem/OpenProblems/`](lean/MathMem/OpenProblems) | 8 | 28 | Subfactors, finite-depth commuting squares, overlap quivers, planar & reflection algebras |
| 2 | [`lean/MathMem/ExternalMath/`](lean/MathMem/ExternalMath) | 18 | 26 | Structures deterministically parsed from `github.com/openai/math`, Paradigma Flywheel, Mathlib4, and public intake |
| 3 | [`lean/MathMem/SelfAlgebra/`](lean/MathMem/SelfAlgebra) | 1 | 4 | Equational wiring-diagram identities (`id`, `seq`, `par`, `loop`) governing organism rewrites |
| 4 | [`lean/MathMem/GeneralAlgebra/`](lean/MathMem/GeneralAlgebra) | 23 | 40 | Top Pareto-nondominated theorems across named algebraic & higher-categorical theories |
| **Total** | **`lean/MathMem/` + `agda/MathMem/`** | **50** | **98 Lean / 98 Agda** | **100% standalone Lean 4 (`0 sorry`) + Cubical Agda (`--safe`)** |

## Natural selection filter (zero magic weights)

Every file in this repository passed four deterministic structural checks implemented in [`scripts/export_from_mathmem.py`](scripts/export_from_mathmem.py):

1. **Dual standalone verification:** Every `.lean` file compiles independently under `Lean (version 4.28.0, x86_64-unknown-linux-gnu, commit 7e01a1bf5c70fc6167d49c345d3bf80596e9a79b, Release)` (`0 sorry`, `0 admit`), and every `.agda` certificate compiles independently under `agda --cubical --safe` (`0` postulates, `0` holes).
2. **Non-degeneracy:** Single-operator unary-nesting padding (e.g., `f(f(f(x))) = ...`) and 1-step verbatim axiom echoes are rejected.
3. **Structural diversity:** Theorems must relate `>= 2` distinct operators or exhibit dependent-type transport across indexed sorts (with multi-step derivations permitted on minimal external signatures).
4. **Per-theory Pareto frontier:** Within each theory, only theorems nondominated along `(logical richness [∀/→, dependent transport, lemma chaining], distinct operators, lemma hop depth, inlined proof steps)` are exported.

## How these proofs were produced

MathMem pairs a kiloparameter self-assembling neural piece-graph (`~2.6K–14K` active parameters) with a minimal Calculus of Inductive Constructions (CIC) proof search loop and standalone formal verifiers (Lean 4 and Cubical Agda `--safe`). Candidate conjectures are proposed symbolically from theory axioms and ranked by the neural organism; a read-only activation coordinate map over frozen open-weight models locates under-explored neighborhoods without writing proofs or conjectures.

Note on scope: theorems under `OpenProblems/` are verified equational and conditional identities inside finite-depth commuting-square and related algebraic formulations—they are incremental formal building blocks, **not** a claim to have solved Nicoară's open finite-depth intersection problem.

## Verify locally

With Lean 4.28.0 and Agda 2.6+ installed (no Mathlib or external Agda packages required):

```bash
./verify_all.sh
```

## License

Released under the [MIT License](LICENSE).
