/-
  MathMem Formal Archive — OpenProblems / CorrespondenceConvolution
  Theorem:      gat_CorrespondenceConvolution_n4_0_9607
  Properties:   equational identity
  Operators:    conv, diag, trans (3 distinct)
  Proof depth:  8 inlined steps (8 direct, 0 lemma hop(s))
  Verifier:     Lean (version 4.28.0, x86_64-unknown-linux-gnu, commit 7e01a1bf5c70fc6167d49c345d3bf80596e9a79b, Release) (standalone, complete kernel proof)
  Source wave:  Wave 27
-/
axiom S_Obj : Type
axiom S_Corr : (∀ (x0 : S_Obj), (∀ (x1 : S_Obj), Type))
axiom op_diag : (∀ (x0 : S_Obj), (S_Corr x0 x0))
axiom op_conv : (∀ (x0 : S_Obj), (∀ (x1 : S_Obj), (∀ (x2 : S_Obj), (∀ (x3 : (S_Corr x0 x1)), (∀ (x4 : (S_Corr x1 x2)), (S_Corr x0 x2))))))
axiom op_trans : (∀ (x0 : S_Obj), (∀ (x1 : S_Obj), (∀ (x2 : (S_Corr x0 x1)), (S_Corr x1 x0))))
axiom op_meet : (∀ (x0 : S_Obj), (∀ (x1 : S_Obj), (∀ (x2 : (S_Corr x0 x1)), (∀ (x3 : (S_Corr x0 x1)), (S_Corr x0 x1)))))
axiom law_0 : (∀ (x0 : S_Obj), (∀ (x1 : S_Obj), (∀ (x2 : (S_Corr x1 x0)), (@Eq (S_Corr x1 x0) (op_trans x0 x1 (op_trans x1 x0 x2)) x2))))
axiom law_1 : (∀ (x0 : S_Obj), (∀ (x1 : S_Obj), (∀ (x2 : S_Obj), (∀ (x3 : (S_Corr x0 x2)), (∀ (x4 : (S_Corr x2 x1)), (@Eq (S_Corr x1 x0) (op_trans x0 x1 (op_conv x0 x2 x1 x3 x4)) (op_conv x1 x2 x0 (op_trans x2 x1 x4) (op_trans x0 x2 x3))))))))
axiom law_2 : (∀ (x0 : S_Obj), (∀ (x1 : S_Obj), (∀ (x2 : (S_Corr x0 x1)), (@Eq (S_Corr x0 x1) (op_meet x0 x1 x2 x2) x2))))
axiom law_3 : (∀ (x0 : S_Obj), (∀ (x1 : S_Obj), (∀ (x2 : (S_Corr x0 x1)), (∀ (x3 : (S_Corr x0 x1)), (@Eq (S_Corr x0 x1) (op_meet x0 x1 x2 x3) (op_meet x0 x1 x3 x2))))))
axiom law_4 : (∀ (x0 : S_Obj), (∀ (x1 : S_Obj), (∀ (x2 : (S_Corr x0 x1)), (@Eq (S_Corr x0 x1) (op_conv x0 x0 x1 (op_diag x0) x2) x2))))
axiom law_5 : (∀ (x0 : S_Obj), (∀ (x1 : S_Obj), (∀ (x2 : S_Obj), (∀ (x3 : S_Obj), (∀ (x4 : (S_Corr x0 x3)), (∀ (x5 : (S_Corr x3 x1)), (∀ (x6 : (S_Corr x1 x2)), (@Eq (S_Corr x0 x2) (op_conv x0 x1 x2 (op_conv x0 x3 x1 x4 x5) x6) (op_conv x0 x3 x2 x4 (op_conv x3 x1 x2 x5 x6))))))))))
axiom law_6 : (∀ (x0 : S_Obj), (∀ (x1 : S_Obj), (∀ (x2 : (S_Corr x0 x1)), (@Eq (S_Corr x0 x1) (op_conv x0 x1 x1 x2 (op_diag x1)) x2))))
axiom law_7 : (∀ (x0 : S_Obj), (@Eq (S_Corr x0 x0) (op_trans x0 x0 (op_diag x0)) (op_diag x0)))
axiom law_8 : (∀ (x0 : S_Obj), (∀ (x1 : S_Obj), (∀ (x2 : (S_Corr x0 x1)), (∀ (x3 : (S_Corr x0 x1)), (∀ (x4 : (S_Corr x0 x1)), (@Eq (S_Corr x0 x1) (op_meet x0 x1 (op_meet x0 x1 x2 x3) x4) (op_meet x0 x1 x2 (op_meet x0 x1 x3 x4))))))))
axiom law_9 : (∀ (x0 : S_Obj), (∀ (x1 : S_Obj), (∀ (x2 : (S_Corr x0 x1)), (∀ (x3 : (S_Corr x0 x1)), (@Eq (S_Corr x1 x0) (op_trans x0 x1 (op_meet x0 x1 x2 x3)) (op_meet x1 x0 (op_trans x0 x1 x2) (op_trans x0 x1 x3)))))))
theorem gat_CorrespondenceConvolution_n2_0_7103 : (∀ (x0 : S_Obj), (@Eq (S_Corr x0 x0) (op_diag x0) (op_trans x0 x0 (op_trans x0 x0 (op_diag x0))))) := (fun (x0 : S_Obj) => (@Eq.symm (S_Corr x0 x0) (op_trans x0 x0 (op_trans x0 x0 (op_diag x0))) (op_diag x0) (law_0 x0 x0 (op_diag x0))))

theorem gat_CorrespondenceConvolution_n4_0_9607 : (∀ (x0 : S_Obj), (∀ (x1 : S_Obj), (∀ (x2 : (S_Corr x0 x1)), (@Eq (S_Corr x0 x1) (op_conv x0 x0 x1 (op_trans x0 x0 (op_trans x0 x0 (op_diag x0))) x2) x2)))) :=
  (fun (x0 : S_Obj) => (fun (x1 : S_Obj) => (fun (x2 : (S_Corr x0 x1)) => (@Eq.subst (S_Corr x0 x1) (@Eq (S_Corr x0 x1) (op_conv x0 x0 x1 (op_trans x0 x0 (op_trans x0 x0 (op_diag x0))) x2)) (op_conv x0 x0 x1 (op_diag x0) x2) x2 (law_4 x0 x1 x2) (@congrFun (S_Corr x0 x1) (fun (_ : (S_Corr x0 x1)) => (S_Corr x0 x1)) (op_conv x0 x0 x1 (op_trans x0 x0 (op_trans x0 x0 (op_diag x0)))) (op_conv x0 x0 x1 (op_diag x0)) (@congrArg (S_Corr x0 x0) (∀ (x3 : (S_Corr x0 x1)), (S_Corr x0 x1)) (op_trans x0 x0 (op_trans x0 x0 (op_diag x0))) (op_diag x0) (op_conv x0 x0 x1) (law_0 x0 x0 (op_diag x0))) x2)))))
