/-
  MathMem Formal Archive — GeneralAlgebra / idempotent_monoidal_fu
  Theorem:      gat_MathMem_idempotent_monoidal_fu_n1_1_9302
  Properties:   dependent-type transport
  Operators:    F, Ff, compC, compD (4 distinct)
  Proof depth:  3 inlined steps (3 direct, 0 lemma hop(s))
  Verifier:     Lean (version 4.28.0, x86_64-unknown-linux-gnu, commit 7e01a1bf5c70fc6167d49c345d3bf80596e9a79b, Release) (standalone, complete kernel proof)
  Source wave:  Wave 23
-/
axiom S_ObC : Type
axiom S_HomC : (∀ (x0 : S_ObC), (∀ (x1 : S_ObC), Type))
axiom S_ObD : Type
axiom S_HomD : (∀ (x0 : S_ObD), (∀ (x1 : S_ObD), Type))
axiom op_idC : (∀ (x0 : S_ObC), (S_HomC x0 x0))
axiom op_compC : (∀ (x0 : S_ObC), (∀ (x1 : S_ObC), (∀ (x2 : S_ObC), (∀ (x3 : (S_HomC x0 x1)), (∀ (x4 : (S_HomC x1 x2)), (S_HomC x0 x2))))))
axiom op_idD : (∀ (x0 : S_ObD), (S_HomD x0 x0))
axiom op_compD : (∀ (x0 : S_ObD), (∀ (x1 : S_ObD), (∀ (x2 : S_ObD), (∀ (x3 : (S_HomD x0 x1)), (∀ (x4 : (S_HomD x1 x2)), (S_HomD x0 x2))))))
axiom op_tC : (∀ (x0 : S_ObC), (∀ (x1 : S_ObC), S_ObC))
axiom op_tD : (∀ (x0 : S_ObD), (∀ (x1 : S_ObD), S_ObD))
axiom op_tCf : (∀ (x0 : S_ObC), (∀ (x1 : S_ObC), (∀ (x2 : S_ObC), (∀ (x3 : S_ObC), (∀ (x4 : (S_HomC x0 x1)), (∀ (x5 : (S_HomC x2 x3)), (S_HomC (op_tC x0 x2) (op_tC x1 x3))))))))
axiom op_tDf : (∀ (x0 : S_ObD), (∀ (x1 : S_ObD), (∀ (x2 : S_ObD), (∀ (x3 : S_ObD), (∀ (x4 : (S_HomD x0 x1)), (∀ (x5 : (S_HomD x2 x3)), (S_HomD (op_tD x0 x2) (op_tD x1 x3))))))))
axiom op_uC : S_ObC
axiom op_uD : S_ObD
axiom op_aC : (∀ (x0 : S_ObC), (∀ (x1 : S_ObC), (∀ (x2 : S_ObC), (S_HomC (op_tC (op_tC x0 x1) x2) (op_tC x0 (op_tC x1 x2))))))
axiom op_aD : (∀ (x0 : S_ObD), (∀ (x1 : S_ObD), (∀ (x2 : S_ObD), (S_HomD (op_tD (op_tD x0 x1) x2) (op_tD x0 (op_tD x1 x2))))))
axiom op_lC : (∀ (x0 : S_ObC), (S_HomC (op_tC op_uC x0) x0))
axiom op_lD : (∀ (x0 : S_ObD), (S_HomD (op_tD op_uD x0) x0))
axiom op_rC : (∀ (x0 : S_ObC), (S_HomC (op_tC x0 op_uC) x0))
axiom op_rD : (∀ (x0 : S_ObD), (S_HomD (op_tD x0 op_uD) x0))
axiom op_F : (∀ (x0 : S_ObC), S_ObD)
axiom op_Ff : (∀ (x0 : S_ObC), (∀ (x1 : S_ObC), (∀ (x2 : (S_HomC x0 x1)), (S_HomD (op_F x0) (op_F x1)))))
axiom op_eta : (S_HomD op_uD (op_F op_uC))
axiom op_mu : (∀ (x0 : S_ObC), (∀ (x1 : S_ObC), (S_HomD (op_tD (op_F x0) (op_F x1)) (op_F (op_tC x0 x1)))))
axiom op_diagC : (∀ (x0 : S_ObC), (S_HomC x0 (op_tC x0 x0)))
axiom op_diagD : (∀ (x0 : S_ObD), (S_HomD x0 (op_tD x0 x0)))
axiom law_2 : (∀ (x0 : S_ObC), (∀ (x1 : S_ObC), (∀ (x2 : S_ObC), (∀ (x3 : S_ObC), (∀ (x4 : (S_HomC x0 x1)), (∀ (x5 : (S_HomC x1 x2)), (∀ (x6 : (S_HomC x2 x3)), (@Eq (S_HomC x0 x3) (op_compC x0 x2 x3 (op_compC x0 x1 x2 x4 x5) x6) (op_compC x0 x1 x3 x4 (op_compC x1 x2 x3 x5 x6))))))))))
axiom law_5 : (∀ (x0 : S_ObD), (∀ (x1 : S_ObD), (∀ (x2 : S_ObD), (∀ (x3 : S_ObD), (∀ (x4 : (S_HomD x0 x1)), (∀ (x5 : (S_HomD x1 x2)), (∀ (x6 : (S_HomD x2 x3)), (@Eq (S_HomD x0 x3) (op_compD x0 x2 x3 (op_compD x0 x1 x2 x4 x5) x6) (op_compD x0 x1 x3 x4 (op_compD x1 x2 x3 x5 x6))))))))))
axiom law_8 : (∀ (x0 : S_ObC), (∀ (x1 : S_ObC), (∀ (x2 : S_ObC), (∀ (x3 : S_ObC), (∀ (x4 : S_ObC), (∀ (x5 : S_ObC), (∀ (x6 : (S_HomC x0 x1)), (∀ (x7 : (S_HomC x1 x2)), (∀ (x8 : (S_HomC x3 x4)), (∀ (x9 : (S_HomC x4 x5)), (@Eq (S_HomC (op_tC x0 x3) (op_tC x2 x5)) (op_tCf x0 x2 x3 x5 (op_compC x0 x1 x2 x6 x7) (op_compC x3 x4 x5 x8 x9)) (op_compC (op_tC x0 x3) (op_tC x1 x4) (op_tC x2 x5) (op_tCf x0 x1 x3 x4 x6 x8) (op_tCf x1 x2 x4 x5 x7 x9)))))))))))))
axiom law_9 : (∀ (x0 : S_ObD), (∀ (x1 : S_ObD), (∀ (x2 : S_ObD), (∀ (x3 : S_ObD), (∀ (x4 : S_ObD), (∀ (x5 : S_ObD), (∀ (x6 : (S_HomD x0 x1)), (∀ (x7 : (S_HomD x1 x2)), (∀ (x8 : (S_HomD x3 x4)), (∀ (x9 : (S_HomD x4 x5)), (@Eq (S_HomD (op_tD x0 x3) (op_tD x2 x5)) (op_tDf x0 x2 x3 x5 (op_compD x0 x1 x2 x6 x7) (op_compD x3 x4 x5 x8 x9)) (op_compD (op_tD x0 x3) (op_tD x1 x4) (op_tD x2 x5) (op_tDf x0 x1 x3 x4 x6 x8) (op_tDf x1 x2 x4 x5 x7 x9)))))))))))))
axiom law_15 : (∀ (x0 : S_ObC), (∀ (x1 : S_ObC), (∀ (x2 : S_ObC), (∀ (x3 : (S_HomC x0 x1)), (∀ (x4 : (S_HomC x1 x2)), (@Eq (S_HomD (op_F x0) (op_F x2)) (op_Ff x0 x2 (op_compC x0 x1 x2 x3 x4)) (op_compD (op_F x0) (op_F x1) (op_F x2) (op_Ff x0 x1 x3) (op_Ff x1 x2 x4))))))))
theorem xfer_MathMem_idempotent_monoidal_fu_56acf907 : (∀ (x0 : S_ObD), (∀ (x1 : S_ObD), (∀ (x2 : (@Eq S_ObD (op_tD x0 x1) (op_tD x1 x0))), (∀ (x3 : S_ObD), (∀ (x4 : S_ObD), (∀ (x5 : S_ObD), (@Eq S_ObD (op_tD x5 (op_tD x4 (op_tD x3 (op_tD x1 x0)))) (op_tD x5 (op_tD x4 (op_tD x3 (op_tD x0 x1))))))))))) := (fun (x0 : S_ObD) => (fun (x1 : S_ObD) => (fun (x2 : (@Eq S_ObD (op_tD x0 x1) (op_tD x1 x0))) => (fun (x3 : S_ObD) => (fun (x4 : S_ObD) => (fun (x5 : S_ObD) => (@congrArg S_ObD S_ObD (op_tD x4 (op_tD x3 (op_tD x1 x0))) (op_tD x4 (op_tD x3 (op_tD x0 x1))) (op_tD x5) (@congrArg S_ObD S_ObD (op_tD x3 (op_tD x1 x0)) (op_tD x3 (op_tD x0 x1)) (op_tD x4) (@congrArg S_ObD S_ObD (op_tD x1 x0) (op_tD x0 x1) (op_tD x3) (@Eq.symm S_ObD (op_tD x0 x1) (op_tD x1 x0) x2))))))))))
theorem xfer_MathMem_idempotent_monoidal_fu_4ee0c09e : (∀ (x0 : S_ObD), (∀ (x1 : S_ObD), (∀ (x2 : (@Eq S_ObD (op_tD x0 x1) (op_tD x1 x0))), (∀ (x3 : S_ObD), (∀ (x4 : S_ObD), (@Eq S_ObD (op_tD x4 (op_tD x3 (op_tD x0 x1))) (op_tD x4 (op_tD x3 (op_tD x1 x0))))))))) := (fun (x0 : S_ObD) => (fun (x1 : S_ObD) => (fun (x2 : (@Eq S_ObD (op_tD x0 x1) (op_tD x1 x0))) => (fun (x3 : S_ObD) => (fun (x4 : S_ObD) => (@congrArg S_ObD S_ObD (op_tD x3 (op_tD x0 x1)) (op_tD x3 (op_tD x1 x0)) (op_tD x4) (@congrArg S_ObD S_ObD (op_tD x0 x1) (op_tD x1 x0) (op_tD x3) x2)))))))
theorem gat_MathMem_idempotent_monoidal_fu_imp4_2_7106 : (∀ (x0 : S_ObD), (∀ (x1 : S_ObD), (∀ (x2 : (@Eq S_ObD (op_tD x0 x1) (op_tD x1 x0))), (∀ (x3 : S_ObD), (∀ (x4 : S_ObD), (∀ (x5 : S_ObD), (@Eq S_ObD (op_tD x5 (op_tD x4 (op_tD x3 (op_tD x1 x0)))) (op_tD x5 (op_tD x4 (op_tD x3 (op_tD x0 x1))))))))))) := (fun (x0 : S_ObD) => (fun (x1 : S_ObD) => (fun (x2 : (@Eq S_ObD (op_tD x0 x1) (op_tD x1 x0))) => (fun (x3 : S_ObD) => (fun (x4 : S_ObD) => (fun (x5 : S_ObD) => (@congrArg S_ObD S_ObD (op_tD x4 (op_tD x3 (op_tD x1 x0))) (op_tD x4 (op_tD x3 (op_tD x0 x1))) (op_tD x5) (@congrArg S_ObD S_ObD (op_tD x3 (op_tD x1 x0)) (op_tD x3 (op_tD x0 x1)) (op_tD x4) (@congrArg S_ObD S_ObD (op_tD x1 x0) (op_tD x0 x1) (op_tD x3) (@Eq.symm S_ObD (op_tD x0 x1) (op_tD x1 x0) x2))))))))))

theorem gat_MathMem_idempotent_monoidal_fu_n1_1_9302 : (∀ (x0 : S_ObC), (∀ (x1 : S_ObC), (∀ (x2 : S_ObC), (∀ (x3 : (S_HomC x0 x1)), (∀ (x4 : (S_HomC x1 x2)), (@Eq (S_HomD (op_F x0) (op_F x2)) (op_compD (op_F x0) (op_F x1) (op_F x2) (op_Ff x0 x1 x3) (op_Ff x1 x2 x4)) (op_Ff x0 x2 (op_compC x0 x1 x2 x3 x4)))))))) :=
  (fun (x0 : S_ObC) => (fun (x1 : S_ObC) => (fun (x2 : S_ObC) => (fun (x3 : (S_HomC x0 x1)) => (fun (x4 : (S_HomC x1 x2)) => (@Eq.trans (S_HomD (op_F x0) (op_F x2)) (op_compD (op_F x0) (op_F x1) (op_F x2) (op_Ff x0 x1 x3) (op_Ff x1 x2 x4)) (op_Ff x0 x2 (op_compC x0 x1 x2 x3 x4)) (op_Ff x0 x2 (op_compC x0 x1 x2 x3 x4)) (@Eq.symm (S_HomD (op_F x0) (op_F x2)) (op_Ff x0 x2 (op_compC x0 x1 x2 x3 x4)) (op_compD (op_F x0) (op_F x1) (op_F x2) (op_Ff x0 x1 x3) (op_Ff x1 x2 x4)) (law_15 x0 x1 x2 x3 x4)) (@Eq.refl (S_HomD (op_F x0) (op_F x2)) (op_Ff x0 x2 (op_compC x0 x1 x2 x3 x4)))))))))
