/-
  MathMem Formal Archive — ExternalMath / OAI_ConePicture_Data
  Theorem:      gat_OAI_ConePicture_Data_w25_0
  Properties:   equational identity
  Operators:    dart, inv, label, partner (4 distinct)
  Proof depth:  5 inlined steps (5 direct, 0 lemma hop(s))
  Verifier:     Lean (version 4.28.0, x86_64-unknown-linux-gnu, commit 7e01a1bf5c70fc6167d49c345d3bf80596e9a79b, Release) (standalone, complete kernel proof)
  Source wave:  Wave 31
-/
axiom S_S : Type
axiom op_dart : (∀ (x0 : S_S), S_S)
axiom op_inv : (∀ (x0 : S_S), S_S)
axiom op_label : (∀ (x0 : S_S), S_S)
axiom op_partner : (∀ (x0 : S_S), S_S)
axiom law_0 : (∀ (x0 : S_S), (@Eq S_S (op_label (op_dart (op_partner x0))) (op_inv (op_label (op_dart x0)))))

theorem gat_OAI_ConePicture_Data_w25_0 : (∀ (x0 : S_S), (@Eq S_S (op_inv (op_dart (op_partner (op_label (op_dart (op_partner x0)))))) (op_inv (op_dart (op_partner (op_inv (op_label (op_dart x0)))))))) :=
  (fun (x0 : S_S) => (@congrArg S_S S_S (op_dart (op_partner (op_label (op_dart (op_partner x0))))) (op_dart (op_partner (op_inv (op_label (op_dart x0))))) op_inv (@congrArg S_S S_S (op_partner (op_label (op_dart (op_partner x0)))) (op_partner (op_inv (op_label (op_dart x0)))) op_dart (@congrArg S_S S_S (op_label (op_dart (op_partner x0))) (op_inv (op_label (op_dart x0))) op_partner (law_0 x0)))))
