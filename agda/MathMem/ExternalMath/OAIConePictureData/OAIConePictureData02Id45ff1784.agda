{-# OPTIONS --cubical --safe #-}
module MathMem.ExternalMath.OAIConePictureData.OAIConePictureData02Id45ff1784 where

open import MathMem.Prelude

module _
  (S-S : (Type lzero))
  (op-dart : ((x0 : S-S) → S-S))
  (op-inv : ((x0 : S-S) → S-S))
  (op-label : ((x0 : S-S) → S-S))
  (op-partner : ((x0 : S-S) → S-S))
  (law-0 : ((x0 : S-S) → ((op-label (op-dart (op-partner x0))) ≡ (op-inv (op-label (op-dart x0))))))
  where
  inv-OAI-ConePicture-Data-0 : (x : S-S) → S-S
  inv-OAI-ConePicture-Data-0 x = (op-partner (op-label x))
  gat-OAI-ConePicture-Data-n8-0-10322 : ((x0 : S-S) → ((op-inv (op-inv (op-partner (op-label (op-inv (op-label (op-dart (op-inv (op-label (op-dart x0)))))))))) ≡ (op-inv (op-inv (op-partner (op-label (op-inv (op-label (op-dart (op-label (op-dart (op-partner x0))))))))))))
  gat-OAI-ConePicture-Data-n8-0-10322 = (λ x0 → (cong op-inv (cong op-inv (cong op-partner (cong op-label (cong op-inv (cong op-label (cong op-dart ((sym (law-0 x0)) ∙ refl)))))))))
  gat-OAI-ConePicture-Data-n8-0-10527 : ((x0 : S-S) → ((op-inv (op-inv (op-partner (op-label (op-inv (op-label (op-dart (op-inv (op-label (op-dart x0)))))))))) ≡ (op-inv (op-inv (op-partner (op-label (op-inv (op-label (op-dart (op-label (op-dart (op-partner x0))))))))))))
  gat-OAI-ConePicture-Data-n8-0-10527 = (λ x0 → (gat-OAI-ConePicture-Data-n8-0-10322 x0))
  gat-OAI-ConePicture-Data-n8-0-10372 : ((x0 : S-S) → ((op-inv (op-inv (op-partner (op-label (op-inv (op-label (op-dart (op-label (op-dart (op-partner x0)))))))))) ≡ (op-inv (op-inv (op-partner (op-label (op-inv (op-label (op-dart (op-inv (op-label (op-dart x0))))))))))))
  gat-OAI-ConePicture-Data-n8-0-10372 = (λ x0 → (cong op-inv (cong op-inv (cong op-partner (cong op-label (cong op-inv (cong op-label (cong op-dart (law-0 x0)))))))))
  gat-OAI-ConePicture-Data-n6-1-10322 : ((x0 : S-S) → ((op-inv (op-inv (op-partner (op-label (op-label (op-dart (op-partner (op-label (op-dart (op-partner x0)))))))))) ≡ (op-inv (op-inv (op-partner (op-label (op-label (op-dart (op-partner (op-inv (op-label (op-dart x0))))))))))))
  gat-OAI-ConePicture-Data-n6-1-10322 = (λ x0 → (cong op-inv (cong op-inv (cong op-partner (cong op-label (cong op-label (cong op-dart (cong op-partner (law-0 x0)))))))))
  gat-OAI-ConePicture-Data-imp8-2-10322 : ((x0 : S-S) → ((x1 : ((op-label (op-partner x0)) ≡ (op-partner (op-label x0)))) → ((op-dart (op-partner (op-inv (op-label (op-partner (op-partner (op-label x0))))))) ≡ (op-dart (op-partner (op-inv (op-label (op-partner (op-label (op-partner x0))))))))))
  gat-OAI-ConePicture-Data-imp8-2-10322 = (λ x0 → (λ x1 → (cong op-dart (cong op-partner (cong op-inv (cong op-label (cong op-partner (sym x1))))))))
  gat-OAI-ConePicture-Data-n8-0-10269 : ((x0 : S-S) → ((op-partner (op-inv (op-dart (op-partner (op-label (op-dart (op-partner (op-label (op-dart (op-partner x0)))))))))) ≡ (op-partner (op-inv (op-dart (op-partner (op-label (op-dart (op-partner (op-inv (op-label (op-dart x0))))))))))))
  gat-OAI-ConePicture-Data-n8-0-10269 = (λ x0 → (cong op-partner (cong op-inv (cong op-dart (cong op-partner (cong op-label (cong op-dart (cong op-partner (law-0 x0)))))))))
  gat-OAI-ConePicture-Data-n6-0-10219 : ((x0 : S-S) → ((op-inv (op-inv (op-partner (op-label (op-label (op-dart (op-partner (op-label (op-dart (op-partner x0)))))))))) ≡ (op-inv (op-inv (op-partner (op-label (op-inv (op-label (op-dart (op-label (op-dart (op-partner x0))))))))))))
  gat-OAI-ConePicture-Data-n6-0-10219 = (λ x0 → (cong op-inv (cong op-inv (cong op-partner (cong op-label (law-0 (op-label (op-dart (op-partner x0)))))))))
  gat-OAI-ConePicture-Data-n8-0-10209 : ((x0 : S-S) → ((op-partner (op-inv (op-dart (op-partner (op-inv (op-label (op-dart (op-inv (op-label (op-dart x0)))))))))) ≡ (op-partner (op-inv (op-dart (op-partner (op-label (op-dart (op-partner (op-inv (op-label (op-dart x0))))))))))))
  gat-OAI-ConePicture-Data-n8-0-10209 = (λ x0 → (cong op-partner (cong op-inv (cong op-dart (cong op-partner ((sym (law-0 (op-inv (op-label (op-dart x0))))) ∙ refl))))))
  gat-OAI-ConePicture-Data-n8-1-10209 : ((x0 : S-S) → ((op-inv (op-inv (op-partner (op-label (op-label (op-dart (op-partner (op-label (op-dart (op-partner x0)))))))))) ≡ (op-inv (op-inv (op-partner (op-label (op-inv (op-label (op-dart (op-inv (op-label (op-dart x0))))))))))))
  gat-OAI-ConePicture-Data-n8-1-10209 = (λ x0 → (cong op-inv (cong op-inv (cong op-partner (cong op-label (transport (cong (λ y-eq → (op-label (op-dart (op-partner (op-label (op-dart (op-partner x0)))))) ≡ y-eq) (law-0 (op-inv (op-label (op-dart x0))))) (cong op-label (cong op-dart (cong op-partner (law-0 x0))))))))))
  gat-OAI-ConePicture-Data-w25-0 : ((x0 : S-S) → ((op-inv (op-dart (op-partner (op-label (op-dart (op-partner x0)))))) ≡ (op-inv (op-dart (op-partner (op-inv (op-label (op-dart x0))))))))
  gat-OAI-ConePicture-Data-w25-0 = (λ x0 → (cong op-inv (cong op-dart (cong op-partner (law-0 x0)))))
  gat-OAI-ConePicture-Data-n8-0-10628 : ((x0 : S-S) → ((op-inv (op-inv (op-partner (op-label (op-label (op-dart (op-partner (op-inv (op-label (op-dart x0)))))))))) ≡ (op-inv (op-inv (op-partner (op-label (op-label (op-dart (op-partner (op-label (op-dart (op-partner x0))))))))))))
  gat-OAI-ConePicture-Data-n8-0-10628 = (λ x0 → (cong op-inv (cong op-inv (cong op-partner (cong op-label (cong op-label (cong op-dart (cong op-partner ((sym (law-0 x0)) ∙ refl)))))))))
