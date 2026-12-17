{-# OPTIONS --cubical --safe #-}
module MathMem.ExternalMath.MathlibBialgebra.MathlibBialgebra01ImpC34ce24f where

open import MathMem.Prelude

module _
  (S-S : (Type lzero))
  (op-comul : ((x0 : S-S) → S-S))
  (op-counit : ((x0 : S-S) → S-S))
  (op-one : S-S)
  (law-0 : ((op-counit op-one) ≡ op-one))
  (law-1 : ((op-comul op-one) ≡ op-one))
  where
  inv-Mathlib-Bialgebra-0 : (x : S-S) → S-S
  inv-Mathlib-Bialgebra-0 x = (op-counit (op-comul x))
  gat-Mathlib-Bialgebra-imp8-2-10219 : ((x0 : S-S) → ((x1 : ((op-comul (op-comul x0)) ≡ (op-comul x0))) → ((op-comul (op-comul (op-comul (op-counit (op-comul (op-comul x0)))))) ≡ (op-comul (op-comul (op-comul (op-counit (op-comul x0))))))))
  gat-Mathlib-Bialgebra-imp8-2-10219 = (λ x0 → (λ x1 → (cong op-comul (cong op-comul (cong op-comul (cong op-counit x1))))))
  gat-Mathlib-Bialgebra-n8-1-10219 : ((op-counit (op-counit (op-comul (op-counit (op-counit op-one))))) ≡ (op-counit (op-counit (op-comul (op-counit (op-counit (op-counit op-one)))))))
  gat-Mathlib-Bialgebra-n8-1-10219 = (cong op-counit (cong op-counit (cong op-comul (cong op-counit (cong op-counit (sym law-0))))))
  gat-Mathlib-Bialgebra-imp8-2-10627 : ((x0 : S-S) → ((x1 : ((op-counit x0) ≡ x0)) → ((op-counit (inv-Mathlib-Bialgebra-0 (op-comul (inv-Mathlib-Bialgebra-0 (inv-Mathlib-Bialgebra-0 x0))))) ≡ (op-counit (inv-Mathlib-Bialgebra-0 (op-comul (inv-Mathlib-Bialgebra-0 (inv-Mathlib-Bialgebra-0 (op-counit x0)))))))))
  gat-Mathlib-Bialgebra-imp8-2-10627 = (λ x0 → (λ x1 → (cong op-counit (cong inv-Mathlib-Bialgebra-0 (cong op-comul (cong inv-Mathlib-Bialgebra-0 (cong inv-Mathlib-Bialgebra-0 (sym x1))))))))
