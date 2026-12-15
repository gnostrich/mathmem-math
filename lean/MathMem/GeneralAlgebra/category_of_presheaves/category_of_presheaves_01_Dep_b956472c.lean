/-
  MathMem Formal Archive — GeneralAlgebra / category_of_presheaves
  Theorem:      gat_MathMem_category_of_presheaves_n4_0_9812
  Properties:   dependent-type transport, multi-hop / helper
  Operators:    y, yev, yinv (3 distinct)
  Proof depth:  10 inlined steps (4 direct, 1 lemma hop(s))
  Verifier:     Lean (version 4.28.0, x86_64-unknown-linux-gnu, commit 7e01a1bf5c70fc6167d49c345d3bf80596e9a79b, Release) (standalone, complete kernel proof)
  Source wave:  Wave 29
-/
axiom S_Ob : Type
axiom S_Hom : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), Type))
axiom S_C0 : Type
axiom S_CM : (∀ (x0 : S_C0), (∀ (x1 : S_C0), Type))
axiom S_El : (∀ (x0 : S_Ob), (∀ (x1 : S_C0), Type))
axiom op_id : (∀ (x0 : S_Ob), (S_Hom x0 x0))
axiom op_compose : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : S_Ob), (∀ (x3 : (S_Hom x0 x1)), (∀ (x4 : (S_Hom x1 x2)), (S_Hom x0 x2))))))
axiom op_idC : (∀ (x0 : S_C0), (S_CM x0 x0))
axiom op_compC : (∀ (x0 : S_C0), (∀ (x1 : S_C0), (∀ (x2 : S_C0), (∀ (x3 : (S_CM x0 x1)), (∀ (x4 : (S_CM x1 x2)), (S_CM x0 x2))))))
axiom op_y : (∀ (x0 : S_C0), S_Ob)
axiom op_Yf : (∀ (x0 : S_C0), (∀ (x1 : S_C0), (∀ (x2 : (S_CM x0 x1)), (S_Hom (op_y x0) (op_y x1)))))
axiom op_term : S_Ob
axiom op_bang : (∀ (x0 : S_Ob), (S_Hom x0 op_term))
axiom op_prod : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), S_Ob))
axiom op_pr1 : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (S_Hom (op_prod x0 x1) x0)))
axiom op_pr2 : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (S_Hom (op_prod x0 x1) x1)))
axiom op_pair : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : S_Ob), (∀ (x3 : (S_Hom x0 x1)), (∀ (x4 : (S_Hom x0 x2)), (S_Hom x0 (op_prod x1 x2)))))))
axiom op_yev : (∀ (x0 : S_Ob), (∀ (x1 : S_C0), (∀ (x2 : (S_Hom (op_y x1) x0)), (S_El x0 x1))))
axiom op_yinv : (∀ (x0 : S_Ob), (∀ (x1 : S_C0), (∀ (x2 : (S_El x0 x1)), (S_Hom (op_y x1) x0))))
axiom law_2 : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : S_Ob), (∀ (x3 : S_Ob), (∀ (x4 : (S_Hom x0 x1)), (∀ (x5 : (S_Hom x1 x2)), (∀ (x6 : (S_Hom x2 x3)), (@Eq (S_Hom x0 x3) (op_compose x0 x2 x3 (op_compose x0 x1 x2 x4 x5) x6) (op_compose x0 x1 x3 x4 (op_compose x1 x2 x3 x5 x6))))))))))
axiom law_4 : (∀ (x0 : S_Ob), (∀ (x1 : (S_Hom x0 op_term)), (@Eq (S_Hom x0 op_term) x1 (op_bang x0))))
axiom law_8 : (∀ (x0 : S_C0), (∀ (x1 : S_C0), (∀ (x2 : S_C0), (∀ (x3 : (S_CM x0 x1)), (∀ (x4 : (S_CM x1 x2)), (@Eq (S_Hom (op_y x0) (op_y x2)) (op_Yf x0 x2 (op_compC x0 x1 x2 x3 x4)) (op_compose (op_y x0) (op_y x1) (op_y x2) (op_Yf x0 x1 x3) (op_Yf x1 x2 x4))))))))
axiom law_9 : (∀ (x0 : S_Ob), (∀ (x1 : S_C0), (∀ (x2 : (S_El x0 x1)), (@Eq (S_El x0 x1) (op_yev x0 x1 (op_yinv x0 x1 x2)) x2))))
theorem gat_MathMem_category_of_presheaves_n2_1_7102 : (∀ (x0 : S_Ob), (∀ (x1 : S_C0), (∀ (x2 : (S_El x0 x1)), (@Eq (S_Hom (op_y x1) x0) (op_yinv x0 x1 x2) (op_yinv x0 x1 (op_yev x0 x1 (op_yinv x0 x1 x2))))))) := (fun (x0 : S_Ob) => (fun (x1 : S_C0) => (fun (x2 : (S_El x0 x1)) => (@congrArg (S_El x0 x1) (S_Hom (op_y x1) x0) x2 (op_yev x0 x1 (op_yinv x0 x1 x2)) (op_yinv x0 x1) (@Eq.symm (S_El x0 x1) (op_yev x0 x1 (op_yinv x0 x1 x2)) x2 (law_9 x0 x1 x2))))))
theorem gat_MathMem_category_of_presheaves_n5_0_9811 : (∀ (x0 : S_Ob), (∀ (x1 : S_C0), (∀ (x2 : (S_El x0 x1)), (@Eq (S_Hom (op_y x1) x0) (op_yinv x0 x1 x2) (op_yinv x0 x1 (op_yev x0 x1 (op_yinv x0 x1 x2))))))) := (fun (x0 : S_Ob) => (fun (x1 : S_C0) => (fun (x2 : (S_El x0 x1)) => (gat_MathMem_category_of_presheaves_n2_1_7102 x0 x1 x2))))
theorem gat_MathMem_category_of_presheaves_imp5_2_9607 : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : (@Eq S_Ob (op_prod x0 x1) (op_prod x1 x0))), (∀ (x3 : S_Ob), (∀ (x4 : S_Ob), (∀ (x5 : S_Ob), (@Eq S_Ob (op_prod x5 (op_prod x4 (op_prod x3 (op_prod x0 x1)))) (op_prod x5 (op_prod x4 (op_prod x3 (op_prod x1 x0))))))))))) := (fun (x0 : S_Ob) => (fun (x1 : S_Ob) => (fun (x2 : (@Eq S_Ob (op_prod x0 x1) (op_prod x1 x0))) => (fun (x3 : S_Ob) => (fun (x4 : S_Ob) => (fun (x5 : S_Ob) => (@congrArg S_Ob S_Ob (op_prod x4 (op_prod x3 (op_prod x0 x1))) (op_prod x4 (op_prod x3 (op_prod x1 x0))) (op_prod x5) (@congrArg S_Ob S_Ob (op_prod x3 (op_prod x0 x1)) (op_prod x3 (op_prod x1 x0)) (op_prod x4) (@congrArg S_Ob S_Ob (op_prod x0 x1) (op_prod x1 x0) (op_prod x3) x2)))))))))
theorem gat_MathMem_category_of_presheaves_n3_0_9607 : (∀ (x0 : S_Ob), (∀ (x1 : S_C0), (∀ (x2 : (S_El x0 x1)), (@Eq (S_El x0 x1) (op_yev x0 x1 (op_yinv x0 x1 (op_yev x0 x1 (op_yinv x0 x1 x2)))) x2)))) := (fun (x0 : S_Ob) => (fun (x1 : S_C0) => (fun (x2 : (S_El x0 x1)) => (@Eq.subst (S_El x0 x1) (@Eq (S_El x0 x1) (op_yev x0 x1 (op_yinv x0 x1 (op_yev x0 x1 (op_yinv x0 x1 x2))))) (op_yev x0 x1 (op_yinv x0 x1 x2)) x2 (law_9 x0 x1 x2) (law_9 x0 x1 (op_yev x0 x1 (op_yinv x0 x1 x2)))))))
theorem gat_MathMem_category_of_presheaves_n2_0_9501 : (∀ (x0 : S_Ob), (∀ (x1 : S_C0), (∀ (x2 : (S_El x0 x1)), (@Eq (S_El x0 x1) x2 (op_yev x0 x1 (op_yinv x0 x1 (op_yev x0 x1 (op_yinv x0 x1 x2)))))))) := (fun (x0 : S_Ob) => (fun (x1 : S_C0) => (fun (x2 : (S_El x0 x1)) => (@Eq.symm (S_El x0 x1) (op_yev x0 x1 (op_yinv x0 x1 (op_yev x0 x1 (op_yinv x0 x1 x2)))) x2 (@Eq.subst (S_El x0 x1) (@Eq (S_El x0 x1) (op_yev x0 x1 (op_yinv x0 x1 (op_yev x0 x1 (op_yinv x0 x1 x2))))) (op_yev x0 x1 (op_yinv x0 x1 x2)) x2 (law_9 x0 x1 x2) (law_9 x0 x1 (op_yev x0 x1 (op_yinv x0 x1 x2))))))))

theorem gat_MathMem_category_of_presheaves_n4_0_9812 : (∀ (x0 : S_Ob), (∀ (x1 : S_C0), (∀ (x2 : (S_El x0 x1)), (@Eq (S_Hom (op_y x1) x0) (op_yinv x0 x1 x2) (op_yinv x0 x1 (op_yev x0 x1 (op_yinv x0 x1 x2))))))) :=
  (fun (x0 : S_Ob) => (fun (x1 : S_C0) => (fun (x2 : (S_El x0 x1)) => (gat_MathMem_category_of_presheaves_n2_1_7102 x0 x1 x2))))
