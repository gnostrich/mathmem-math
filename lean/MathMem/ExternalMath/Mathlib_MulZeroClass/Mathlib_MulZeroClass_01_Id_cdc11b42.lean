/-
  MathMem Formal Archive — ExternalMath / Mathlib_MulZeroClass
  Theorem:      gat_Mathlib_MulZeroClass_n8_1_10627
  Properties:   equational identity
  Operators:    mul, zero (2 distinct)
  Proof depth:  5 inlined steps (5 direct, 0 lemma hop(s))
  Verifier:     Lean (version 4.28.0, x86_64-unknown-linux-gnu, commit 7e01a1bf5c70fc6167d49c345d3bf80596e9a79b, Release) (standalone, complete kernel proof)
  Source wave:  Wave 36
-/
axiom S_S : Type
axiom op_mul : (∀ (x0 : S_S), (∀ (x1 : S_S), S_S))
axiom op_zero : S_S
axiom law_0 : (∀ (x0 : S_S), (@Eq S_S (op_mul op_zero x0) op_zero))
axiom law_1 : (∀ (x0 : S_S), (@Eq S_S (op_mul x0 op_zero) op_zero))
theorem gat_Mathlib_MulZeroClass_n6_0_10527 : (∀ (x0 : S_S), (∀ (x1 : S_S), (@Eq S_S (op_mul (op_mul (op_mul op_zero op_zero) (op_mul op_zero (op_mul op_zero op_zero))) op_zero) op_zero))) := (fun (x0 : S_S) => (fun (x1 : S_S) => (law_1 (op_mul (op_mul op_zero op_zero) (op_mul op_zero (op_mul op_zero op_zero))))))
theorem gat_Mathlib_MulZeroClass_n8_1_10372 : (∀ (x0 : S_S), (∀ (x1 : S_S), (@Eq S_S (op_mul op_zero op_zero) (op_mul op_zero (op_mul op_zero op_zero))))) := (fun (x0 : S_S) => (fun (x1 : S_S) => (@congrArg S_S S_S op_zero (op_mul op_zero op_zero) (op_mul op_zero) (@Eq.symm S_S (op_mul op_zero op_zero) op_zero (law_0 op_zero)))))
theorem gat_Mathlib_MulZeroClass_n8_0_10372 : (∀ (x0 : S_S), (∀ (x1 : S_S), (@Eq S_S (op_mul (op_mul op_zero op_zero) (op_mul (op_mul op_zero op_zero) op_zero)) (op_mul (op_mul op_zero op_zero) op_zero)))) := (fun (x0 : S_S) => (fun (x1 : S_S) => (@congrArg S_S S_S (op_mul (op_mul op_zero op_zero) op_zero) op_zero (op_mul (op_mul op_zero op_zero)) (law_1 (op_mul op_zero op_zero)))))
theorem gat_Mathlib_MulZeroClass_n8_0_10322 : (∀ (x0 : S_S), (∀ (x1 : S_S), (∀ (x2 : S_S), (@Eq S_S (op_mul (op_mul x2 op_zero) op_zero) (op_mul (op_mul x2 op_zero) (op_mul (op_mul op_zero op_zero) op_zero)))))) := (fun (x0 : S_S) => (fun (x1 : S_S) => (fun (x2 : S_S) => (@congrArg S_S S_S op_zero (op_mul (op_mul op_zero op_zero) op_zero) (op_mul (op_mul x2 op_zero)) (@Eq.symm S_S (op_mul (op_mul op_zero op_zero) op_zero) op_zero (law_1 (op_mul op_zero op_zero)))))))
theorem gat_Mathlib_MulZeroClass_n8_3_10322 : (∀ (x0 : S_S), (∀ (x1 : S_S), (@Eq S_S (op_mul (op_mul op_zero op_zero) (op_mul op_zero op_zero)) (op_mul (op_mul op_zero op_zero) op_zero)))) := (fun (x0 : S_S) => (fun (x1 : S_S) => (@congrArg S_S S_S (op_mul op_zero op_zero) op_zero (op_mul (op_mul op_zero op_zero)) (law_0 op_zero))))
theorem gat_Mathlib_MulZeroClass_imp6_2_10322 : (∀ (x0 : S_S), (∀ (x1 : S_S), (∀ (x2 : (@Eq S_S (op_mul x0 x1) (op_mul x1 x0))), (∀ (x3 : S_S), (∀ (x4 : S_S), (∀ (x5 : S_S), (@Eq S_S (op_mul x5 (op_mul x4 (op_mul x3 (op_mul x1 x0)))) (op_mul x5 (op_mul x4 (op_mul x3 (op_mul x0 x1))))))))))) := (fun (x0 : S_S) => (fun (x1 : S_S) => (fun (x2 : (@Eq S_S (op_mul x0 x1) (op_mul x1 x0))) => (fun (x3 : S_S) => (fun (x4 : S_S) => (fun (x5 : S_S) => (@congrArg S_S S_S (op_mul x4 (op_mul x3 (op_mul x1 x0))) (op_mul x4 (op_mul x3 (op_mul x0 x1))) (op_mul x5) (@congrArg S_S S_S (op_mul x3 (op_mul x1 x0)) (op_mul x3 (op_mul x0 x1)) (op_mul x4) (@congrArg S_S S_S (op_mul x1 x0) (op_mul x0 x1) (op_mul x3) (@Eq.symm S_S (op_mul x0 x1) (op_mul x1 x0) x2))))))))))
theorem gat_Mathlib_MulZeroClass_n8_0_10220 : (∀ (x0 : S_S), (∀ (x1 : S_S), (@Eq S_S (op_mul (op_mul (op_mul op_zero (op_mul x1 op_zero)) op_zero) op_zero) op_zero))) := (fun (x0 : S_S) => (fun (x1 : S_S) => (law_1 (op_mul (op_mul op_zero (op_mul x1 op_zero)) op_zero))))
theorem gat_Mathlib_MulZeroClass_w25_1 : (∀ (x0 : S_S), (@Eq S_S op_zero (op_mul (op_mul op_zero (op_mul op_zero x0)) op_zero))) := (fun (x0 : S_S) => (@Eq.symm S_S (op_mul (op_mul op_zero (op_mul op_zero x0)) op_zero) op_zero (law_1 (op_mul op_zero (op_mul op_zero x0)))))
theorem gat_Mathlib_MulZeroClass_w25_0 : (∀ (x0 : S_S), (@Eq S_S (op_mul op_zero (op_mul x0 op_zero)) op_zero)) := (fun (x0 : S_S) => (law_0 (op_mul x0 op_zero)))

theorem gat_Mathlib_MulZeroClass_n8_1_10627 : (∀ (x0 : S_S), (∀ (x1 : S_S), (∀ (x2 : S_S), (@Eq S_S (op_mul x2 (op_mul op_zero op_zero)) (op_mul x2 op_zero))))) :=
  (fun (x0 : S_S) => (fun (x1 : S_S) => (fun (x2 : S_S) => (@congrArg S_S S_S (op_mul op_zero op_zero) op_zero (op_mul x2) (law_0 op_zero)))))
