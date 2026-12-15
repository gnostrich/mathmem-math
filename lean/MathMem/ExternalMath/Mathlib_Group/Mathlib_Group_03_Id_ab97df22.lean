/-
  MathMem Formal Archive — ExternalMath / Mathlib_Group
  Theorem:      gat_Mathlib_Group_n3_3_9703
  Properties:   multi-hop / helper
  Operators:    inv, mul, one (3 distinct)
  Proof depth:  7 inlined steps (7 direct, 2 lemma hop(s))
  Verifier:     Lean (version 4.28.0, x86_64-unknown-linux-gnu, commit 7e01a1bf5c70fc6167d49c345d3bf80596e9a79b, Release) (standalone, complete kernel proof)
  Source wave:  Wave 27
-/
axiom S_S : Type
axiom op_inv : (∀ (x0 : S_S), S_S)
axiom op_mul : (∀ (x0 : S_S), (∀ (x1 : S_S), S_S))
axiom op_one : S_S
axiom law_0 : (∀ (x0 : S_S), (@Eq S_S (op_mul (op_inv x0) x0) op_one))
theorem gat_Mathlib_Group_n4_1_9606 : (∀ (x0 : S_S), (∀ (x1 : S_S), (@Eq S_S (op_mul op_one (op_inv (op_mul (op_inv op_one) op_one))) (op_mul op_one (op_inv op_one))))) := (fun (x0 : S_S) => (fun (x1 : S_S) => (@congrArg S_S S_S (op_inv (op_mul (op_inv op_one) op_one)) (op_inv op_one) (op_mul op_one) (@congrArg S_S S_S (op_mul (op_inv op_one) op_one) op_one op_inv (law_0 op_one)))))
theorem gat_Mathlib_Group_imp2_2_9303 : (∀ (x0 : S_S), (∀ (x1 : S_S), (∀ (x2 : (@Eq S_S (op_mul x0 x1) (op_mul x1 x0))), (@Eq S_S (op_inv (op_mul x1 x0)) (op_inv (op_mul x0 x1)))))) := (fun (x0 : S_S) => (fun (x1 : S_S) => (fun (x2 : (@Eq S_S (op_mul x0 x1) (op_mul x1 x0))) => (@congrArg S_S S_S (op_mul x1 x0) (op_mul x0 x1) op_inv (@Eq.symm S_S (op_mul x0 x1) (op_mul x1 x0) x2)))))
theorem gat_Mathlib_Group_n2_0_9303 : (∀ (x0 : S_S), (@Eq S_S (op_inv op_one) (op_inv (op_mul (op_inv x0) x0)))) := (fun (x0 : S_S) => (@congrArg S_S S_S op_one (op_mul (op_inv x0) x0) op_inv (@Eq.symm S_S (op_mul (op_inv x0) x0) op_one (law_0 x0))))
theorem gat_Mathlib_Group_imp2_5_9303 : (∀ (x0 : S_S), (∀ (x1 : (@Eq S_S (op_inv x0) x0)), (@Eq S_S (op_inv x0) (op_inv (op_inv x0))))) := (fun (x0 : S_S) => (fun (x1 : (@Eq S_S (op_inv x0) x0)) => (@congrArg S_S S_S x0 (op_inv x0) op_inv (@Eq.symm S_S (op_inv x0) x0 x1))))
theorem gat_Mathlib_Group_n2_1_9303 : (∀ (x0 : S_S), (@Eq S_S op_one (op_mul (op_inv (op_mul (op_inv x0) x0)) (op_mul (op_inv x0) x0)))) := (fun (x0 : S_S) => (@Eq.symm S_S (op_mul (op_inv (op_mul (op_inv x0) x0)) (op_mul (op_inv x0) x0)) op_one (law_0 (op_mul (op_inv x0) x0))))
theorem gat_Mathlib_Group_n2_1_9403 : (∀ (x0 : S_S), (∀ (x1 : S_S), (@Eq S_S (op_inv (op_mul (op_inv (op_mul x1 op_one)) (op_mul x1 op_one))) (op_inv op_one)))) := (fun (x0 : S_S) => (fun (x1 : S_S) => (@congrArg S_S S_S (op_mul (op_inv (op_mul x1 op_one)) (op_mul x1 op_one)) op_one op_inv (law_0 (op_mul x1 op_one)))))
theorem gat_Mathlib_Group_imp2_2_9403 : (∀ (x0 : S_S), (∀ (x1 : (@Eq S_S (op_inv x0) x0)), (@Eq S_S (op_inv x0) (op_inv (op_inv x0))))) := (fun (x0 : S_S) => (fun (x1 : (@Eq S_S (op_inv x0) x0)) => (@congrArg S_S S_S x0 (op_inv x0) op_inv (@Eq.symm S_S (op_inv x0) x0 x1))))
theorem gat_Mathlib_Group_n2_4_9403 : (∀ (x0 : S_S), (@Eq S_S op_one (op_mul (op_inv (op_inv op_one)) (op_inv op_one)))) := (fun (x0 : S_S) => (@Eq.symm S_S (op_mul (op_inv (op_inv op_one)) (op_inv op_one)) op_one (law_0 (op_inv op_one))))
theorem gat_Mathlib_Group_n2_1_9402 : (∀ (x0 : S_S), (∀ (x1 : S_S), (@Eq S_S (op_mul x1 op_one) (op_mul x1 (op_mul (op_inv x0) x0))))) := (fun (x0 : S_S) => (fun (x1 : S_S) => (@congrArg S_S S_S op_one (op_mul (op_inv x0) x0) (op_mul x1) (@Eq.symm S_S (op_mul (op_inv x0) x0) op_one (law_0 x0)))))
theorem gat_Mathlib_Group_n2_0_9403 : (∀ (x0 : S_S), (∀ (x1 : S_S), (@Eq S_S (op_mul (op_mul (op_inv (op_inv op_one)) (op_inv op_one)) op_one) (op_mul (op_mul (op_inv (op_inv op_one)) (op_inv op_one)) (op_mul (op_inv x0) x0))))) := (fun (x0 : S_S) => (fun (x1 : S_S) => (gat_Mathlib_Group_n2_1_9402 x0 (op_mul (op_inv (op_inv op_one)) (op_inv op_one)))))
theorem gat_Mathlib_Group_n2_3_9402 : (∀ (x0 : S_S), (@Eq S_S op_one (op_mul (op_inv (op_mul (op_inv x0) x0)) (op_mul (op_inv x0) x0)))) := (fun (x0 : S_S) => (@Eq.symm S_S (op_mul (op_inv (op_mul (op_inv x0) x0)) (op_mul (op_inv x0) x0)) op_one (law_0 (op_mul (op_inv x0) x0))))
theorem gat_Mathlib_Group_imp2_2_9402 : (∀ (x0 : S_S), (∀ (x1 : (@Eq S_S (op_inv (op_inv x0)) (op_inv x0))), (∀ (x2 : S_S), (@Eq S_S (op_mul x2 (op_inv x0)) (op_mul x2 (op_inv (op_inv x0))))))) := (fun (x0 : S_S) => (fun (x1 : (@Eq S_S (op_inv (op_inv x0)) (op_inv x0))) => (fun (x2 : S_S) => (@congrArg S_S S_S (op_inv x0) (op_inv (op_inv x0)) (op_mul x2) (@Eq.symm S_S (op_inv (op_inv x0)) (op_inv x0) x1)))))
theorem gat_Mathlib_Group_n2_0_9402 : (∀ (x0 : S_S), (@Eq S_S (op_inv op_one) (op_inv (op_mul (op_inv x0) x0)))) := (fun (x0 : S_S) => (@congrArg S_S S_S op_one (op_mul (op_inv x0) x0) op_inv (@Eq.symm S_S (op_mul (op_inv x0) x0) op_one (law_0 x0))))
@[reducible] noncomputable def inv_Mathlib_Group_0 (x : S_S) : S_S := op_inv (op_inv x)

theorem gat_Mathlib_Group_n3_3_9703 : (∀ (x0 : S_S), (@Eq S_S (inv_Mathlib_Group_0 op_one) (inv_Mathlib_Group_0 (op_mul (op_inv op_one) (op_mul (op_inv op_one) op_one))))) :=
  (fun (x0 : S_S) => (@congrArg S_S S_S op_one (op_mul (op_inv op_one) (op_mul (op_inv op_one) op_one)) inv_Mathlib_Group_0 (@Eq.symm S_S (op_mul (op_inv op_one) (op_mul (op_inv op_one) op_one)) op_one (@Eq.trans S_S (op_mul (op_inv op_one) (op_mul (op_inv op_one) op_one)) (op_mul (op_inv op_one) op_one) op_one (@Eq.symm S_S (op_mul (op_inv op_one) op_one) (op_mul (op_inv op_one) (op_mul (op_inv op_one) op_one)) (gat_Mathlib_Group_n2_1_9402 op_one (op_inv op_one))) (law_0 op_one)))))
