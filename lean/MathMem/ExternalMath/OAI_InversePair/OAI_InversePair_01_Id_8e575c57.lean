/-
  MathMem Formal Archive — ExternalMath / OAI_InversePair
  Theorem:      gat_OAI_InversePair_n8_0_10628
  Properties:   equational identity
  Operators:    mul, one (2 distinct)
  Proof depth:  8 inlined steps (8 direct, 0 lemma hop(s))
  Verifier:     Lean (version 4.28.0, x86_64-unknown-linux-gnu, commit 7e01a1bf5c70fc6167d49c345d3bf80596e9a79b, Release) (standalone, complete kernel proof)
  Source wave:  Wave 36
-/
axiom S_S : Type
axiom op_mul : (∀ (x0 : S_S), (∀ (x1 : S_S), S_S))
axiom op_one : S_S
axiom law_0 : (∀ (x0 : S_S), (∀ (x1 : S_S), (@Eq S_S (op_mul x0 x1) op_one)))
axiom law_1 : (∀ (x0 : S_S), (∀ (x1 : S_S), (@Eq S_S (op_mul x0 x1) op_one)))
theorem gat_OAI_InversePair_n8_0_10627 : (∀ (x0 : S_S), (∀ (x1 : S_S), (∀ (x2 : S_S), (∀ (x3 : S_S), (@Eq S_S op_one (op_mul (op_mul op_one (op_mul op_one (op_mul op_one op_one))) op_one)))))) := (fun (x0 : S_S) => (fun (x1 : S_S) => (fun (x2 : S_S) => (fun (x3 : S_S) => (@Eq.symm S_S (op_mul (op_mul op_one (op_mul op_one (op_mul op_one op_one))) op_one) op_one (law_0 (op_mul op_one (op_mul op_one (op_mul op_one op_one))) op_one))))))
theorem gat_OAI_InversePair_n8_0_7026 : (∀ (x0 : S_S), (∀ (x1 : S_S), (∀ (x2 : S_S), (∀ (x3 : S_S), (∀ (x4 : S_S), (@Eq S_S (op_mul (op_mul x3 x4) (op_mul op_one op_one)) (op_mul (op_mul x3 x4) op_one))))))) := (fun (x0 : S_S) => (fun (x1 : S_S) => (fun (x2 : S_S) => (fun (x3 : S_S) => (fun (x4 : S_S) => (@congrArg S_S S_S (op_mul op_one op_one) op_one (op_mul (op_mul x3 x4)) (law_0 op_one op_one)))))))
theorem gat_OAI_InversePair_n8_0_7024 : (∀ (x0 : S_S), (∀ (x1 : S_S), (∀ (x2 : S_S), (∀ (x3 : S_S), (∀ (x4 : S_S), (@Eq S_S (op_mul x4 (op_mul op_one (op_mul op_one op_one))) (op_mul x4 op_one))))))) := (fun (x0 : S_S) => (fun (x1 : S_S) => (fun (x2 : S_S) => (fun (x3 : S_S) => (fun (x4 : S_S) => (@congrArg S_S S_S (op_mul op_one (op_mul op_one op_one)) op_one (op_mul x4) (law_0 op_one (op_mul op_one op_one))))))))
theorem gat_OAI_InversePair_n8_1_10372 : (∀ (x0 : S_S), (∀ (x1 : S_S), (@Eq S_S op_one (op_mul op_one (op_mul (op_mul x0 (op_mul x0 (op_mul x0 x1))) op_one))))) := (fun (x0 : S_S) => (fun (x1 : S_S) => (@Eq.symm S_S (op_mul op_one (op_mul (op_mul x0 (op_mul x0 (op_mul x0 x1))) op_one)) op_one (law_0 op_one (op_mul (op_mul x0 (op_mul x0 (op_mul x0 x1))) op_one)))))
theorem gat_OAI_InversePair_n8_0_10372 : (∀ (x0 : S_S), (∀ (x1 : S_S), (∀ (x2 : S_S), (∀ (x3 : S_S), (@Eq S_S op_one (op_mul x3 (op_mul op_one (op_mul op_one (op_mul op_one (op_mul op_one op_one)))))))))) := (fun (x0 : S_S) => (fun (x1 : S_S) => (fun (x2 : S_S) => (fun (x3 : S_S) => (@Eq.symm S_S (op_mul x3 (op_mul op_one (op_mul op_one (op_mul op_one (op_mul op_one op_one))))) op_one (law_0 x3 (op_mul op_one (op_mul op_one (op_mul op_one (op_mul op_one op_one))))))))))
theorem gat_OAI_InversePair_imp8_2_10372 : (∀ (x0 : S_S), (∀ (x1 : S_S), (∀ (x2 : (@Eq S_S (op_mul x0 x1) (op_mul x1 x0))), (∀ (x3 : S_S), (∀ (x4 : S_S), (∀ (x5 : S_S), (@Eq S_S (op_mul x5 (op_mul x4 (op_mul x3 (op_mul x0 x1)))) (op_mul x5 op_one)))))))) := (fun (x0 : S_S) => (fun (x1 : S_S) => (fun (x2 : (@Eq S_S (op_mul x0 x1) (op_mul x1 x0))) => (fun (x3 : S_S) => (fun (x4 : S_S) => (fun (x5 : S_S) => (@congrArg S_S S_S (op_mul x4 (op_mul x3 (op_mul x0 x1))) op_one (op_mul x5) (law_0 x4 (op_mul x3 (op_mul x0 x1))))))))))
theorem gat_OAI_InversePair_w25_1 : (∀ (x0 : S_S), (∀ (x1 : S_S), (@Eq S_S op_one (op_mul x0 (op_mul x0 (op_mul x0 x1)))))) := (fun (x0 : S_S) => (fun (x1 : S_S) => (@Eq.symm S_S (op_mul x0 (op_mul x0 (op_mul x0 x1))) op_one (law_0 x0 (op_mul x0 (op_mul x0 x1))))))
theorem gat_OAI_InversePair_w25_0 : (∀ (x0 : S_S), (∀ (x1 : S_S), (@Eq S_S (op_mul x0 (op_mul x0 x1)) op_one))) := (fun (x0 : S_S) => (fun (x1 : S_S) => (law_0 x0 (op_mul x0 x1))))

theorem gat_OAI_InversePair_n8_0_10628 : (∀ (x0 : S_S), (∀ (x1 : S_S), (∀ (x2 : S_S), (∀ (x3 : S_S), (∀ (x4 : S_S), (@Eq S_S (op_mul op_one op_one) (op_mul op_one (op_mul op_one (op_mul op_one op_one))))))))) :=
  (fun (x0 : S_S) => (fun (x1 : S_S) => (fun (x2 : S_S) => (fun (x3 : S_S) => (fun (x4 : S_S) => (@congrArg S_S S_S op_one (op_mul op_one (op_mul op_one op_one)) (op_mul op_one) (@Eq.symm S_S (op_mul op_one (op_mul op_one op_one)) op_one (law_0 op_one (op_mul op_one op_one)))))))))
