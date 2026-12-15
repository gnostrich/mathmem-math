/-
  MathMem Formal Archive — ExternalMath / Mathlib_Group
  Theorem:      gat_Mathlib_Group_n2_0_9403
  Properties:   multi-hop / helper
  Operators:    inv, mul, one (3 distinct)
  Proof depth:  8 inlined steps (3 direct, 1 lemma hop(s))
  Verifier:     Lean (version 4.28.0, x86_64-unknown-linux-gnu, commit 7e01a1bf5c70fc6167d49c345d3bf80596e9a79b, Release) (standalone, complete kernel proof)
  Source wave:  Wave 24
-/
axiom S_S : Type
axiom op_inv : (∀ (x0 : S_S), S_S)
axiom op_mul : (∀ (x0 : S_S), (∀ (x1 : S_S), S_S))
axiom op_one : S_S
axiom law_0 : (∀ (x0 : S_S), (@Eq S_S (op_mul (op_inv x0) x0) op_one))
theorem gat_Mathlib_Group_n2_3_9402 : (∀ (x0 : S_S), (@Eq S_S op_one (op_mul (op_inv (op_mul (op_inv x0) x0)) (op_mul (op_inv x0) x0)))) := (fun (x0 : S_S) => (@Eq.symm S_S (op_mul (op_inv (op_mul (op_inv x0) x0)) (op_mul (op_inv x0) x0)) op_one (law_0 (op_mul (op_inv x0) x0))))
theorem gat_Mathlib_Group_imp2_2_9402 : (∀ (x0 : S_S), (∀ (x1 : (@Eq S_S (op_inv (op_inv x0)) (op_inv x0))), (∀ (x2 : S_S), (@Eq S_S (op_mul x2 (op_inv x0)) (op_mul x2 (op_inv (op_inv x0))))))) := (fun (x0 : S_S) => (fun (x1 : (@Eq S_S (op_inv (op_inv x0)) (op_inv x0))) => (fun (x2 : S_S) => (@congrArg S_S S_S (op_inv x0) (op_inv (op_inv x0)) (op_mul x2) (@Eq.symm S_S (op_inv (op_inv x0)) (op_inv x0) x1)))))
theorem gat_Mathlib_Group_n2_0_9402 : (∀ (x0 : S_S), (@Eq S_S (op_inv op_one) (op_inv (op_mul (op_inv x0) x0)))) := (fun (x0 : S_S) => (@congrArg S_S S_S op_one (op_mul (op_inv x0) x0) op_inv (@Eq.symm S_S (op_mul (op_inv x0) x0) op_one (law_0 x0))))
theorem gat_Mathlib_Group_n2_1_9402 : (∀ (x0 : S_S), (∀ (x1 : S_S), (@Eq S_S (op_mul x1 op_one) (op_mul x1 (op_mul (op_inv x0) x0))))) := (fun (x0 : S_S) => (fun (x1 : S_S) => (@congrArg S_S S_S op_one (op_mul (op_inv x0) x0) (op_mul x1) (@Eq.symm S_S (op_mul (op_inv x0) x0) op_one (law_0 x0)))))

theorem gat_Mathlib_Group_n2_0_9403 : (∀ (x0 : S_S), (∀ (x1 : S_S), (@Eq S_S (op_mul (op_mul (op_inv (op_inv op_one)) (op_inv op_one)) op_one) (op_mul (op_mul (op_inv (op_inv op_one)) (op_inv op_one)) (op_mul (op_inv x0) x0))))) :=
  (fun (x0 : S_S) => (fun (x1 : S_S) => (gat_Mathlib_Group_n2_1_9402 x0 (op_mul (op_inv (op_inv op_one)) (op_inv op_one)))))
