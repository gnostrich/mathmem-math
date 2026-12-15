/-
  MathMem Formal Archive — ExternalMath / OAI_ModuleWitness
  Theorem:      gat_OAI_ModuleWitness_w25_0
  Properties:   equational identity
  Operators:    d, oddOp, zero (3 distinct)
  Proof depth:  5 inlined steps (5 direct, 0 lemma hop(s))
  Verifier:     Lean (version 4.28.0, x86_64-unknown-linux-gnu, commit 7e01a1bf5c70fc6167d49c345d3bf80596e9a79b, Release) (standalone, complete kernel proof)
  Source wave:  Wave 31
-/
axiom S_S : Type
axiom op_d : (∀ (x0 : S_S), S_S)
axiom op_oddOp : (∀ (x0 : S_S), S_S)
axiom op_zero : S_S
axiom law_0 : (∀ (x0 : S_S), (@Eq S_S (op_d x0) op_zero))
axiom law_1 : (∀ (x0 : S_S), (∀ (x1 : S_S), (@Eq S_S (op_d x0) (op_oddOp x1))))

theorem gat_OAI_ModuleWitness_w25_0 : (∀ (x0 : S_S), (@Eq S_S (op_oddOp (op_oddOp op_zero)) (op_oddOp (op_oddOp (op_d x0))))) :=
  (fun (x0 : S_S) => (@congrArg S_S S_S (op_oddOp op_zero) (op_oddOp (op_d x0)) op_oddOp (@congrArg S_S S_S op_zero (op_d x0) op_oddOp (@Eq.symm S_S (op_d x0) op_zero (law_0 x0)))))
