/-
  MathMem Formal Archive — GeneralAlgebra / Dugger_s_theorem
  Theorem:      gat_MathMem_Dugger_s_theorem_n1_0_10628
  Properties:   dependent-type transport, multi-hop / helper
  Operators:    Lf, Lloc, yof, yoinv (4 distinct)
  Proof depth:  10 inlined steps (4 direct, 1 lemma hop(s))
  Verifier:     Lean (version 4.28.0, x86_64-unknown-linux-gnu, commit 7e01a1bf5c70fc6167d49c345d3bf80596e9a79b, Release) (standalone, complete kernel proof)
  Source wave:  Wave 36
-/
axiom S_Ob : Type
axiom S_Hom : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), Type))
axiom S_W : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : (S_Hom x0 x1)), Type)))
axiom S_Psh : Type
axiom S_PHom : (∀ (x0 : S_Psh), (∀ (x1 : S_Psh), Type))
axiom S_Model : Type
axiom op_id : (∀ (x0 : S_Ob), (S_Hom x0 x0))
axiom op_compose : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : S_Ob), (∀ (x3 : (S_Hom x0 x1)), (∀ (x4 : (S_Hom x1 x2)), (S_Hom x0 x2))))))
axiom op_yo : (∀ (x0 : S_Ob), S_Psh)
axiom op_yof : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : (S_Hom x0 x1)), (S_PHom (op_yo x0) (op_yo x1)))))
axiom op_pid : (∀ (x0 : S_Psh), (S_PHom x0 x0))
axiom op_pcomp : (∀ (x0 : S_Psh), (∀ (x1 : S_Psh), (∀ (x2 : S_Psh), (∀ (x3 : (S_PHom x0 x1)), (∀ (x4 : (S_PHom x1 x2)), (S_PHom x0 x2))))))
axiom op_yoinv : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : (S_PHom (op_yo x0) (op_yo x1))), (S_Hom x0 x1))))
axiom op_Cmod : S_Model
axiom op_Lmod : S_Model
axiom op_Lloc : (∀ (x0 : S_Ob), S_Ob)
axiom op_unit : (∀ (x0 : S_Ob), (S_Hom x0 (op_Lloc x0)))
axiom op_Lf : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : (S_Hom x0 x1)), (S_Hom (op_Lloc x0) (op_Lloc x1)))))
axiom law_2 : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : S_Ob), (∀ (x3 : S_Ob), (∀ (x4 : (S_Hom x0 x1)), (∀ (x5 : (S_Hom x1 x2)), (∀ (x6 : (S_Hom x2 x3)), (@Eq (S_Hom x0 x3) (op_compose x0 x2 x3 (op_compose x0 x1 x2 x4 x5) x6) (op_compose x0 x1 x3 x4 (op_compose x1 x2 x3 x5 x6))))))))))
axiom law_3 : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : S_Ob), (∀ (x3 : (S_Hom x0 x1)), (∀ (x4 : (S_Hom x1 x2)), (@Eq (S_PHom (op_yo x0) (op_yo x2)) (op_yof x0 x2 (op_compose x0 x1 x2 x3 x4)) (op_pcomp (op_yo x0) (op_yo x1) (op_yo x2) (op_yof x0 x1 x3) (op_yof x1 x2 x4))))))))
axiom law_5 : (∀ (x0 : S_Psh), (∀ (x1 : S_Psh), (∀ (x2 : S_Psh), (∀ (x3 : S_Psh), (∀ (x4 : (S_PHom x0 x1)), (∀ (x5 : (S_PHom x1 x2)), (∀ (x6 : (S_PHom x2 x3)), (@Eq (S_PHom x0 x3) (op_pcomp x0 x2 x3 (op_pcomp x0 x1 x2 x4 x5) x6) (op_pcomp x0 x1 x3 x4 (op_pcomp x1 x2 x3 x5 x6))))))))))
axiom law_6 : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : (S_Hom x0 x1)), (@Eq (S_Hom x0 x1) (op_yoinv x0 x1 (op_yof x0 x1 x2)) x2))))
theorem gat_MathMem_Dugger_s_theorem_n1_0_10527 : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : (S_Hom x0 x1)), (@Eq (S_Hom (op_Lloc x0) (op_Lloc x1)) (op_Lf x0 x1 x2) (op_Lf x0 x1 (op_yoinv x0 x1 (op_yof x0 x1 x2))))))) := (fun (x0 : S_Ob) => (fun (x1 : S_Ob) => (fun (x2 : (S_Hom x0 x1)) => (@congrArg (S_Hom x0 x1) (S_Hom (op_Lloc x0) (op_Lloc x1)) x2 (op_yoinv x0 x1 (op_yof x0 x1 x2)) (op_Lf x0 x1) (@Eq.symm (S_Hom x0 x1) (op_yoinv x0 x1 (op_yof x0 x1 x2)) x2 (law_6 x0 x1 x2))))))
theorem gat_MathMem_Dugger_s_theorem_n3_1_10220 : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : (S_Hom x0 x1)), (@Eq (S_Hom (op_Lloc x0) (op_Lloc x1)) (op_Lf x0 x1 (op_yoinv x0 x1 (op_yof x0 x1 x2))) (op_Lf x0 x1 x2))))) := (fun (x0 : S_Ob) => (fun (x1 : S_Ob) => (fun (x2 : (S_Hom x0 x1)) => (@congrArg (S_Hom x0 x1) (S_Hom (op_Lloc x0) (op_Lloc x1)) (op_yoinv x0 x1 (op_yof x0 x1 x2)) x2 (op_Lf x0 x1) (law_6 x0 x1 x2)))))

theorem gat_MathMem_Dugger_s_theorem_n1_0_10628 : (∀ (x0 : S_Ob), (∀ (x1 : S_Ob), (∀ (x2 : (S_Hom x0 x1)), (@Eq (S_Hom (op_Lloc x0) (op_Lloc x1)) (op_Lf x0 x1 x2) (op_Lf x0 x1 (op_yoinv x0 x1 (op_yof x0 x1 x2))))))) :=
  (fun (x0 : S_Ob) => (fun (x1 : S_Ob) => (fun (x2 : (S_Hom x0 x1)) => (gat_MathMem_Dugger_s_theorem_n1_0_10527 x0 x1 x2))))
