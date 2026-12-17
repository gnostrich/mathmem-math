/-
  MathMem Formal Archive — ExternalMath / Mathlib_Bialgebra
  Theorem:      gat_Mathlib_Bialgebra_imp8_2_10627
  Properties:   implicational (∀/→), multi-hop / helper
  Operators:    comul, counit (2 distinct)
  Proof depth:  25 inlined steps (25 direct, 1 lemma hop(s))
  Verifier:     Lean (version 4.28.0, x86_64-unknown-linux-gnu, commit 7e01a1bf5c70fc6167d49c345d3bf80596e9a79b, Release) (standalone, complete kernel proof)
  Source wave:  Wave 36
-/
axiom S_S : Type
axiom op_comul : (∀ (x0 : S_S), S_S)
axiom op_counit : (∀ (x0 : S_S), S_S)
axiom op_one : S_S
axiom law_0 : (@Eq S_S (op_counit op_one) op_one)
axiom law_1 : (@Eq S_S (op_comul op_one) op_one)
theorem gat_Mathlib_Bialgebra_imp8_2_10219 : (∀ (x0 : S_S), (∀ (x1 : (@Eq S_S (op_comul (op_comul x0)) (op_comul x0))), (@Eq S_S (op_comul (op_comul (op_comul (op_counit (op_comul (op_comul x0)))))) (op_comul (op_comul (op_comul (op_counit (op_comul x0)))))))) := (fun (x0 : S_S) => (fun (x1 : (@Eq S_S (op_comul (op_comul x0)) (op_comul x0))) => (@congrArg S_S S_S (op_comul (op_comul (op_counit (op_comul (op_comul x0))))) (op_comul (op_comul (op_counit (op_comul x0)))) op_comul (@congrArg S_S S_S (op_comul (op_counit (op_comul (op_comul x0)))) (op_comul (op_counit (op_comul x0))) op_comul (@congrArg S_S S_S (op_counit (op_comul (op_comul x0))) (op_counit (op_comul x0)) op_comul (@congrArg S_S S_S (op_comul (op_comul x0)) (op_comul x0) op_counit x1))))))
theorem gat_Mathlib_Bialgebra_n8_1_10219 : (@Eq S_S (op_counit (op_counit (op_comul (op_counit (op_counit op_one))))) (op_counit (op_counit (op_comul (op_counit (op_counit (op_counit op_one))))))) := (@congrArg S_S S_S (op_counit (op_comul (op_counit (op_counit op_one)))) (op_counit (op_comul (op_counit (op_counit (op_counit op_one))))) op_counit (@congrArg S_S S_S (op_comul (op_counit (op_counit op_one))) (op_comul (op_counit (op_counit (op_counit op_one)))) op_counit (@congrArg S_S S_S (op_counit (op_counit op_one)) (op_counit (op_counit (op_counit op_one))) op_comul (@congrArg S_S S_S (op_counit op_one) (op_counit (op_counit op_one)) op_counit (@congrArg S_S S_S op_one (op_counit op_one) op_counit (@Eq.symm S_S (op_counit op_one) op_one law_0))))))
@[reducible] noncomputable def inv_Mathlib_Bialgebra_0 (x : S_S) : S_S := op_counit (op_comul x)

theorem gat_Mathlib_Bialgebra_imp8_2_10627 : (∀ (x0 : S_S), (∀ (x1 : (@Eq S_S (op_counit x0) x0)), (@Eq S_S (op_counit (inv_Mathlib_Bialgebra_0 (op_comul (inv_Mathlib_Bialgebra_0 (inv_Mathlib_Bialgebra_0 x0))))) (op_counit (inv_Mathlib_Bialgebra_0 (op_comul (inv_Mathlib_Bialgebra_0 (inv_Mathlib_Bialgebra_0 (op_counit x0))))))))) :=
  (fun (x0 : S_S) => (fun (x1 : (@Eq S_S (op_counit x0) x0)) => (@congrArg S_S S_S (inv_Mathlib_Bialgebra_0 (op_comul (inv_Mathlib_Bialgebra_0 (inv_Mathlib_Bialgebra_0 x0)))) (inv_Mathlib_Bialgebra_0 (op_comul (inv_Mathlib_Bialgebra_0 (inv_Mathlib_Bialgebra_0 (op_counit x0))))) op_counit (@congrArg S_S S_S (op_comul (inv_Mathlib_Bialgebra_0 (inv_Mathlib_Bialgebra_0 x0))) (op_comul (inv_Mathlib_Bialgebra_0 (inv_Mathlib_Bialgebra_0 (op_counit x0)))) inv_Mathlib_Bialgebra_0 (@congrArg S_S S_S (inv_Mathlib_Bialgebra_0 (inv_Mathlib_Bialgebra_0 x0)) (inv_Mathlib_Bialgebra_0 (inv_Mathlib_Bialgebra_0 (op_counit x0))) op_comul (@congrArg S_S S_S (inv_Mathlib_Bialgebra_0 x0) (inv_Mathlib_Bialgebra_0 (op_counit x0)) inv_Mathlib_Bialgebra_0 (@congrArg S_S S_S x0 (op_counit x0) inv_Mathlib_Bialgebra_0 (@Eq.symm S_S (op_counit x0) x0 x1))))))))
