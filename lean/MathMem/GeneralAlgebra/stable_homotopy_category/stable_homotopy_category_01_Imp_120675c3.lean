/-
  MathMem Formal Archive — GeneralAlgebra / stable_homotopy_category
  Theorem:      gat_MathMem_stable_homotopy_catego_n2_0_9501
  Properties:   implicational (∀/→), multi-hop / helper
  Operators:    loop, smash, susp (3 distinct)
  Proof depth:  19 inlined steps (9 direct, 1 lemma hop(s))
  Verifier:     Lean (version 4.28.0, x86_64-unknown-linux-gnu, commit 7e01a1bf5c70fc6167d49c345d3bf80596e9a79b, Release) (standalone, complete kernel proof)
  Source wave:  Wave 25
-/
axiom S_Ob : Type
axiom S_Hom : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), Type))
axiom op_id : (∀ (x0 : S_Ob), (S_Hom x0 x0))
axiom op_compose : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : S_Ob), (∀ (x3 : (S_Hom x0 x1)), (∀ (x4 : (S_Hom x1 x2)), (S_Hom x0 x2))))))
axiom op_susp : (∀ (x0 : S_Ob), S_Ob)
axiom op_loop : (∀ (x0 : S_Ob), S_Ob)
axiom op_Ssusp : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : (S_Hom x0 x1)), (S_Hom (op_susp x0) (op_susp x1)))))
axiom op_Sloop : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : (S_Hom x0 x1)), (S_Hom (op_loop x0) (op_loop x1)))))
axiom op_sphere : S_Ob
axiom op_smash : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), S_Ob))
axiom op_tensorf : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : S_Ob), (∀ (x3 : S_Ob), (∀ (x4 : (S_Hom x0 x1)), (∀ (x5 : (S_Hom x2 x3)), (S_Hom (op_smash x0 x2) (op_smash x1 x3))))))))
axiom op_lunit : (∀ (x0 : S_Ob), (S_Hom (op_smash op_sphere x0) x0))
axiom op_linv : (∀ (x0 : S_Ob), (S_Hom x0 (op_smash op_sphere x0)))
axiom op_runit : (∀ (x0 : S_Ob), (S_Hom (op_smash x0 op_sphere) x0))
axiom op_runinv : (∀ (x0 : S_Ob), (S_Hom x0 (op_smash x0 op_sphere)))
axiom op_ls : (∀ (x0 : S_Ob), (S_Hom x0 (op_loop (op_susp x0))))
axiom op_ls_inv : (∀ (x0 : S_Ob), (S_Hom (op_loop (op_susp x0)) x0))
axiom op_sl : (∀ (x0 : S_Ob), (S_Hom x0 (op_susp (op_loop x0))))
axiom op_sl_inv : (∀ (x0 : S_Ob), (S_Hom (op_susp (op_loop x0)) x0))
axiom op_swap : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (S_Hom (op_smash x0 x1) (op_smash x1 x0))))
axiom law_2 : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : S_Ob), (∀ (x3 : S_Ob), (∀ (x4 : (S_Hom x0 x1)), (∀ (x5 : (S_Hom x1 x2)), (∀ (x6 : (S_Hom x2 x3)), (@Eq (S_Hom x0 x3) (op_compose x0 x2 x3 (op_compose x0 x1 x2 x4 x5) x6) (op_compose x0 x1 x3 x4 (op_compose x1 x2 x3 x5 x6))))))))))
axiom law_3 : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : S_Ob), (∀ (x3 : (S_Hom x0 x1)), (∀ (x4 : (S_Hom x1 x2)), (@Eq (S_Hom (op_susp x0) (op_susp x2)) (op_Ssusp x0 x2 (op_compose x0 x1 x2 x3 x4)) (op_compose (op_susp x0) (op_susp x1) (op_susp x2) (op_Ssusp x0 x1 x3) (op_Ssusp x1 x2 x4))))))))
axiom law_5 : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : S_Ob), (∀ (x3 : (S_Hom x0 x1)), (∀ (x4 : (S_Hom x1 x2)), (@Eq (S_Hom (op_loop x0) (op_loop x2)) (op_Sloop x0 x2 (op_compose x0 x1 x2 x3 x4)) (op_compose (op_loop x0) (op_loop x1) (op_loop x2) (op_Sloop x0 x1 x3) (op_Sloop x1 x2 x4))))))))
axiom law_7 : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : S_Ob), (∀ (x3 : S_Ob), (∀ (x4 : S_Ob), (∀ (x5 : S_Ob), (∀ (x6 : (S_Hom x0 x1)), (∀ (x7 : (S_Hom x1 x2)), (∀ (x8 : (S_Hom x3 x4)), (∀ (x9 : (S_Hom x4 x5)), (@Eq (S_Hom (op_smash x0 x3) (op_smash x2 x5)) (op_tensorf x0 x2 x3 x5 (op_compose x0 x1 x2 x6 x7) (op_compose x3 x4 x5 x8 x9)) (op_compose (op_smash x0 x3) (op_smash x1 x4) (op_smash x2 x5) (op_tensorf x0 x1 x3 x4 x6 x8) (op_tensorf x1 x2 x4 x5 x7 x9)))))))))))))
theorem gat_MathMem_stable_homotopy_catego_n2_0_9403 : (∀ (x0 : S_Ob), (∀ (x1 : (@Eq S_Ob (op_loop x0) x0)), (@Eq S_Ob (op_loop (op_loop (op_susp (op_loop (op_loop (op_loop (op_loop (op_loop x0)))))))) (op_loop (op_loop (op_susp (op_loop (op_loop (op_loop (op_loop (op_loop (op_loop x0)))))))))))) := (fun (x0 : S_Ob) => (fun (x1 : (@Eq S_Ob (op_loop x0) x0)) => (@congrArg S_Ob S_Ob (op_loop (op_susp (op_loop (op_loop (op_loop (op_loop (op_loop x0))))))) (op_loop (op_susp (op_loop (op_loop (op_loop (op_loop (op_loop (op_loop x0)))))))) op_loop (@congrArg S_Ob S_Ob (op_susp (op_loop (op_loop (op_loop (op_loop (op_loop x0)))))) (op_susp (op_loop (op_loop (op_loop (op_loop (op_loop (op_loop x0))))))) op_loop (@congrArg S_Ob S_Ob (op_loop (op_loop (op_loop (op_loop (op_loop x0))))) (op_loop (op_loop (op_loop (op_loop (op_loop (op_loop x0)))))) op_susp (@congrArg S_Ob S_Ob (op_loop (op_loop (op_loop (op_loop x0)))) (op_loop (op_loop (op_loop (op_loop (op_loop x0))))) op_loop (@congrArg S_Ob S_Ob (op_loop (op_loop (op_loop x0))) (op_loop (op_loop (op_loop (op_loop x0)))) op_loop (@congrArg S_Ob S_Ob (op_loop (op_loop x0)) (op_loop (op_loop (op_loop x0))) op_loop (@congrArg S_Ob S_Ob (op_loop x0) (op_loop (op_loop x0)) op_loop (@congrArg S_Ob S_Ob x0 (op_loop x0) op_loop (@Eq.symm S_Ob (op_loop x0) x0 x1)))))))))))
theorem gat_MathMem_stable_homotopy_catego_n2_1_7102 : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : (@Eq S_Ob (op_smash x0 x1) (op_smash x1 x0))), (∀ (x3 : S_Ob), (∀ (x4 : S_Ob), (@Eq S_Ob (op_smash x4 (op_loop (op_smash x3 (op_smash x1 x0)))) (op_smash x4 (op_loop (op_smash x3 (op_smash x0 x1)))))))))) := (fun (x0 : S_Ob) => (fun (x1 : S_Ob) => (fun (x2 : (@Eq S_Ob (op_smash x0 x1) (op_smash x1 x0))) => (fun (x3 : S_Ob) => (fun (x4 : S_Ob) => (@congrArg S_Ob S_Ob (op_loop (op_smash x3 (op_smash x1 x0))) (op_loop (op_smash x3 (op_smash x0 x1))) (op_smash x4) (@congrArg S_Ob S_Ob (op_smash x3 (op_smash x1 x0)) (op_smash x3 (op_smash x0 x1)) op_loop (@congrArg S_Ob S_Ob (op_smash x1 x0) (op_smash x0 x1) (op_smash x3) (@Eq.symm S_Ob (op_smash x0 x1) (op_smash x1 x0) x2)))))))))
theorem gat_MathMem_stable_homotopy_catego_n2_1_9302 : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : (@Eq S_Ob (op_smash x0 x1) (op_smash x1 x0))), (∀ (x3 : S_Ob), (∀ (x4 : S_Ob), (@Eq S_Ob (op_smash x4 (op_loop (op_smash x3 (op_smash x1 x0)))) (op_smash x4 (op_loop (op_smash x3 (op_smash x0 x1)))))))))) := (fun (x0 : S_Ob) => (fun (x1 : S_Ob) => (fun (x2 : (@Eq S_Ob (op_smash x0 x1) (op_smash x1 x0))) => (fun (x3 : S_Ob) => (fun (x4 : S_Ob) => (gat_MathMem_stable_homotopy_catego_n2_1_7102 x0 x1 x2 x3 x4))))))
theorem xfer_MathMem_stable_homotopy_catego_aa68fd91 : (∀ (x0 : S_Ob), (∀ (x1 : (@Eq S_Ob (op_loop x0) x0)), (@Eq S_Ob (op_loop (op_susp (op_loop (op_loop (op_loop (op_loop (op_loop (op_loop x0)))))))) (op_loop (op_susp (op_loop (op_loop (op_loop (op_loop (op_loop x0)))))))))) := (fun (x0 : S_Ob) => (fun (x1 : (@Eq S_Ob (op_loop x0) x0)) => (@congrArg S_Ob S_Ob (op_susp (op_loop (op_loop (op_loop (op_loop (op_loop (op_loop x0))))))) (op_susp (op_loop (op_loop (op_loop (op_loop (op_loop x0)))))) op_loop (@congrArg S_Ob S_Ob (op_loop (op_loop (op_loop (op_loop (op_loop (op_loop x0)))))) (op_loop (op_loop (op_loop (op_loop (op_loop x0))))) op_susp (@congrArg S_Ob S_Ob (op_loop (op_loop (op_loop (op_loop (op_loop x0))))) (op_loop (op_loop (op_loop (op_loop x0)))) op_loop (@congrArg S_Ob S_Ob (op_loop (op_loop (op_loop (op_loop x0)))) (op_loop (op_loop (op_loop x0))) op_loop (@congrArg S_Ob S_Ob (op_loop (op_loop (op_loop x0))) (op_loop (op_loop x0)) op_loop (@congrArg S_Ob S_Ob (op_loop (op_loop x0)) (op_loop x0) op_loop (@congrArg S_Ob S_Ob (op_loop x0) x0 op_loop x1)))))))))
theorem xfer_MathMem_stable_homotopy_catego_dd6b76cf : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : (@Eq S_Ob (op_smash x0 x1) (op_smash x1 x0))), (∀ (x3 : S_Ob), (@Eq S_Ob (op_smash x3 (op_smash x1 x0)) (op_smash x3 (op_smash x0 x1))))))) := (fun (x0 : S_Ob) => (fun (x1 : S_Ob) => (fun (x2 : (@Eq S_Ob (op_smash x0 x1) (op_smash x1 x0))) => (fun (x3 : S_Ob) => (@congrArg S_Ob S_Ob (op_smash x1 x0) (op_smash x0 x1) (op_smash x3) (@Eq.symm S_Ob (op_smash x0 x1) (op_smash x1 x0) x2))))))
@[reducible] noncomputable def inv_MathMem_stable_homotopy_catego_0 (x : S_Ob) : S_Ob := op_susp (op_loop x)

theorem gat_MathMem_stable_homotopy_catego_n2_0_9501 : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : (@Eq S_Ob (op_smash x0 x1) (op_smash x1 x0))), (∀ (x3 : S_Ob), (∀ (x4 : S_Ob), (@Eq S_Ob (op_susp (op_smash x4 (op_loop (op_smash x3 (op_smash x0 x1))))) (op_susp (op_smash x4 (op_loop (op_smash x3 (op_smash x1 x0))))))))))) :=
  (fun (x0 : S_Ob) => (fun (x1 : S_Ob) => (fun (x2 : (@Eq S_Ob (op_smash x0 x1) (op_smash x1 x0))) => (fun (x3 : S_Ob) => (fun (x4 : S_Ob) => (@congrArg S_Ob S_Ob (op_smash x4 (op_loop (op_smash x3 (op_smash x0 x1)))) (op_smash x4 (op_loop (op_smash x3 (op_smash x1 x0)))) op_susp (gat_MathMem_stable_homotopy_catego_n2_1_7102 x1 x0 (@Eq.symm S_Ob (op_smash x0 x1) (op_smash x1 x0) x2) x3 x4)))))))
