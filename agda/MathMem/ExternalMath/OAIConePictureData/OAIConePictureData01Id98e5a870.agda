{-# OPTIONS --cubical --safe #-}
module MathMem.ExternalMath.OAIConePictureData.OAIConePictureData01Id98e5a870 where

open import MathMem.Prelude

module _
  (S-S : (Type lzero))
  (op-dart : ((x0 : S-S) → S-S))
  (op-inv : ((x0 : S-S) → S-S))
  (op-label : ((x0 : S-S) → S-S))
  (op-partner : ((x0 : S-S) → S-S))
  (law-0 : ((x0 : S-S) → ((op-label (op-dart (op-partner x0))) ≡ (op-inv (op-label (op-dart x0))))))
  where
  gat-OAI-ConePicture-Data-w25-0 : ((x0 : S-S) → ((op-inv (op-dart (op-partner (op-label (op-dart (op-partner x0)))))) ≡ (op-inv (op-dart (op-partner (op-inv (op-label (op-dart x0))))))))
  gat-OAI-ConePicture-Data-w25-0 = (λ x0 → (cong op-inv (cong op-dart (cong op-partner (law-0 x0)))))
