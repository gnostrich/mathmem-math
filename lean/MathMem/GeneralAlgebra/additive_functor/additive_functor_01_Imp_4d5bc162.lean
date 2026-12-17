/-
  MathMem Formal Archive — GeneralAlgebra / additive_functor
  Theorem:      gat_MathMem_additive_functor_n5_0_10627
  Properties:   implicational (∀/→), multi-hop / helper
  Operators:    F, plus, plusB (3 distinct)
  Proof depth:  22 inlined steps (9 direct, 2 lemma hop(s))
  Verifier:     Lean (version 4.28.0, x86_64-unknown-linux-gnu, commit 7e01a1bf5c70fc6167d49c345d3bf80596e9a79b, Release) (standalone, complete kernel proof)
  Source wave:  Wave 36
-/
axiom S_Ob : Type
axiom S_Hom : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), Type))
axiom S_ObT : Type
axiom S_HomT : (∀ (x0 : S_ObT), (∀ (x1 : S_ObT), Type))
axiom op_id : (∀ (x0 : S_Ob), (S_Hom x0 x0))
axiom op_compose : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : S_Ob), (∀ (x3 : (S_Hom x0 x1)), (∀ (x4 : (S_Hom x1 x2)), (S_Hom x0 x2))))))
axiom op_idT : (∀ (x0 : S_ObT), (S_HomT x0 x0))
axiom op_composeT : (∀ (x0 : S_ObT), (∀ (x1 : S_ObT), (∀ (x2 : S_ObT), (∀ (x3 : (S_HomT x0 x1)), (∀ (x4 : (S_HomT x1 x2)), (S_HomT x0 x2))))))
axiom op_zeroA : S_Ob
axiom op_zm : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (S_Hom x0 x1)))
axiom op_plus : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), S_Ob))
axiom op_i1 : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (S_Hom x0 (op_plus x0 x1))))
axiom op_i2 : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (S_Hom x1 (op_plus x0 x1))))
axiom op_p1 : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (S_Hom (op_plus x0 x1) x0)))
axiom op_p2 : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (S_Hom (op_plus x0 x1) x1)))
axiom op_zeroB : S_ObT
axiom op_plusB : (∀ (x0 : S_ObT), (∀ (x1 : S_ObT), S_ObT))
axiom op_i1B : (∀ (x0 : S_ObT), (∀ (x1 : S_ObT), (S_HomT x0 (op_plusB x0 x1))))
axiom op_i2B : (∀ (x0 : S_ObT), (∀ (x1 : S_ObT), (S_HomT x1 (op_plusB x0 x1))))
axiom op_p1B : (∀ (x0 : S_ObT), (∀ (x1 : S_ObT), (S_HomT (op_plusB x0 x1) x0)))
axiom op_p2B : (∀ (x0 : S_ObT), (∀ (x1 : S_ObT), (S_HomT (op_plusB x0 x1) x1)))
axiom op_F : (∀ (x0 : S_Ob), S_ObT)
axiom op_Ff : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : (S_Hom x0 x1)), (S_HomT (op_F x0) (op_F x1)))))
axiom op_zf : (S_HomT (op_F op_zeroA) op_zeroB)
axiom op_zfi : (S_HomT op_zeroB (op_F op_zeroA))
axiom op_bi : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (S_HomT (op_F (op_plus x0 x1)) (op_plusB (op_F x0) (op_F x1)))))
axiom op_bii : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (S_HomT (op_plusB (op_F x0) (op_F x1)) (op_F (op_plus x0 x1)))))
axiom law_2 : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : S_Ob), (∀ (x3 : S_Ob), (∀ (x4 : (S_Hom x0 x1)), (∀ (x5 : (S_Hom x1 x2)), (∀ (x6 : (S_Hom x2 x3)), (@Eq (S_Hom x0 x3) (op_compose x0 x2 x3 (op_compose x0 x1 x2 x4 x5) x6) (op_compose x0 x1 x3 x4 (op_compose x1 x2 x3 x5 x6))))))))))
axiom law_5 : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (@Eq (S_Hom x0 x0) (op_compose x0 (op_plus x0 x1) x0 (op_i1 x0 x1) (op_p1 x0 x1)) (op_id x0))))
axiom law_6 : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (@Eq (S_Hom x1 x1) (op_compose x1 (op_plus x0 x1) x1 (op_i2 x0 x1) (op_p2 x0 x1)) (op_id x1))))
axiom law_7 : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (@Eq (S_Hom x0 x1) (op_compose x0 (op_plus x0 x1) x1 (op_i1 x0 x1) (op_p2 x0 x1)) (op_zm x0 x1))))
axiom law_8 : (∀ (x0 : S_ObT), (∀ (x1 : S_ObT), (@Eq (S_HomT x0 x0) (op_composeT x0 (op_plusB x0 x1) x0 (op_i1B x0 x1) (op_p1B x0 x1)) (op_idT x0))))
axiom law_9 : (∀ (x0 : S_ObT), (∀ (x1 : S_ObT), (@Eq (S_HomT x1 x1) (op_composeT x1 (op_plusB x0 x1) x1 (op_i2B x0 x1) (op_p2B x0 x1)) (op_idT x1))))
axiom law_11 : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : S_Ob), (∀ (x3 : (S_Hom x0 x1)), (∀ (x4 : (S_Hom x1 x2)), (@Eq (S_HomT (op_F x0) (op_F x2)) (op_Ff x0 x2 (op_compose x0 x1 x2 x3 x4)) (op_composeT (op_F x0) (op_F x1) (op_F x2) (op_Ff x0 x1 x3) (op_Ff x1 x2 x4))))))))
axiom law_14 : (∀ (x0 : S_ObT), (∀ (x1 : S_ObT), (∀ (x2 : S_ObT), (∀ (x3 : S_ObT), (∀ (x4 : (S_HomT x0 x1)), (∀ (x5 : (S_HomT x1 x2)), (∀ (x6 : (S_HomT x2 x3)), (@Eq (S_HomT x0 x3) (op_composeT x0 x2 x3 (op_composeT x0 x1 x2 x4 x5) x6) (op_composeT x0 x1 x3 x4 (op_composeT x1 x2 x3 x5 x6))))))))))
axiom law_15 : (@Eq (S_HomT (op_F op_zeroA) (op_F op_zeroA)) (op_composeT (op_F op_zeroA) op_zeroB (op_F op_zeroA) op_zf op_zfi) (op_idT (op_F op_zeroA)))
theorem gat_MathMem_additive_functor_imp2_2_7103 : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : (@Eq S_Ob (op_plus x0 x1) (op_plus x1 x0))), (@Eq S_ObT (op_F (op_plus x1 x0)) (op_F (op_plus x0 x1)))))) := (fun (x0 : S_Ob) => (fun (x1 : S_Ob) => (fun (x2 : (@Eq S_Ob (op_plus x0 x1) (op_plus x1 x0))) => (@congrArg S_Ob S_ObT (op_plus x1 x0) (op_plus x0 x1) op_F (@Eq.symm S_Ob (op_plus x0 x1) (op_plus x1 x0) x2)))))
theorem gat_MathMem_additive_functor_n3_0_9404 : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : (@Eq S_Ob (op_plus x0 x1) (op_plus x1 x0))), (∀ (x3 : S_ObT), (@Eq S_ObT (op_plusB x3 (op_F (op_plus x1 x0))) (op_plusB x3 (op_F (op_plus x0 x1)))))))) := (fun (x0 : S_Ob) => (fun (x1 : S_Ob) => (fun (x2 : (@Eq S_Ob (op_plus x0 x1) (op_plus x1 x0))) => (fun (x3 : S_ObT) => (@congrArg S_ObT S_ObT (op_F (op_plus x1 x0)) (op_F (op_plus x0 x1)) (op_plusB x3) (gat_MathMem_additive_functor_imp2_2_7103 x0 x1 x2))))))
theorem xfer_MathMem_additive_functor_57972a43 : (∀ (x0 : S_ObT), (∀ (x1 : S_ObT), (∀ (x2 : (@Eq S_ObT (op_plusB x0 x1) (op_plusB x1 x0))), (∀ (x3 : S_ObT), (∀ (x4 : S_ObT), (@Eq S_ObT (op_plusB x4 (op_plusB x3 (op_plusB x0 x1))) (op_plusB x4 (op_plusB x3 (op_plusB x1 x0))))))))) := (fun (x0 : S_ObT) => (fun (x1 : S_ObT) => (fun (x2 : (@Eq S_ObT (op_plusB x0 x1) (op_plusB x1 x0))) => (fun (x3 : S_ObT) => (fun (x4 : S_ObT) => (@congrArg S_ObT S_ObT (op_plusB x3 (op_plusB x0 x1)) (op_plusB x3 (op_plusB x1 x0)) (op_plusB x4) (@congrArg S_ObT S_ObT (op_plusB x0 x1) (op_plusB x1 x0) (op_plusB x3) x2)))))))
theorem xfer_MathMem_additive_functor_550b9c60 : (∀ (x0 : S_ObT), (∀ (x1 : S_ObT), (∀ (x2 : (@Eq S_ObT (op_plusB x0 x1) (op_plusB x1 x0))), (∀ (x3 : S_ObT), (∀ (x4 : S_ObT), (∀ (x5 : S_ObT), (@Eq S_ObT (op_plusB x5 (op_plusB x4 (op_plusB x3 (op_plusB x1 x0)))) (op_plusB x5 (op_plusB x4 (op_plusB x3 (op_plusB x0 x1))))))))))) := (fun (x0 : S_ObT) => (fun (x1 : S_ObT) => (fun (x2 : (@Eq S_ObT (op_plusB x0 x1) (op_plusB x1 x0))) => (fun (x3 : S_ObT) => (fun (x4 : S_ObT) => (fun (x5 : S_ObT) => (@congrArg S_ObT S_ObT (op_plusB x4 (op_plusB x3 (op_plusB x1 x0))) (op_plusB x4 (op_plusB x3 (op_plusB x0 x1))) (op_plusB x5) (@congrArg S_ObT S_ObT (op_plusB x3 (op_plusB x1 x0)) (op_plusB x3 (op_plusB x0 x1)) (op_plusB x4) (@congrArg S_ObT S_ObT (op_plusB x1 x0) (op_plusB x0 x1) (op_plusB x3) (@Eq.symm S_ObT (op_plusB x0 x1) (op_plusB x1 x0) x2))))))))))
theorem gat_MathMem_additive_functor_imp2_2_7201 : (∀ (x0 : S_ObT), (∀ (x1 : S_ObT), (∀ (x2 : (@Eq S_ObT (op_plusB x0 x1) (op_plusB x1 x0))), (∀ (x3 : S_ObT), (∀ (x4 : S_ObT), (@Eq S_ObT (op_plusB x4 (op_plusB x3 (op_plusB x0 x1))) (op_plusB x4 (op_plusB x3 (op_plusB x1 x0))))))))) := (fun (x0 : S_ObT) => (fun (x1 : S_ObT) => (fun (x2 : (@Eq S_ObT (op_plusB x0 x1) (op_plusB x1 x0))) => (fun (x3 : S_ObT) => (fun (x4 : S_ObT) => (@congrArg S_ObT S_ObT (op_plusB x3 (op_plusB x0 x1)) (op_plusB x3 (op_plusB x1 x0)) (op_plusB x4) (@congrArg S_ObT S_ObT (op_plusB x0 x1) (op_plusB x1 x0) (op_plusB x3) x2)))))))

theorem gat_MathMem_additive_functor_n5_0_10627 : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : (@Eq S_Ob (op_plus x0 x1) (op_plus x1 x0))), (∀ (x3 : S_ObT), (∀ (x4 : S_ObT), (@Eq S_ObT (op_plusB x4 (op_plusB x3 (op_F (op_plus x0 x1)))) (op_plusB x4 (op_plusB x3 (op_F (op_plus x1 x0)))))))))) :=
  (fun (x0 : S_Ob) => (fun (x1 : S_Ob) => (fun (x2 : (@Eq S_Ob (op_plus x0 x1) (op_plus x1 x0))) => (fun (x3 : S_ObT) => (fun (x4 : S_ObT) => (@congrArg S_ObT S_ObT (op_plusB x3 (op_F (op_plus x0 x1))) (op_plusB x3 (op_F (op_plus x1 x0))) (op_plusB x4) (gat_MathMem_additive_functor_n3_0_9404 x1 x0 (@Eq.symm S_Ob (op_plus x0 x1) (op_plus x1 x0) x2) x3)))))))
