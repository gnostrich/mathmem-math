/-
  MathMem Formal Archive — GeneralAlgebra / differential_forms_on
  Theorem:      gat_MathMem_differential_forms_on__n1_0_9606
  Properties:   dependent-type transport, multi-hop / helper
  Operators:    K, Kf, Om, OmF, aid, id (6 distinct)
  Proof depth:  1 inlined steps (1 direct, 1 lemma hop(s))
  Verifier:     Lean (version 4.28.0, x86_64-unknown-linux-gnu, commit 7e01a1bf5c70fc6167d49c345d3bf80596e9a79b, Release) (standalone, complete kernel proof)
  Source wave:  Wave 27
-/
axiom S_Ob : Type
axiom S_Hom : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), Type))
axiom S_DGA : Type
axiom S_AlgHom : (∀ (x0 : S_DGA), (∀ (x1 : S_DGA), Type))
axiom S_Psh : Type
axiom S_PshHom : (∀ (x0 : S_Psh), (∀ (x1 : S_Psh), Type))
axiom op_id : (∀ (x0 : S_Ob), (S_Hom x0 x0))
axiom op_compose : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : S_Ob), (∀ (x3 : (S_Hom x0 x1)), (∀ (x4 : (S_Hom x1 x2)), (S_Hom x0 x2))))))
axiom op_Om : (∀ (x0 : S_Ob), S_DGA)
axiom op_OmF : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : (S_Hom x0 x1)), (S_AlgHom (op_Om x1) (op_Om x0)))))
axiom op_acomp : (∀ (x0 : S_DGA), (∀ (x1 : S_DGA), (∀ (x2 : S_DGA), (∀ (x3 : (S_AlgHom x0 x1)), (∀ (x4 : (S_AlgHom x1 x2)), (S_AlgHom x0 x2))))))
axiom op_aid : (∀ (x0 : S_DGA), (S_AlgHom x0 x0))
axiom op_Sec : (∀ (x0 : S_Psh), S_DGA)
axiom op_K : (∀ (x0 : S_DGA), S_Psh)
axiom op_Kf : (∀ (x0 : S_DGA), (∀ (x1 : S_DGA), (∀ (x2 : (S_AlgHom x0 x1)), (S_PshHom (op_K x0) (op_K x1)))))
axiom op_pshId : (∀ (x0 : S_Psh), (S_PshHom x0 x0))
axiom op_pshComp : (∀ (x0 : S_Psh), (∀ (x1 : S_Psh), (∀ (x2 : S_Psh), (∀ (x3 : (S_PshHom x0 x1)), (∀ (x4 : (S_PshHom x1 x2)), (S_PshHom x0 x2))))))
axiom op_SecF : (∀ (x0 : S_Psh), (∀ (x1 : S_Psh), (∀ (x2 : (S_PshHom x0 x1)), (S_AlgHom (op_Sec x1) (op_Sec x0)))))
axiom op_adjL : (∀ (x0 : S_Psh), (∀ (x1 : S_DGA), (∀ (x2 : (S_PshHom x0 (op_K x1))), (S_AlgHom x1 (op_Sec x0)))))
axiom op_adjR : (∀ (x0 : S_DGA), (∀ (x1 : S_Psh), (∀ (x2 : (S_AlgHom x0 (op_Sec x1))), (S_PshHom x1 (op_K x0)))))
axiom op_unitA : (∀ (x0 : S_Psh), (S_PshHom x0 (op_K (op_Sec x0))))
axiom op_counitA : (∀ (x0 : S_DGA), (S_AlgHom x0 (op_Sec (op_K x0))))
axiom law_2 : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : S_Ob), (∀ (x3 : S_Ob), (∀ (x4 : (S_Hom x0 x1)), (∀ (x5 : (S_Hom x1 x2)), (∀ (x6 : (S_Hom x2 x3)), (@Eq (S_Hom x0 x3) (op_compose x0 x2 x3 (op_compose x0 x1 x2 x4 x5) x6) (op_compose x0 x1 x3 x4 (op_compose x1 x2 x3 x5 x6))))))))))
axiom law_3 : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : S_Ob), (∀ (x3 : (S_Hom x0 x1)), (∀ (x4 : (S_Hom x1 x2)), (@Eq (S_AlgHom (op_Om x2) (op_Om x0)) (op_OmF x0 x2 (op_compose x0 x1 x2 x3 x4)) (op_acomp (op_Om x2) (op_Om x1) (op_Om x0) (op_OmF x1 x2 x4) (op_OmF x0 x1 x3))))))))
axiom law_4 : (∀ (x0 : S_Ob), (@Eq (S_AlgHom (op_Om x0) (op_Om x0)) (op_OmF x0 x0 (op_id x0)) (op_aid (op_Om x0))))
axiom law_6 : (∀ (x0 : S_DGA), (∀ (x1 : S_DGA), (∀ (x2 : S_DGA), (∀ (x3 : S_DGA), (∀ (x4 : (S_AlgHom x0 x1)), (∀ (x5 : (S_AlgHom x1 x2)), (∀ (x6 : (S_AlgHom x2 x3)), (@Eq (S_AlgHom x0 x3) (op_acomp x0 x2 x3 (op_acomp x0 x1 x2 x4 x5) x6) (op_acomp x0 x1 x3 x4 (op_acomp x1 x2 x3 x5 x6))))))))))
axiom law_7 : (∀ (x0 : S_Psh), (∀ (x1 : S_Psh), (∀ (x2 : S_Psh), (∀ (x3 : (S_PshHom x0 x1)), (∀ (x4 : (S_PshHom x1 x2)), (@Eq (S_AlgHom (op_Sec x2) (op_Sec x0)) (op_SecF x0 x2 (op_pshComp x0 x1 x2 x3 x4)) (op_acomp (op_Sec x2) (op_Sec x1) (op_Sec x0) (op_SecF x1 x2 x4) (op_SecF x0 x1 x3))))))))
axiom law_10 : (∀ (x0 : S_DGA), (∀ (x1 : S_DGA), (∀ (x2 : S_DGA), (∀ (x3 : (S_AlgHom x0 x1)), (∀ (x4 : (S_AlgHom x1 x2)), (@Eq (S_PshHom (op_K x0) (op_K x2)) (op_Kf x0 x2 (op_acomp x0 x1 x2 x3 x4)) (op_pshComp (op_K x0) (op_K x1) (op_K x2) (op_Kf x0 x1 x3) (op_Kf x1 x2 x4))))))))
axiom law_13 : (∀ (x0 : S_Psh), (∀ (x1 : S_Psh), (∀ (x2 : S_DGA), (∀ (x3 : (S_PshHom x0 x1)), (∀ (x4 : (S_PshHom x1 (op_K x2))), (@Eq (S_AlgHom x2 (op_Sec x0)) (op_adjL x0 x2 (op_pshComp x0 x1 (op_K x2) x3 x4)) (op_acomp x2 (op_Sec x1) (op_Sec x0) (op_adjL x1 x2 x4) (op_SecF x0 x1 x3))))))))
theorem gat_MathMem_differential_forms_on__n2_1_7102 : (∀ (x0 : S_Ob), (@Eq (S_PshHom (op_K (op_Om x0)) (op_K (op_Om x0))) (op_Kf (op_Om x0) (op_Om x0) (op_aid (op_Om x0))) (op_Kf (op_Om x0) (op_Om x0) (op_OmF x0 x0 (op_id x0))))) := (fun (x0 : S_Ob) => (@congrArg (S_AlgHom (op_Om x0) (op_Om x0)) (S_PshHom (op_K (op_Om x0)) (op_K (op_Om x0))) (op_aid (op_Om x0)) (op_OmF x0 x0 (op_id x0)) (op_Kf (op_Om x0) (op_Om x0)) (@Eq.symm (S_AlgHom (op_Om x0) (op_Om x0)) (op_OmF x0 x0 (op_id x0)) (op_aid (op_Om x0)) (law_4 x0))))
theorem gat_MathMem_differential_forms_on__n2_0_8301 : (∀ (x0 : S_Ob), (@Eq (S_PshHom (op_K (op_Om x0)) (op_K (op_Om x0))) (op_Kf (op_Om x0) (op_Om x0) (op_aid (op_Om x0))) (op_Kf (op_Om x0) (op_Om x0) (op_OmF x0 x0 (op_id x0))))) := (fun (x0 : S_Ob) => (gat_MathMem_differential_forms_on__n2_1_7102 x0))
theorem gat_MathMem_differential_forms_on__n2_0_7202 : (∀ (x0 : S_Ob), (@Eq (S_PshHom (op_K (op_Om x0)) (op_K (op_Om x0))) (op_Kf (op_Om x0) (op_Om x0) (op_aid (op_Om x0))) (op_Kf (op_Om x0) (op_Om x0) (op_OmF x0 x0 (op_id x0))))) := (fun (x0 : S_Ob) => (gat_MathMem_differential_forms_on__n2_1_7102 x0))
theorem gat_MathMem_differential_forms_on__n2_0_7104 : (∀ (x0 : S_Ob), (@Eq (S_PshHom (op_K (op_Om x0)) (op_K (op_Om x0))) (op_Kf (op_Om x0) (op_Om x0) (op_aid (op_Om x0))) (op_Kf (op_Om x0) (op_Om x0) (op_OmF x0 x0 (op_id x0))))) := (fun (x0 : S_Ob) => (gat_MathMem_differential_forms_on__n2_1_7102 x0))
theorem gat_MathMem_differential_forms_on__n3_2_3001 : (∀ (x0 : S_Ob), (@Eq (S_PshHom (op_K (op_Om x0)) (op_K (op_Om x0))) (op_Kf (op_Om x0) (op_Om x0) (op_OmF x0 x0 (op_id x0))) (op_Kf (op_Om x0) (op_Om x0) (op_aid (op_Om x0))))) := (fun (x0 : S_Ob) => (@congrArg (S_AlgHom (op_Om x0) (op_Om x0)) (S_PshHom (op_K (op_Om x0)) (op_K (op_Om x0))) (op_OmF x0 x0 (op_id x0)) (op_aid (op_Om x0)) (op_Kf (op_Om x0) (op_Om x0)) (law_4 x0)))

theorem gat_MathMem_differential_forms_on__n1_0_9606 : (∀ (x0 : S_Ob), (@Eq (S_PshHom (op_K (op_Om x0)) (op_K (op_Om x0))) (op_Kf (op_Om x0) (op_Om x0) (op_OmF x0 x0 (op_id x0))) (op_Kf (op_Om x0) (op_Om x0) (op_aid (op_Om x0))))) :=
  (fun (x0 : S_Ob) => (gat_MathMem_differential_forms_on__n3_2_3001 x0))
