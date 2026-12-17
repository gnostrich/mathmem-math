{-# OPTIONS --cubical --safe #-}
module MathMem.ExternalMath.MathlibCategory.MathlibCategory01IdB44305fb where

open import MathMem.Prelude

module _
  (S-S : (Type lzero))
  (op-comp : ((x0 : S-S) → ((x1 : S-S) → S-S)))
  (op-id : ((x0 : S-S) → S-S))
  (law-0 : ((x0 : S-S) → ((x1 : S-S) → ((op-comp (op-id x0) x1) ≡ x1))))
  (law-1 : ((x0 : S-S) → ((x1 : S-S) → ((op-comp x0 (op-id x1)) ≡ x0))))
  where
  inv-Mathlib-Category-0 : (x : S-S) → S-S
  inv-Mathlib-Category-0 x = (op-id (op-id x))
  gat-Mathlib-Category-n5-0-10527 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((x3 : S-S) → ((x4 : S-S) → ((op-comp x4 (op-comp x3 (op-comp x2 x1))) ≡ (op-comp x4 (op-comp x3 (op-comp (op-comp (op-comp x2 (op-id x3)) (op-id x3)) x1)))))))))
  gat-Mathlib-Category-n5-0-10527 = (λ x0 → (λ x1 → (λ x2 → (λ x3 → (λ x4 → (cong (op-comp x4) (cong (op-comp x3) (sym (cong (λ f → f x1) (cong op-comp ((law-1 (op-comp x2 (op-id x3)) x3) ∙ (law-1 x2 x3))))))))))))
  gat-Mathlib-Category-n4-1-10372 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((x3 : S-S) → ((x4 : S-S) → ((op-comp x4 (op-comp x3 (op-comp x2 x1))) ≡ (op-comp x4 (op-comp x3 (op-comp (op-comp x2 (op-id x3)) x1)))))))))
  gat-Mathlib-Category-n4-1-10372 = (λ x0 → (λ x1 → (λ x2 → (λ x3 → (λ x4 → (cong (op-comp x4) (cong (op-comp x3) (sym (cong (λ f → f x1) (cong op-comp (law-1 x2 x3)))))))))))
  gat-Mathlib-Category-n8-0-10372 : ((x0 : S-S) → ((x1 : S-S) → ((op-id (op-id (op-comp x0 (op-id x1)))) ≡ (op-id (op-id (op-comp (op-id x0) (op-comp x0 (op-id x1))))))))
  gat-Mathlib-Category-n8-0-10372 = (λ x0 → (λ x1 → (cong op-id (cong op-id (sym (law-0 x0 (op-comp x0 (op-id x1))))))))
  gat-Mathlib-Category-imp8-2-10322 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : ((op-comp x0 x1) ≡ (op-comp x1 x0))) → ((x3 : S-S) → ((op-comp x3 (op-id (op-id (op-id (op-id (op-comp x1 x0)))))) ≡ (op-comp x3 (op-id (op-id (op-id (op-id (op-comp x0 x1)))))))))))
  gat-Mathlib-Category-imp8-2-10322 = (λ x0 → (λ x1 → (λ x2 → (λ x3 → (cong (op-comp x3) (cong op-id (cong op-id (cong op-id (cong op-id (sym x2))))))))))
  gat-Mathlib-Category-n7-0-10322 : ((x0 : S-S) → ((x1 : S-S) → ((op-comp (op-id (op-comp (op-comp (op-id x0) x1) (op-id x1))) x1) ≡ x1)))
  gat-Mathlib-Category-n7-0-10322 = (λ x0 → (λ x1 → (law-0 (op-comp (op-comp (op-id x0) x1) (op-id x1)) x1)))
  gat-Mathlib-Category-n8-1-10322 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((x3 : S-S) → ((op-comp x3 (op-comp x2 x1)) ≡ (op-comp x3 (op-comp (op-comp (op-comp x2 (op-id x3)) (op-id x3)) x1)))))))
  gat-Mathlib-Category-n8-1-10322 = (λ x0 → (λ x1 → (λ x2 → (λ x3 → (cong (op-comp x3) (sym (cong (λ f → f x1) (cong op-comp ((law-1 (op-comp x2 (op-id x3)) x3) ∙ (law-1 x2 x3))))))))))
  gat-Mathlib-Category-n8-0-10269 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((x3 : S-S) → ((op-comp x3 (op-comp (op-comp x2 (op-id x3)) x1)) ≡ (op-comp x3 (op-comp (op-comp x2 (op-id x3)) (op-comp (op-id x0) x1))))))))
  gat-Mathlib-Category-n8-0-10269 = (λ x0 → (λ x1 → (λ x2 → (λ x3 → (cong (op-comp x3) (cong (op-comp (op-comp x2 (op-id x3))) (sym (law-0 x0 x1))))))))
  gat-Mathlib-Category-n8-1-10627 : ((x0 : S-S) → ((x1 : S-S) → ((op-id x1) ≡ (op-id (op-comp (op-id x1) x1)))))
  gat-Mathlib-Category-n8-1-10627 = (λ x0 → (λ x1 → (cong op-id (sym (law-0 x1 x1)))))
