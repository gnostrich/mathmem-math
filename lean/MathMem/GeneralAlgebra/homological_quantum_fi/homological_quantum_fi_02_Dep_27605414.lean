/-
  MathMem Formal Archive — GeneralAlgebra / homological_quantum_fi
  Theorem:      gat_MathMem_homological_quantum_fi_n1_0_9904
  Properties:   dependent-type transport
  Operators:    compD, fo, idD, unit, unitT, zu, zui (7 distinct)
  Proof depth:  2 inlined steps (2 direct, 0 lemma hop(s))
  Verifier:     Lean (version 4.28.0, x86_64-unknown-linux-gnu, commit 7e01a1bf5c70fc6167d49c345d3bf80596e9a79b, Release) (standalone, complete kernel proof)
  Source wave:  Wave 29
-/
axiom S_Ob : Type
axiom S_Hom : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), Type))
axiom S_OD : Type
axiom S_HD : (∀ (x0 : S_OD), (∀ (x1 : S_OD), Type))
axiom op_id : (∀ (x0 : S_Ob), (S_Hom x0 x0))
axiom op_compose : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : S_Ob), (∀ (x3 : (S_Hom x0 x1)), (∀ (x4 : (S_Hom x1 x2)), (S_Hom x0 x2))))))
axiom op_fo : (∀ (x0 : S_Ob), S_OD)
axiom op_fm : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : (S_Hom x0 x1)), (S_HD (op_fo x0) (op_fo x1)))))
axiom op_idD : (∀ (x0 : S_OD), (S_HD x0 x0))
axiom op_compD : (∀ (x0 : S_OD), (∀ (x1 : S_OD), (∀ (x2 : S_OD), (∀ (x3 : (S_HD x0 x1)), (∀ (x4 : (S_HD x1 x2)), (S_HD x0 x2))))))
axiom op_tens : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), S_Ob))
axiom op_unit : S_Ob
axiom op_tensT : (∀ (x0 : S_OD), (∀ (x1 : S_OD), S_OD))
axiom op_unitT : S_OD
axiom op_zm : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (S_HD (op_tensT (op_fo x0) (op_fo x1)) (op_fo (op_tens x0 x1)))))
axiom op_zmi : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (S_HD (op_fo (op_tens x0 x1)) (op_tensT (op_fo x0) (op_fo x1)))))
axiom op_zu : (S_HD op_unitT (op_fo op_unit))
axiom op_zui : (S_HD (op_fo op_unit) op_unitT)
axiom op_bra : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (S_Hom (op_tens x0 x1) (op_tens x1 x0))))
axiom op_braT : (∀ (x0 : S_OD), (∀ (x1 : S_OD), (S_HD (op_tensT x0 x1) (op_tensT x1 x0))))
axiom law_2 : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : S_Ob), (∀ (x3 : S_Ob), (∀ (x4 : (S_Hom x0 x1)), (∀ (x5 : (S_Hom x1 x2)), (∀ (x6 : (S_Hom x2 x3)), (@Eq (S_Hom x0 x3) (op_compose x0 x2 x3 (op_compose x0 x1 x2 x4 x5) x6) (op_compose x0 x1 x3 x4 (op_compose x1 x2 x3 x5 x6))))))))))
axiom law_4 : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : S_Ob), (∀ (x3 : (S_Hom x0 x1)), (∀ (x4 : (S_Hom x1 x2)), (@Eq (S_HD (op_fo x0) (op_fo x2)) (op_fm x0 x2 (op_compose x0 x1 x2 x3 x4)) (op_compD (op_fo x0) (op_fo x1) (op_fo x2) (op_fm x0 x1 x3) (op_fm x1 x2 x4))))))))
axiom law_7 : (@Eq (S_HD op_unitT op_unitT) (op_compD op_unitT (op_fo op_unit) op_unitT op_zu op_zui) (op_idD op_unitT))
axiom law_8 : (@Eq (S_HD (op_fo op_unit) (op_fo op_unit)) (op_compD (op_fo op_unit) op_unitT (op_fo op_unit) op_zui op_zu) (op_idD (op_fo op_unit)))
theorem gat_MathMem_homological_quantum_fi_imp3_2_9304 : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : (@Eq S_Ob (op_tens x0 x1) (op_tens x1 x0))), (@Eq S_OD (op_fo (op_tens x0 x1)) (op_fo (op_tens x1 x0)))))) := (fun (x0 : S_Ob) => (fun (x1 : S_Ob) => (fun (x2 : (@Eq S_Ob (op_tens x0 x1) (op_tens x1 x0))) => (@congrArg S_Ob S_OD (op_tens x0 x1) (op_tens x1 x0) op_fo x2))))
theorem gat_MathMem_homological_quantum_fi_n7_0_9812 : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : (@Eq S_Ob (op_tens x0 x1) (op_tens x1 x0))), (∀ (x3 : S_OD), (∀ (x4 : S_OD), (@Eq S_OD (op_tensT x4 (op_tensT (op_fo (op_tens x1 x0)) x3)) (op_tensT x4 (op_tensT (op_fo (op_tens x0 x1)) x3)))))))) := (fun (x0 : S_Ob) => (fun (x1 : S_Ob) => (fun (x2 : (@Eq S_Ob (op_tens x0 x1) (op_tens x1 x0))) => (fun (x3 : S_OD) => (fun (x4 : S_OD) => (@congrArg S_OD S_OD (op_tensT (op_fo (op_tens x1 x0)) x3) (op_tensT (op_fo (op_tens x0 x1)) x3) (op_tensT x4) (@congrFun S_OD (fun (_ : S_OD) => S_OD) (op_tensT (op_fo (op_tens x1 x0))) (op_tensT (op_fo (op_tens x0 x1))) (@congrArg S_OD (∀ (x5 : S_OD), S_OD) (op_fo (op_tens x1 x0)) (op_fo (op_tens x0 x1)) op_tensT (gat_MathMem_homological_quantum_fi_imp3_2_9304 x1 x0 (@Eq.symm S_Ob (op_tens x0 x1) (op_tens x1 x0) x2))) x3)))))))
theorem gat_MathMem_homological_quantum_fi_imp2_2_9303 : (∀ (x0 : S_OD), (∀ (x1 : S_OD), (∀ (x2 : (@Eq S_OD (op_tensT x0 x1) (op_tensT x1 x0))), (∀ (x3 : S_OD), (@Eq S_OD (op_tensT x3 (op_tensT x1 x0)) (op_tensT x3 (op_tensT x0 x1))))))) := (fun (x0 : S_OD) => (fun (x1 : S_OD) => (fun (x2 : (@Eq S_OD (op_tensT x0 x1) (op_tensT x1 x0))) => (fun (x3 : S_OD) => (@congrArg S_OD S_OD (op_tensT x1 x0) (op_tensT x0 x1) (op_tensT x3) (@Eq.symm S_OD (op_tensT x0 x1) (op_tensT x1 x0) x2))))))

theorem gat_MathMem_homological_quantum_fi_n1_0_9904 : (@Eq (S_HD (op_fo op_unit) (op_fo op_unit)) (op_idD (op_fo op_unit)) (op_compD (op_fo op_unit) op_unitT (op_fo op_unit) op_zui op_zu)) :=
  (@Eq.symm (S_HD (op_fo op_unit) (op_fo op_unit)) (op_compD (op_fo op_unit) op_unitT (op_fo op_unit) op_zui op_zu) (op_idD (op_fo op_unit)) law_8)
