{-# OPTIONS --cubical --safe #-}
module MathMem.ExternalMath.MathlibLieRingModule.MathlibLieRingModule01Id6aff61a6 where

open import MathMem.Prelude

module _
  (S-S : (Type lzero))
  (op-add : ((x0 : S-S) → ((x1 : S-S) → S-S)))
  (op-bracket : ((x0 : S-S) → ((x1 : S-S) → S-S)))
  (law-0 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((op-bracket (op-add x0 x1) x2) ≡ (op-add (op-bracket x0 x2) (op-bracket x1 x2)))))))
  (law-1 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((op-bracket x0 (op-add x1 x2)) ≡ (op-add (op-bracket x0 x1) (op-bracket x0 x2)))))))
  where
  gat-Mathlib-LieRingModule-n8-1-10372 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((op-bracket (op-add x0 (op-bracket x0 (op-add x1 x2))) x2) ≡ (op-add (op-bracket x0 x2) (op-bracket (op-bracket x0 (op-add x1 x2)) x2))))))
  gat-Mathlib-LieRingModule-n8-1-10372 = (λ x0 → (λ x1 → (λ x2 → (law-0 x0 (op-bracket x0 (op-add x1 x2)) x2))))
  gat-Mathlib-LieRingModule-n8-1-10219 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((op-add (op-bracket x0 x2) (op-bracket (op-bracket (op-add x0 x1) x2) x2)) ≡ (op-bracket (op-add x0 (op-bracket (op-add x0 x1) x2)) x2)))))
  gat-Mathlib-LieRingModule-n8-1-10219 = (λ x0 → (λ x1 → (λ x2 → (transport (cong (λ y-eq → (op-add (op-bracket x0 x2) (op-bracket (op-bracket (op-add x0 x1) x2) x2)) ≡ y-eq) (sym (law-0 x0 (op-bracket (op-add x0 x1) x2) x2))) refl))))
  gat-Mathlib-LieRingModule-n8-0-10219 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((op-bracket (op-add x0 (op-bracket x0 (op-add x1 x2))) x2) ≡ (op-bracket (op-add x0 (op-add (op-bracket x0 x1) (op-bracket x0 x2))) x2)))))
  gat-Mathlib-LieRingModule-n8-0-10219 = (λ x0 → (λ x1 → (λ x2 → (cong (λ f → f x2) (cong op-bracket (cong (op-add x0) (law-1 x0 x1 x2)))))))
  gat-Mathlib-LieRingModule-imp8-2-10219 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : ((op-bracket x0 x1) ≡ (op-bracket x1 x0))) → ((x3 : S-S) → ((x4 : S-S) → ((x5 : S-S) → ((op-bracket x5 (op-add (op-bracket x4 x3) (op-bracket x4 (op-bracket x1 x0)))) ≡ (op-bracket x5 (op-add (op-bracket x4 x3) (op-bracket x4 (op-bracket x0 x1)))))))))))
  gat-Mathlib-LieRingModule-imp8-2-10219 = (λ x0 → (λ x1 → (λ x2 → (λ x3 → (λ x4 → (λ x5 → (cong (op-bracket x5) (cong (op-add (op-bracket x4 x3)) (cong (op-bracket x4) (sym x2))))))))))
  gat-Mathlib-LieRingModule-n8-3-10219 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((op-bracket x0 (op-add (op-bracket (op-add x0 x1) x2) x2)) ≡ (op-bracket x0 (op-add (op-add (op-bracket x0 x2) (op-bracket x1 x2)) x2))))))
  gat-Mathlib-LieRingModule-n8-3-10219 = (λ x0 → (λ x1 → (λ x2 → (cong (op-bracket x0) (cong (λ f → f x2) (cong op-add (law-0 x0 x1 x2)))))))
  gat-Mathlib-LieRingModule-n8-1-10209 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((op-add (op-bracket x0 x2) (op-bracket (op-add (op-bracket x0 x2) (op-bracket x1 x2)) x2)) ≡ (op-add (op-bracket x0 x2) (op-bracket (op-bracket (op-add x0 x1) x2) x2))))))
  gat-Mathlib-LieRingModule-n8-1-10209 = (λ x0 → (λ x1 → (λ x2 → (cong (op-add (op-bracket x0 x2)) (cong (λ f → f x2) (cong op-bracket ((sym (law-0 x0 x1 x2)) ∙ refl)))))))
  gat-Mathlib-LieRingModule-n8-0-10209 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((op-add (op-bracket x0 (op-add (op-bracket x0 x2) (op-bracket x1 x2))) (op-bracket x0 x2)) ≡ (op-add (op-bracket x0 (op-bracket (op-add x0 x1) x2)) (op-bracket x0 x2))))))
  gat-Mathlib-LieRingModule-n8-0-10209 = (λ x0 → (λ x1 → (λ x2 → (cong (λ f → f (op-bracket x0 x2)) (cong op-add (cong (op-bracket x0) ((sym (law-0 x0 x1 x2)) ∙ refl)))))))
  gat-Mathlib-LieRingModule-n8-1-10627 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((op-bracket x0 (op-add (op-add (op-bracket x0 x2) (op-bracket x1 x2)) x2)) ≡ (op-add (op-bracket x0 (op-bracket (op-add x0 x1) x2)) (op-bracket x0 x2))))))
  gat-Mathlib-LieRingModule-n8-1-10627 = (λ x0 → (λ x1 → (λ x2 → (transport (cong (λ y-eq → (op-bracket x0 (op-add (op-add (op-bracket x0 x2) (op-bracket x1 x2)) x2)) ≡ y-eq) (gat-Mathlib-LieRingModule-n8-0-10209 x0 x1 x2)) (law-1 x0 (op-add (op-bracket x0 x2) (op-bracket x1 x2)) x2)))))
