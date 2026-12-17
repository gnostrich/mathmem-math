{-# OPTIONS --cubical --safe #-}
module MathMem.ExternalMath.MathlibFunctor.MathlibFunctor01IdC29dbaed where

open import MathMem.Prelude

module _
  (S-S : (Type lzero))
  (op-comp : ((x0 : S-S) → ((x1 : S-S) → S-S)))
  (op-id : ((x0 : S-S) → S-S))
  (op-map : ((x0 : S-S) → S-S))
  (op-obj : ((x0 : S-S) → S-S))
  (law-0 : ((x0 : S-S) → ((op-map (op-id x0)) ≡ (op-id (op-obj x0)))))
  (law-1 : ((x0 : S-S) → ((x1 : S-S) → ((op-map (op-comp x0 x1)) ≡ (op-comp (op-map x0) (op-map x1))))))
  where
  inv-Mathlib-Functor-0 : (x : S-S) → S-S
  inv-Mathlib-Functor-0 x = (op-map (op-id x))
  gat-Mathlib-Functor-n8-0-10627 : ((x0 : S-S) → ((x1 : S-S) → ((op-obj (op-id (op-comp (op-map (op-map (op-comp x0 x1))) (op-map x1)))) ≡ (op-obj (op-id (op-map (op-comp (op-comp (op-map x0) (op-map x1)) x1)))))))
  gat-Mathlib-Functor-n8-0-10627 = (λ x0 → (λ x1 → (cong op-obj (cong op-id ((sym (law-1 (op-map (op-comp x0 x1)) x1)) ∙ (cong op-map (cong (λ f → f x1) (cong op-comp (law-1 x0 x1)))))))))
  gat-Mathlib-Functor-n8-1-10209 : ((x0 : S-S) → ((x1 : S-S) → ((op-comp (op-id (op-obj x1)) (op-id (op-obj (op-comp (op-map x0) (op-map x1))))) ≡ (op-comp (op-map (op-id x1)) (op-id (op-obj (op-comp (op-map x0) (op-map x1))))))))
  gat-Mathlib-Functor-n8-1-10209 = (λ x0 → (λ x1 → (cong (λ f → f (op-id (op-obj (op-comp (op-map x0) (op-map x1))))) (cong op-comp (sym (law-0 x1))))))
  gat-Mathlib-Functor-n8-0-10527 : ((x0 : S-S) → ((x1 : S-S) → ((op-comp (op-id (op-obj x1)) (op-id (op-obj (op-comp (op-map x0) (op-map x1))))) ≡ (op-comp (op-map (op-id x1)) (op-id (op-obj (op-comp (op-map x0) (op-map x1))))))))
  gat-Mathlib-Functor-n8-0-10527 = (λ x0 → (λ x1 → (gat-Mathlib-Functor-n8-1-10209 x0 x1)))
  gat-Mathlib-Functor-n8-1-10269 : ((x0 : S-S) → ((x1 : S-S) → ((op-comp (op-id (op-obj x1)) (op-map (op-id (op-comp (op-map x0) (op-map x1))))) ≡ (op-comp (op-id (op-obj x1)) (op-id (op-obj (op-comp (op-map x0) (op-map x1))))))))
  gat-Mathlib-Functor-n8-1-10269 = (λ x0 → (λ x1 → (cong (op-comp (op-id (op-obj x1))) (law-0 (op-comp (op-map x0) (op-map x1))))))
  gat-Mathlib-Functor-n8-0-10322 : ((x0 : S-S) → ((x1 : S-S) → ((op-comp (op-id (op-obj x1)) (op-map (op-id (op-comp (op-map x0) (op-map x1))))) ≡ (op-comp (op-map (op-id x1)) (op-id (op-obj (op-comp (op-map x0) (op-map x1))))))))
  gat-Mathlib-Functor-n8-0-10322 = (λ x0 → (λ x1 → (transport (cong (λ y-eq → (op-comp (op-id (op-obj x1)) (op-map (op-id (op-comp (op-map x0) (op-map x1))))) ≡ y-eq) (gat-Mathlib-Functor-n8-1-10209 x0 x1)) (gat-Mathlib-Functor-n8-1-10269 x0 x1))))
  gat-Mathlib-Functor-n8-1-10322 : ((x0 : S-S) → ((x1 : S-S) → ((op-obj (op-id (op-map (op-id (op-map (op-id (op-map (op-comp x0 x1)))))))) ≡ (op-obj (op-id (op-id (op-obj (op-id (op-obj (op-map (op-comp x0 x1)))))))))))
  gat-Mathlib-Functor-n8-1-10322 = (λ x0 → (λ x1 → (cong op-obj (cong op-id (transport (cong (λ y-eq → (op-map (op-id (op-map (op-id (op-map (op-comp x0 x1)))))) ≡ y-eq) (law-0 (op-id (op-obj (op-map (op-comp x0 x1)))))) (cong op-map (cong op-id (law-0 (op-map (op-comp x0 x1))))))))))
  gat-Mathlib-Functor-n8-0-10219 : ((x0 : S-S) → ((x1 : S-S) → ((op-obj (op-id (op-id (op-obj (op-map (op-id (op-map (op-comp x0 x1)))))))) ≡ (op-obj (op-id (op-id (op-obj (op-map (op-id (op-comp (op-map x0) (op-map x1)))))))))))
  gat-Mathlib-Functor-n8-0-10219 = (λ x0 → (λ x1 → (cong op-obj (cong op-id (cong op-id (cong op-obj (cong op-map (cong op-id (law-1 x0 x1)))))))))
  gat-Mathlib-Functor-n8-0-10209 : ((x0 : S-S) → ((x1 : S-S) → ((op-obj (op-id (op-comp (op-map (op-comp (op-map x0) (op-map x1))) (op-map x1)))) ≡ (op-obj (op-id (op-map (op-comp (op-comp (op-map x0) (op-map x1)) x1)))))))
  gat-Mathlib-Functor-n8-0-10209 = (λ x0 → (λ x1 → (cong op-obj (cong op-id ((sym (law-1 (op-comp (op-map x0) (op-map x1)) x1)) ∙ refl)))))
  gat-Mathlib-Functor-n8-1-10628 : ((x0 : S-S) → ((x1 : S-S) → ((op-comp (op-map (op-id x1)) (op-id (op-obj (op-comp (op-map x0) (op-map x1))))) ≡ (op-comp (op-id (op-obj x1)) (op-map (op-id (op-comp (op-map x0) (op-map x1))))))))
  gat-Mathlib-Functor-n8-1-10628 = (λ x0 → (λ x1 → ((sym (gat-Mathlib-Functor-n8-0-10322 x0 x1)) ∙ refl)))
