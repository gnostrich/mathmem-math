{-# OPTIONS --cubical --safe #-}
module MathMem.ExternalMath.MathlibLieRing.MathlibLieRing02Id2cb9489b where

open import MathMem.Prelude

module _
  (S-S : (Type lzero))
  (op-add : ((x0 : S-S) → ((x1 : S-S) → S-S)))
  (op-bracket : ((x0 : S-S) → ((x1 : S-S) → S-S)))
  (op-zero : S-S)
  (law-0 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((op-bracket (op-add x0 x1) x2) ≡ (op-add (op-bracket x0 x2) (op-bracket x1 x2)))))))
  (law-1 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((op-bracket x0 (op-add x1 x2)) ≡ (op-add (op-bracket x0 x1) (op-bracket x0 x2)))))))
  (law-2 : ((x0 : S-S) → ((op-bracket x0 x0) ≡ op-zero)))
  where
  gat-Mathlib-LieRing-n8-1-10219 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((op-add (op-bracket x0 op-zero) (op-bracket (op-bracket (op-add x0 x1) x2) op-zero)) ≡ (op-bracket (op-add x0 (op-bracket (op-add x0 x1) x2)) op-zero)))))
  gat-Mathlib-LieRing-n8-1-10219 = (λ x0 → (λ x1 → (λ x2 → (sym (law-0 x0 (op-bracket (op-add x0 x1) x2) op-zero)))))
  gat-Mathlib-LieRing-n8-0-10627 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((op-add (op-bracket x0 op-zero) (op-bracket (op-add (op-bracket x0 x2) (op-bracket x1 x2)) op-zero)) ≡ (op-bracket (op-add x0 (op-bracket (op-add x0 x1) x2)) op-zero)))))
  gat-Mathlib-LieRing-n8-0-10627 = (λ x0 → (λ x1 → (λ x2 → (sym ((sym (gat-Mathlib-LieRing-n8-1-10219 x0 x1 x2)) ∙ (cong (op-add (op-bracket x0 op-zero)) (cong (λ f → f op-zero) (cong op-bracket (law-0 x0 x1 x2)))))))))
  gat-Mathlib-LieRing-n8-1-10372 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((op-bracket (op-add (op-bracket x0 (op-add x1 x2)) x1) x2) ≡ (op-bracket (op-add (op-add (op-bracket x0 x1) (op-bracket x0 x2)) x1) x2)))))
  gat-Mathlib-LieRing-n8-1-10372 = (λ x0 → (λ x1 → (λ x2 → (cong (λ f → f x2) (cong op-bracket (cong (λ f → f x1) (cong op-add (law-1 x0 x1 x2))))))))
  gat-Mathlib-LieRing-n8-0-10372 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((op-add (op-bracket x0 op-zero) (op-bracket (op-bracket (op-add x0 x1) x2) op-zero)) ≡ (op-bracket (op-add x0 (op-bracket (op-add x0 x1) x2)) op-zero)))))
  gat-Mathlib-LieRing-n8-0-10372 = (λ x0 → (λ x1 → (λ x2 → (gat-Mathlib-LieRing-n8-1-10219 x0 x1 x2))))
  gat-Mathlib-LieRing-imp8-2-10322 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : ((op-add x0 x1) ≡ (op-add x1 x0))) → ((x3 : S-S) → ((x4 : S-S) → ((x5 : S-S) → ((op-bracket x5 (op-add x4 (op-add (op-bracket x3 x1) (op-bracket x3 x0)))) ≡ (op-bracket x5 (op-add x4 (op-add (op-bracket x3 x0) (op-bracket x3 x1)))))))))))
  gat-Mathlib-LieRing-imp8-2-10322 = (λ x0 → (λ x1 → (λ x2 → (λ x3 → (λ x4 → (λ x5 → (cong (op-bracket x5) (cong (op-add x4) (transport (cong (λ y-eq → (op-add (op-bracket x3 x1) (op-bracket x3 x0)) ≡ y-eq) (law-1 x3 x0 x1)) ((sym (law-1 x3 x1 x0)) ∙ (cong (op-bracket x3) (sym x2))))))))))))
  gat-Mathlib-LieRing-n8-1-10322 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((op-bracket (op-add (op-bracket (op-add x0 x1) x2) x1) x2) ≡ (op-bracket (op-add (op-add (op-bracket x0 x2) (op-bracket x1 x2)) x1) x2)))))
  gat-Mathlib-LieRing-n8-1-10322 = (λ x0 → (λ x1 → (λ x2 → (cong (λ f → f x2) (cong op-bracket (cong (λ f → f x1) (cong op-add (law-0 x0 x1 x2))))))))
  gat-Mathlib-LieRing-n8-0-10220 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((op-bracket (op-add x0 (op-add (op-bracket x0 x2) (op-bracket x1 x2))) op-zero) ≡ (op-add (op-bracket x0 op-zero) (op-bracket (op-bracket (op-add x0 x1) x2) op-zero))))))
  gat-Mathlib-LieRing-n8-0-10220 = (λ x0 → (λ x1 → (λ x2 → (transport (cong (λ y-eq → (op-bracket (op-add x0 (op-add (op-bracket x0 x2) (op-bracket x1 x2))) op-zero) ≡ y-eq) (sym (gat-Mathlib-LieRing-n8-1-10219 x0 x1 x2))) (cong (λ f → f op-zero) (cong op-bracket (cong (op-add x0) ((sym (law-0 x0 x1 x2)) ∙ refl))))))))
  gat-Mathlib-LieRing-n8-1-10220 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((x3 : S-S) → ((op-bracket x3 (op-add (op-bracket x0 x1) (op-bracket x0 op-zero))) ≡ (op-add (op-bracket x3 (op-bracket x0 x1)) (op-bracket x3 (op-bracket x0 op-zero))))))))
  gat-Mathlib-LieRing-n8-1-10220 = (λ x0 → (λ x1 → (λ x2 → (λ x3 → (law-1 x3 (op-bracket x0 x1) (op-bracket x0 op-zero))))))
  gat-Mathlib-LieRing-n8-0-10628 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((x3 : S-S) → ((x4 : S-S) → ((op-add (op-bracket x4 x3) (op-bracket x4 (op-add (op-bracket x0 x2) (op-bracket op-zero x2)))) ≡ (op-bracket x4 (op-add x3 (op-bracket (op-add x0 (op-bracket x2 x2)) x2)))))))))
  gat-Mathlib-LieRing-n8-0-10628 = (λ x0 → (λ x1 → (λ x2 → (λ x3 → (λ x4 → ((sym (law-1 x4 x3 (op-add (op-bracket x0 x2) (op-bracket op-zero x2)))) ∙ (cong (op-bracket x4) (cong (op-add x3) ((sym (law-0 x0 op-zero x2)) ∙ (cong (λ f → f x2) (cong op-bracket (cong (op-add x0) (sym (law-2 x2))))))))))))))
