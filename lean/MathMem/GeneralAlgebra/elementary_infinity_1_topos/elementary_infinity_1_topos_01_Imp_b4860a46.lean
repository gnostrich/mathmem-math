/-
  MathMem Formal Archive — GeneralAlgebra / elementary_infinity_1_topos
  Theorem:      gat_MathMem_elementary__infinity_1_n1_0_9303
  Properties:   implicational (∀/→), multi-hop / helper
  Operators:    exp, plus, prod (3 distinct)
  Proof depth:  24 inlined steps (8 direct, 2 lemma hop(s))
  Verifier:     Lean (version 4.28.0, x86_64-unknown-linux-gnu, commit 7e01a1bf5c70fc6167d49c345d3bf80596e9a79b, Release) (standalone, complete kernel proof)
  Source wave:  Wave 24
-/
axiom S_Ob : Type
axiom S_Hom : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), Type))
axiom op_id : (∀ (x0 : S_Ob), (S_Hom x0 x0))
axiom op_compose : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : S_Ob), (∀ (x3 : (S_Hom x0 x1)), (∀ (x4 : (S_Hom x1 x2)), (S_Hom x0 x2))))))
axiom op_top : S_Ob
axiom op_bang : (∀ (x0 : S_Ob), (S_Hom x0 op_top))
axiom op_prod : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), S_Ob))
axiom op_p1 : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (S_Hom (op_prod x0 x1) x0)))
axiom op_p2 : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (S_Hom (op_prod x0 x1) x1)))
axiom op_pair : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : S_Ob), (∀ (x3 : (S_Hom x0 x1)), (∀ (x4 : (S_Hom x0 x2)), (S_Hom x0 (op_prod x1 x2)))))))
axiom op_initial : S_Ob
axiom op_absurd : (∀ (x0 : S_Ob), (S_Hom op_initial x0))
axiom op_plus : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), S_Ob))
axiom op_inl : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (S_Hom x0 (op_plus x0 x1))))
axiom op_inr : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (S_Hom x1 (op_plus x0 x1))))
axiom op_case : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : S_Ob), (∀ (x3 : (S_Hom x0 x1)), (∀ (x4 : (S_Hom x2 x1)), (S_Hom (op_plus x0 x2) x1))))))
axiom op_exp : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), S_Ob))
axiom op_ev : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (S_Hom (op_prod (op_exp x0 x1) x0) x1)))
axiom op_Omega : S_Ob
axiom op_truth : (S_Hom op_top op_Omega)
axiom op_chi : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : (S_Hom x0 x1)), (S_Hom x1 op_Omega))))
axiom op_univ : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : (S_Hom x0 x1)), S_Ob)))
axiom op_strict : (∀ (x0 : S_Ob), (∀ (x1 : (S_Hom x0 op_initial)), (S_Hom op_initial x0)))
axiom law_2 : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : S_Ob), (∀ (x3 : S_Ob), (∀ (x4 : (S_Hom x0 x1)), (∀ (x5 : (S_Hom x1 x2)), (∀ (x6 : (S_Hom x2 x3)), (@Eq (S_Hom x0 x3) (op_compose x0 x2 x3 (op_compose x0 x1 x2 x4 x5) x6) (op_compose x0 x1 x3 x4 (op_compose x1 x2 x3 x5 x6))))))))))
axiom law_6 : (∀ (x0 : S_Ob), (∀ (x1 : (S_Hom x0 op_top)), (@Eq (S_Hom x0 op_top) x1 (op_bang x0))))
axiom law_12 : (∀ (x0 : S_Ob), (∀ (x1 : (S_Hom x0 op_initial)), (@Eq (S_Hom op_initial op_initial) (op_compose op_initial x0 op_initial (op_strict x0 x1) x1) (op_id op_initial))))
theorem gat_MathMem_elementary__infinity_1_n2_0_7103 : (∀ (x0 : S_Ob), (∀ (x1 : (S_Hom x0 op_top)), (@Eq (S_Hom op_top op_Omega) (op_chi x0 op_top (op_bang x0)) (op_chi x0 op_top x1)))) := (fun (x0 : S_Ob) => (fun (x1 : (S_Hom x0 op_top)) => (@congrArg (S_Hom x0 op_top) (S_Hom op_top op_Omega) (op_bang x0) x1 (op_chi x0 op_top) (@Eq.symm (S_Hom x0 op_top) x1 (op_bang x0) (law_6 x0 x1)))))
theorem gat_MathMem_elementary__infinity_1_n3_0_10206 : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : (@Eq S_Ob (op_prod x0 x1) (op_prod x1 x0))), (∀ (x3 : S_Ob), (∀ (x4 : S_Ob), (@Eq S_Ob (op_prod x4 (op_plus x3 (op_prod x1 x0))) (op_prod x4 (op_plus x3 (op_prod x0 x1))))))))) := (fun (x0 : S_Ob) => (fun (x1 : S_Ob) => (fun (x2 : (@Eq S_Ob (op_prod x0 x1) (op_prod x1 x0))) => (fun (x3 : S_Ob) => (fun (x4 : S_Ob) => (@congrArg S_Ob S_Ob (op_plus x3 (op_prod x1 x0)) (op_plus x3 (op_prod x0 x1)) (op_prod x4) (@congrArg S_Ob S_Ob (op_prod x1 x0) (op_prod x0 x1) (op_plus x3) (@Eq.symm S_Ob (op_prod x0 x1) (op_prod x1 x0) x2))))))))
theorem xfer_MathMem_elementary__infinity_1_f5984f38 : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : (@Eq S_Ob (op_prod x0 x1) (op_prod x1 x0))), (∀ (x3 : S_Ob), (∀ (x4 : S_Ob), (@Eq S_Ob (op_plus x4 (op_plus x3 (op_prod x0 x1))) (op_plus x4 (op_plus x3 (op_prod x1 x0))))))))) := (fun (x0 : S_Ob) => (fun (x1 : S_Ob) => (fun (x2 : (@Eq S_Ob (op_prod x0 x1) (op_prod x1 x0))) => (fun (x3 : S_Ob) => (fun (x4 : S_Ob) => (@congrArg S_Ob S_Ob (op_plus x3 (op_prod x0 x1)) (op_plus x3 (op_prod x1 x0)) (op_plus x4) (@congrArg S_Ob S_Ob (op_prod x0 x1) (op_prod x1 x0) (op_plus x3) x2)))))))
theorem gat_MathMem_elementary__infinity_1_imp2_2_7301 : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : (@Eq S_Ob (op_prod x0 x1) (op_prod x1 x0))), (∀ (x3 : S_Ob), (@Eq S_Ob (op_plus x3 (op_prod x1 x0)) (op_plus x3 (op_prod x0 x1))))))) := (fun (x0 : S_Ob) => (fun (x1 : S_Ob) => (fun (x2 : (@Eq S_Ob (op_prod x0 x1) (op_prod x1 x0))) => (fun (x3 : S_Ob) => (@congrArg S_Ob S_Ob (op_prod x1 x0) (op_prod x0 x1) (op_plus x3) (@Eq.symm S_Ob (op_prod x0 x1) (op_prod x1 x0) x2))))))
theorem gat_MathMem_elementary__infinity_1_n2_0_7304 : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : (@Eq S_Ob (op_prod x0 x1) (op_prod x1 x0))), (∀ (x3 : S_Ob), (∀ (x4 : S_Ob), (@Eq S_Ob (op_plus x4 (op_plus x3 (op_prod x0 x1))) (op_plus x4 (op_plus x3 (op_prod x1 x0))))))))) := (fun (x0 : S_Ob) => (fun (x1 : S_Ob) => (fun (x2 : (@Eq S_Ob (op_prod x0 x1) (op_prod x1 x0))) => (fun (x3 : S_Ob) => (fun (x4 : S_Ob) => (@congrArg S_Ob S_Ob (op_plus x3 (op_prod x0 x1)) (op_plus x3 (op_prod x1 x0)) (op_plus x4) (gat_MathMem_elementary__infinity_1_imp2_2_7301 x1 x0 (@Eq.symm S_Ob (op_prod x0 x1) (op_prod x1 x0) x2) x3)))))))
theorem gat_MathMem_elementary__infinity_1_n2_1_10204 : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : (@Eq S_Ob (op_prod x0 x1) (op_prod x1 x0))), (∀ (x3 : S_Ob), (∀ (x4 : S_Ob), (@Eq S_Ob (op_plus x4 (op_plus x3 (op_prod x0 x1))) (op_plus x4 (op_plus x3 (op_prod x1 x0))))))))) := (fun (x0 : S_Ob) => (fun (x1 : S_Ob) => (fun (x2 : (@Eq S_Ob (op_prod x0 x1) (op_prod x1 x0))) => (fun (x3 : S_Ob) => (fun (x4 : S_Ob) => (gat_MathMem_elementary__infinity_1_n2_0_7304 x0 x1 x2 x3 x4))))))
theorem gat_MathMem_elementary__infinity_1_n2_1_8404 : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : (@Eq S_Ob (op_prod x0 x1) (op_prod x1 x0))), (∀ (x3 : S_Ob), (∀ (x4 : S_Ob), (@Eq S_Ob (op_exp x4 (op_plus x3 (op_prod x0 x1))) (op_exp x4 (op_plus x3 (op_prod x1 x0))))))))) := (fun (x0 : S_Ob) => (fun (x1 : S_Ob) => (fun (x2 : (@Eq S_Ob (op_prod x0 x1) (op_prod x1 x0))) => (fun (x3 : S_Ob) => (fun (x4 : S_Ob) => (@congrArg S_Ob S_Ob (op_plus x3 (op_prod x0 x1)) (op_plus x3 (op_prod x1 x0)) (op_exp x4) (gat_MathMem_elementary__infinity_1_imp2_2_7301 x1 x0 (@Eq.symm S_Ob (op_prod x0 x1) (op_prod x1 x0) x2) x3)))))))
theorem gat_MathMem_elementary__infinity_1_n2_1_7202 : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : (@Eq S_Ob (op_prod x0 x1) (op_prod x1 x0))), (∀ (x3 : S_Ob), (∀ (x4 : S_Ob), (@Eq S_Ob (op_plus x4 (op_plus x3 (op_prod x0 x1))) (op_plus x4 (op_plus x3 (op_prod x1 x0))))))))) := (fun (x0 : S_Ob) => (fun (x1 : S_Ob) => (fun (x2 : (@Eq S_Ob (op_prod x0 x1) (op_prod x1 x0))) => (fun (x3 : S_Ob) => (fun (x4 : S_Ob) => (@congrArg S_Ob S_Ob (op_plus x3 (op_prod x0 x1)) (op_plus x3 (op_prod x1 x0)) (op_plus x4) (gat_MathMem_elementary__infinity_1_imp2_2_7301 x1 x0 (@Eq.symm S_Ob (op_prod x0 x1) (op_prod x1 x0) x2) x3)))))))
theorem gat_MathMem_elementary__infinity_1_n2_0_7104 : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : (@Eq S_Ob (op_prod x0 x1) (op_prod x1 x0))), (∀ (x3 : S_Ob), (∀ (x4 : S_Ob), (@Eq S_Ob (op_plus x4 (op_plus x3 (op_prod x0 x1))) (op_plus x4 (op_plus x3 (op_prod x1 x0))))))))) := (fun (x0 : S_Ob) => (fun (x1 : S_Ob) => (fun (x2 : (@Eq S_Ob (op_prod x0 x1) (op_prod x1 x0))) => (fun (x3 : S_Ob) => (fun (x4 : S_Ob) => (@congrArg S_Ob S_Ob (op_plus x3 (op_prod x0 x1)) (op_plus x3 (op_prod x1 x0)) (op_plus x4) (gat_MathMem_elementary__infinity_1_imp2_2_7301 x1 x0 (@Eq.symm S_Ob (op_prod x0 x1) (op_prod x1 x0) x2) x3)))))))

theorem gat_MathMem_elementary__infinity_1_n1_0_9303 : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : (@Eq S_Ob (op_prod x0 x1) (op_prod x1 x0))), (∀ (x3 : S_Ob), (∀ (x4 : S_Ob), (@Eq S_Ob (op_exp x4 (op_plus x3 (op_prod x1 x0))) (op_exp x4 (op_plus x3 (op_prod x0 x1))))))))) :=
  (fun (x0 : S_Ob) => (fun (x1 : S_Ob) => (fun (x2 : (@Eq S_Ob (op_prod x0 x1) (op_prod x1 x0))) => (fun (x3 : S_Ob) => (fun (x4 : S_Ob) => (gat_MathMem_elementary__infinity_1_n2_1_8404 x1 x0 (@Eq.symm S_Ob (op_prod x0 x1) (op_prod x1 x0) x2) x3 x4))))))
