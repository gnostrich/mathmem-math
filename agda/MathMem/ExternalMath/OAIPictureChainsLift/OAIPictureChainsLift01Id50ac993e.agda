{-# OPTIONS --cubical --safe #-}
module MathMem.ExternalMath.OAIPictureChainsLift.OAIPictureChainsLift01Id50ac993e where

open import MathMem.Prelude

module _
  (S-S : (Type lzero))
  (op-dart : ((x0 : S-S) → S-S))
  (op-eval : ((x0 : S-S) → S-S))
  (op-label : ((x0 : S-S) → S-S))
  (op-mul : ((x0 : S-S) → ((x1 : S-S) → S-S)))
  (op-partner : ((x0 : S-S) → S-S))
  (op-position : ((x0 : S-S) → S-S))
  (op-rotation : ((x0 : S-S) → S-S))
  (law-0 : ((x0 : S-S) → ((op-position (op-rotation x0)) ≡ (op-mul (op-position x0) (op-eval (op-label (op-dart x0)))))))
  (law-1 : ((x0 : S-S) → ((op-position (op-partner x0)) ≡ (op-mul (op-position x0) (op-eval (op-label (op-dart x0)))))))
  where
  gat-OAI-PictureChains-Lift-w25-1 : ((x0 : S-S) → ((op-mul (op-position (op-position (op-rotation x0))) (op-eval (op-label (op-dart (op-position (op-rotation x0)))))) ≡ (op-position (op-partner (op-mul (op-position x0) (op-eval (op-label (op-dart x0))))))))
  gat-OAI-PictureChains-Lift-w25-1 = (λ x0 → ((sym (law-1 (op-position (op-rotation x0)))) ∙ (cong op-position (cong op-partner (law-0 x0)))))
