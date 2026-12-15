/-
  MathMem Formal Archive — ExternalMath / Mathlib_MulZeroClass
  Theorem:      gat_Mathlib_MulZeroClass_w25_1
  Properties:   equational identity
  Operators:    mul, zero (2 distinct)
  Proof depth:  3 inlined steps (3 direct, 0 lemma hop(s))
  Verifier:     Lean (version 4.28.0, x86_64-unknown-linux-gnu, commit 7e01a1bf5c70fc6167d49c345d3bf80596e9a79b, Release) (standalone, complete kernel proof)
  Source wave:  Wave 25
-/
axiom S_S : Type
axiom op_mul : (∀ (x0 : S_S), (∀ (x1 : S_S), S_S))
axiom op_zero : S_S
axiom law_0 : (∀ (x0 : S_S), (@Eq S_S (op_mul op_zero x0) op_zero))
axiom law_1 : (∀ (x0 : S_S), (@Eq S_S (op_mul x0 op_zero) op_zero))

theorem gat_Mathlib_MulZeroClass_w25_1 : (∀ (x0 : S_S), (@Eq S_S op_zero (op_mul (op_mul op_zero (op_mul op_zero x0)) op_zero))) :=
  (fun (x0 : S_S) => (@Eq.symm S_S (op_mul (op_mul op_zero (op_mul op_zero x0)) op_zero) op_zero (law_1 (op_mul op_zero (op_mul op_zero x0)))))
