# Cubical Agda (`--cubical --safe`) Proofs

Every `.agda` file under `agda/MathMem/` is compiled deterministically from the matching Lean 4 CIC proof term and independently type-checked with **`agda --cubical --safe`** (`0` postulates, `0` holes, depending only on the self-contained [`MathMem/Prelude.agda`](MathMem/Prelude.agda)).

Currently **85 / 85** exported theorems carry standalone verified Cubical Agda certificates.

```bash
agda --cubical --safe -i agda agda/MathMem/OpenProblems/<Theory>/<File>.agda
```
