/-
  MathMem Formal Archive — ExternalMath / OAI_PictureChains_Lift
  Theorem:      gat_OAI_PictureChains_Lift_w25_1
  Properties:   equational identity
  Operators:    dart, eval, label, mul, partner, position, rotation (7 distinct)
  Proof depth:  7 inlined steps (7 direct, 0 lemma hop(s))
  Verifier:     Lean (version 4.28.0, x86_64-unknown-linux-gnu, commit 7e01a1bf5c70fc6167d49c345d3bf80596e9a79b, Release) (standalone, complete kernel proof)
  Source wave:  Wave 31
-/
axiom S_S : Type
axiom op_dart : (∀ (x0 : S_S), S_S)
axiom op_eval : (∀ (x0 : S_S), S_S)
axiom op_label : (∀ (x0 : S_S), S_S)
axiom op_mul : (∀ (x0 : S_S), (∀ (x1 : S_S), S_S))
axiom op_partner : (∀ (x0 : S_S), S_S)
axiom op_position : (∀ (x0 : S_S), S_S)
axiom op_rotation : (∀ (x0 : S_S), S_S)
axiom law_0 : (∀ (x0 : S_S), (@Eq S_S (op_position (op_rotation x0)) (op_mul (op_position x0) (op_eval (op_label (op_dart x0))))))
axiom law_1 : (∀ (x0 : S_S), (@Eq S_S (op_position (op_partner x0)) (op_mul (op_position x0) (op_eval (op_label (op_dart x0))))))

theorem gat_OAI_PictureChains_Lift_w25_1 : (∀ (x0 : S_S), (@Eq S_S (op_mul (op_position (op_position (op_rotation x0))) (op_eval (op_label (op_dart (op_position (op_rotation x0)))))) (op_position (op_partner (op_mul (op_position x0) (op_eval (op_label (op_dart x0)))))))) :=
  (fun (x0 : S_S) => (@Eq.trans S_S (op_mul (op_position (op_position (op_rotation x0))) (op_eval (op_label (op_dart (op_position (op_rotation x0)))))) (op_position (op_partner (op_position (op_rotation x0)))) (op_position (op_partner (op_mul (op_position x0) (op_eval (op_label (op_dart x0)))))) (@Eq.symm S_S (op_position (op_partner (op_position (op_rotation x0)))) (op_mul (op_position (op_position (op_rotation x0))) (op_eval (op_label (op_dart (op_position (op_rotation x0)))))) (law_1 (op_position (op_rotation x0)))) (@congrArg S_S S_S (op_partner (op_position (op_rotation x0))) (op_partner (op_mul (op_position x0) (op_eval (op_label (op_dart x0))))) op_position (@congrArg S_S S_S (op_position (op_rotation x0)) (op_mul (op_position x0) (op_eval (op_label (op_dart x0)))) op_partner (law_0 x0)))))
