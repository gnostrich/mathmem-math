/-
  MathMem Formal Archive — GeneralAlgebra / oplax_monoidal_functor
  Theorem:      gat_MathMem_oplax_monoidal_functor_n1_0_9606
  Properties:   dependent-type transport
  Operators:    Delta, F, Ff, IC, ID, cD, eps, idD, rC, rD, tC, tD, tfD (13 distinct)
  Proof depth:  2 inlined steps (2 direct, 0 lemma hop(s))
  Verifier:     Lean (version 4.28.0, x86_64-unknown-linux-gnu, commit 7e01a1bf5c70fc6167d49c345d3bf80596e9a79b, Release) (standalone, complete kernel proof)
  Source wave:  Wave 27
-/
axiom S_C : Type
axiom S_D : Type
axiom S_HC : (∀ (x0 : S_C), (∀ (x1 : S_C), Type))
axiom S_HD : (∀ (x0 : S_D), (∀ (x1 : S_D), Type))
axiom op_idC : (∀ (x0 : S_C), (S_HC x0 x0))
axiom op_idD : (∀ (x0 : S_D), (S_HD x0 x0))
axiom op_cC : (∀ (x0 : S_C), (∀ (x1 : S_C), (∀ (x2 : S_C), (∀ (x3 : (S_HC x0 x1)), (∀ (x4 : (S_HC x1 x2)), (S_HC x0 x2))))))
axiom op_cD : (∀ (x0 : S_D), (∀ (x1 : S_D), (∀ (x2 : S_D), (∀ (x3 : (S_HD x0 x1)), (∀ (x4 : (S_HD x1 x2)), (S_HD x0 x2))))))
axiom op_F : (∀ (x0 : S_C), S_D)
axiom op_Ff : (∀ (x0 : S_C), (∀ (x1 : S_C), (∀ (x2 : (S_HC x0 x1)), (S_HD (op_F x0) (op_F x1)))))
axiom op_tC : (∀ (x0 : S_C), (∀ (x1 : S_C), S_C))
axiom op_tD : (∀ (x0 : S_D), (∀ (x1 : S_D), S_D))
axiom op_tfC : (∀ (x0 : S_C), (∀ (x1 : S_C), (∀ (x2 : S_C), (∀ (x3 : S_C), (∀ (x4 : (S_HC x0 x1)), (∀ (x5 : (S_HC x2 x3)), (S_HC (op_tC x0 x2) (op_tC x1 x3))))))))
axiom op_tfD : (∀ (x0 : S_D), (∀ (x1 : S_D), (∀ (x2 : S_D), (∀ (x3 : S_D), (∀ (x4 : (S_HD x0 x1)), (∀ (x5 : (S_HD x2 x3)), (S_HD (op_tD x0 x2) (op_tD x1 x3))))))))
axiom op_IC : S_C
axiom op_ID : S_D
axiom op_lC : (∀ (x0 : S_C), (S_HC (op_tC op_IC x0) x0))
axiom op_lD : (∀ (x0 : S_D), (S_HD (op_tD op_ID x0) x0))
axiom op_rC : (∀ (x0 : S_C), (S_HC (op_tC x0 op_IC) x0))
axiom op_rD : (∀ (x0 : S_D), (S_HD (op_tD x0 op_ID) x0))
axiom op_aC : (∀ (x0 : S_C), (∀ (x1 : S_C), (∀ (x2 : S_C), (S_HC (op_tC (op_tC x0 x1) x2) (op_tC x0 (op_tC x1 x2))))))
axiom op_aD : (∀ (x0 : S_D), (∀ (x1 : S_D), (∀ (x2 : S_D), (S_HD (op_tD (op_tD x0 x1) x2) (op_tD x0 (op_tD x1 x2))))))
axiom op_Delta : (∀ (x0 : S_C), (∀ (x1 : S_C), (S_HD (op_F (op_tC x0 x1)) (op_tD (op_F x0) (op_F x1)))))
axiom op_eps : (S_HD (op_F op_IC) op_ID)
axiom law_0 : (∀ (x0 : S_C), (∀ (x1 : S_C), (∀ (x2 : S_C), (∀ (x3 : (S_HC x0 x1)), (∀ (x4 : (S_HC x1 x2)), (@Eq (S_HD (op_F x0) (op_F x2)) (op_Ff x0 x2 (op_cC x0 x1 x2 x3 x4)) (op_cD (op_F x0) (op_F x1) (op_F x2) (op_Ff x0 x1 x3) (op_Ff x1 x2 x4))))))))
axiom law_5 : (∀ (x0 : S_C), (@Eq (S_HD (op_F (op_tC x0 op_IC)) (op_F x0)) (op_cD (op_F (op_tC x0 op_IC)) (op_tD (op_F x0) op_ID) (op_F x0) (op_cD (op_F (op_tC x0 op_IC)) (op_tD (op_F x0) (op_F op_IC)) (op_tD (op_F x0) op_ID) (op_Delta x0 op_IC) (op_tfD (op_F x0) (op_F x0) (op_F op_IC) op_ID (op_idD (op_F x0)) op_eps)) (op_rD (op_F x0))) (op_Ff (op_tC x0 op_IC) x0 (op_rC x0))))
theorem gat_MathMem_oplax_monoidal_functor_imp2_2_7102 : (∀ (x0 : S_C), (∀ (x1 : S_C), (∀ (x2 : (@Eq S_C (op_tC x0 x1) (op_tC x1 x0))), (∀ (x3 : S_C), (∀ (x4 : S_C), (@Eq S_C (op_tC x4 (op_tC x3 (op_tC x0 x1))) (op_tC x4 (op_tC x3 (op_tC x1 x0))))))))) := (fun (x0 : S_C) => (fun (x1 : S_C) => (fun (x2 : (@Eq S_C (op_tC x0 x1) (op_tC x1 x0))) => (fun (x3 : S_C) => (fun (x4 : S_C) => (@congrArg S_C S_C (op_tC x3 (op_tC x0 x1)) (op_tC x3 (op_tC x1 x0)) (op_tC x4) (@congrArg S_C S_C (op_tC x0 x1) (op_tC x1 x0) (op_tC x3) x2)))))))
theorem gat_MathMem_oplax_monoidal_functor_n3_0_7103 : (∀ (x0 : S_C), (∀ (x1 : S_C), (∀ (x2 : (@Eq S_C (op_tC x0 x1) (op_tC x1 x0))), (∀ (x3 : S_C), (∀ (x4 : S_C), (@Eq S_D (op_F (op_tC x4 (op_tC x3 (op_tC x0 x1)))) (op_F (op_tC x4 (op_tC x3 (op_tC x1 x0)))))))))) := (fun (x0 : S_C) => (fun (x1 : S_C) => (fun (x2 : (@Eq S_C (op_tC x0 x1) (op_tC x1 x0))) => (fun (x3 : S_C) => (fun (x4 : S_C) => (@congrArg S_C S_D (op_tC x4 (op_tC x3 (op_tC x0 x1))) (op_tC x4 (op_tC x3 (op_tC x1 x0))) op_F (gat_MathMem_oplax_monoidal_functor_imp2_2_7102 x0 x1 x2 x3 x4)))))))
theorem gat_MathMem_oplax_monoidal_functor_n3_0_9404 : (∀ (x0 : S_C), (∀ (x1 : S_C), (∀ (x2 : (@Eq S_C (op_tC x0 x1) (op_tC x1 x0))), (∀ (x3 : S_C), (∀ (x4 : S_C), (@Eq S_D (op_F (op_tC x4 (op_tC x3 (op_tC x0 x1)))) (op_F (op_tC x4 (op_tC x3 (op_tC x1 x0)))))))))) := (fun (x0 : S_C) => (fun (x1 : S_C) => (fun (x2 : (@Eq S_C (op_tC x0 x1) (op_tC x1 x0))) => (fun (x3 : S_C) => (fun (x4 : S_C) => (gat_MathMem_oplax_monoidal_functor_n3_0_7103 x0 x1 x2 x3 x4))))))
theorem gat_MathMem_oplax_monoidal_functor_n2_1_7104 : (∀ (x0 : S_C), (∀ (x1 : S_C), (∀ (x2 : (@Eq S_C (op_tC x0 x1) (op_tC x1 x0))), (∀ (x3 : S_C), (∀ (x4 : S_C), (@Eq S_D (op_F (op_tC x4 (op_tC x3 (op_tC x1 x0)))) (op_F (op_tC x4 (op_tC x3 (op_tC x0 x1)))))))))) := (fun (x0 : S_C) => (fun (x1 : S_C) => (fun (x2 : (@Eq S_C (op_tC x0 x1) (op_tC x1 x0))) => (fun (x3 : S_C) => (fun (x4 : S_C) => (gat_MathMem_oplax_monoidal_functor_n3_0_7103 x1 x0 (@Eq.symm S_C (op_tC x0 x1) (op_tC x1 x0) x2) x3 x4))))))
theorem gat_MathMem_oplax_monoidal_functor_n2_0_9303 : (∀ (x0 : S_C), (∀ (x1 : S_C), (∀ (x2 : (@Eq S_C (op_tC x0 x1) (op_tC x1 x0))), (∀ (x3 : S_C), (∀ (x4 : S_C), (@Eq S_D (op_F (op_tC x4 (op_tC x3 (op_tC x1 x0)))) (op_F (op_tC x4 (op_tC x3 (op_tC x0 x1)))))))))) := (fun (x0 : S_C) => (fun (x1 : S_C) => (fun (x2 : (@Eq S_C (op_tC x0 x1) (op_tC x1 x0))) => (fun (x3 : S_C) => (fun (x4 : S_C) => (gat_MathMem_oplax_monoidal_functor_n2_1_7104 x0 x1 x2 x3 x4))))))
theorem gat_MathMem_oplax_monoidal_functor_n3_0_7303 : (∀ (x0 : S_C), (∀ (x1 : S_C), (∀ (x2 : (@Eq S_C (op_tC x0 x1) (op_tC x1 x0))), (∀ (x3 : S_C), (∀ (x4 : S_C), (@Eq S_D (op_F (op_tC x4 (op_tC x3 (op_tC x0 x1)))) (op_F (op_tC x4 (op_tC x3 (op_tC x1 x0)))))))))) := (fun (x0 : S_C) => (fun (x1 : S_C) => (fun (x2 : (@Eq S_C (op_tC x0 x1) (op_tC x1 x0))) => (fun (x3 : S_C) => (fun (x4 : S_C) => (@congrArg S_C S_D (op_tC x4 (op_tC x3 (op_tC x0 x1))) (op_tC x4 (op_tC x3 (op_tC x1 x0))) op_F (gat_MathMem_oplax_monoidal_functor_imp2_2_7102 x0 x1 x2 x3 x4)))))))

theorem gat_MathMem_oplax_monoidal_functor_n1_0_9606 : (∀ (x0 : S_C), (@Eq (S_HD (op_F (op_tC x0 op_IC)) (op_F x0)) (op_Ff (op_tC x0 op_IC) x0 (op_rC x0)) (op_cD (op_F (op_tC x0 op_IC)) (op_tD (op_F x0) op_ID) (op_F x0) (op_cD (op_F (op_tC x0 op_IC)) (op_tD (op_F x0) (op_F op_IC)) (op_tD (op_F x0) op_ID) (op_Delta x0 op_IC) (op_tfD (op_F x0) (op_F x0) (op_F op_IC) op_ID (op_idD (op_F x0)) op_eps)) (op_rD (op_F x0))))) :=
  (fun (x0 : S_C) => (@Eq.symm (S_HD (op_F (op_tC x0 op_IC)) (op_F x0)) (op_cD (op_F (op_tC x0 op_IC)) (op_tD (op_F x0) op_ID) (op_F x0) (op_cD (op_F (op_tC x0 op_IC)) (op_tD (op_F x0) (op_F op_IC)) (op_tD (op_F x0) op_ID) (op_Delta x0 op_IC) (op_tfD (op_F x0) (op_F x0) (op_F op_IC) op_ID (op_idD (op_F x0)) op_eps)) (op_rD (op_F x0))) (op_Ff (op_tC x0 op_IC) x0 (op_rC x0)) (law_5 x0)))
