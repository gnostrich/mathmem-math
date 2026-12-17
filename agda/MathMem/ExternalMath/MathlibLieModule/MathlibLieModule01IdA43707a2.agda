{-# OPTIONS --cubical --safe #-}
module MathMem.ExternalMath.MathlibLieModule.MathlibLieModule01IdA43707a2 where

open import MathMem.Prelude

module _
  (S-S : (Type lzero))
  (op-bracket : ((x0 : S-S) → ((x1 : S-S) → S-S)))
  (op-smul : ((x0 : S-S) → ((x1 : S-S) → S-S)))
  (law-0 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((op-bracket (op-smul x0 x1) x2) ≡ (op-smul x0 (op-bracket x1 x2)))))))
  (law-1 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((op-bracket x0 (op-smul x1 x2)) ≡ (op-smul x1 (op-bracket x0 x2)))))))
  where
  gat-Mathlib-LieModule-imp8-2-10527 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : ((op-bracket x0 x1) ≡ (op-bracket x1 x0))) → ((x3 : S-S) → ((x4 : S-S) → ((op-bracket x0 (op-smul x4 (op-smul x3 x1))) ≡ (op-smul x4 (op-smul x3 (op-bracket x1 x0)))))))))
  gat-Mathlib-LieModule-imp8-2-10527 = (λ x0 → (λ x1 → (λ x2 → (λ x3 → (λ x4 → ((law-1 x0 x4 (op-smul x3 x1)) ∙ (cong (op-smul x4) ((law-1 x0 x3 x1) ∙ (cong (op-smul x3) x2)))))))))
  gat-Mathlib-LieModule-n8-1-10527 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((x3 : S-S) → ((op-bracket (op-smul x3 (op-smul (op-bracket x0 (op-smul x1 x2)) x0)) x2) ≡ (op-smul x3 (op-bracket (op-smul (op-bracket (op-smul x1 x0) x2) x0) x2)))))))
  gat-Mathlib-LieModule-n8-1-10527 = (λ x0 → (λ x1 → (λ x2 → (λ x3 → ((law-0 x3 (op-smul (op-bracket x0 (op-smul x1 x2)) x0) x2) ∙ (cong (op-smul x3) (cong (λ f → f x2) (cong op-bracket (cong (λ f → f x0) (cong op-smul (sym (transport (cong (λ y-eq → (op-bracket (op-smul x1 x0) x2) ≡ y-eq) (sym (law-1 x0 x1 x2))) (law-0 x1 x0 x2)))))))))))))
  gat-Mathlib-LieModule-n8-0-7026 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((x3 : S-S) → ((op-smul x3 (op-bracket (op-smul (op-bracket (op-smul x0 x1) x2) x1) x2)) ≡ (op-smul x3 (op-smul (op-bracket (op-smul x0 x1) x2) (op-bracket x1 x2))))))))
  gat-Mathlib-LieModule-n8-0-7026 = (λ x0 → (λ x1 → (λ x2 → (λ x3 → (cong (op-smul x3) (law-0 (op-bracket (op-smul x0 x1) x2) x1 x2))))))
  gat-Mathlib-LieModule-imp8-2-10220 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : ((op-bracket x0 x1) ≡ (op-bracket x1 x0))) → ((x3 : S-S) → ((x4 : S-S) → ((x5 : S-S) → ((op-smul x5 (op-smul x4 (op-bracket x3 (op-bracket x0 x1)))) ≡ (op-bracket (op-smul x5 x3) (op-bracket (op-smul x4 x1) x0)))))))))
  gat-Mathlib-LieModule-imp8-2-10220 = (λ x0 → (λ x1 → (λ x2 → (λ x3 → (λ x4 → (λ x5 → (sym ((law-0 x5 x3 (op-bracket (op-smul x4 x1) x0)) ∙ (cong (op-smul x5) (transport (cong (λ y-eq → (op-bracket x3 (op-bracket (op-smul x4 x1) x0)) ≡ y-eq) (law-1 x3 x4 (op-bracket x0 x1))) (cong (op-bracket x3) ((law-0 x4 x1 x0) ∙ (cong (op-smul x4) (sym x2))))))))))))))
  gat-Mathlib-LieModule-n8-1-10220 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((x3 : S-S) → ((op-smul x3 (op-smul (op-smul x0 (op-bracket x1 x2)) (op-bracket x1 x2))) ≡ (op-smul x3 (op-bracket (op-smul (op-bracket (op-smul x0 x1) x2) x1) x2)))))))
  gat-Mathlib-LieModule-n8-1-10220 = (λ x0 → (λ x1 → (λ x2 → (λ x3 → (cong (op-smul x3) ((sym (law-0 (op-smul x0 (op-bracket x1 x2)) x1 x2)) ∙ (cong (λ f → f x2) (cong op-bracket (cong (λ f → f x1) (cong op-smul (sym (law-0 x0 x1 x2))))))))))))
  gat-Mathlib-LieModule-n8-0-10220 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((x3 : S-S) → ((op-bracket x0 (op-smul x3 (op-smul (op-bracket x0 (op-smul x1 x2)) x2))) ≡ (op-smul x3 (op-bracket (op-smul (op-bracket x0 (op-smul x1 x2)) x0) x2)))))))
  gat-Mathlib-LieModule-n8-0-10220 = (λ x0 → (λ x1 → (λ x2 → (λ x3 → ((law-1 x0 x3 (op-smul (op-bracket x0 (op-smul x1 x2)) x2)) ∙ (cong (op-smul x3) (sym (transport (cong (λ y-eq → (op-bracket (op-smul (op-bracket x0 (op-smul x1 x2)) x0) x2) ≡ y-eq) (sym (law-1 x0 (op-bracket x0 (op-smul x1 x2)) x2))) (law-0 (op-bracket x0 (op-smul x1 x2)) x0 x2)))))))))
  gat-Mathlib-LieModule-n8-0-10628 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((x3 : S-S) → ((op-bracket (op-smul (op-bracket (op-smul x1 x0) x2) x0) (op-smul x3 x2)) ≡ (op-bracket (op-smul x3 (op-smul (op-smul x1 (op-bracket x0 x2)) x0)) x2))))))
  gat-Mathlib-LieModule-n8-0-10628 = (λ x0 → (λ x1 → (λ x2 → (λ x3 → (transport (cong (λ y-eq → (op-bracket (op-smul (op-bracket (op-smul x1 x0) x2) x0) (op-smul x3 x2)) ≡ y-eq) (sym (law-0 x3 (op-smul (op-smul x1 (op-bracket x0 x2)) x0) x2))) ((law-1 (op-smul (op-bracket (op-smul x1 x0) x2) x0) x3 x2) ∙ (cong (op-smul x3) (cong (λ f → f x2) (cong op-bracket (cong (λ f → f x0) (cong op-smul (law-0 x1 x0 x2))))))))))))
