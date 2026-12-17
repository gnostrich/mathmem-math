{-# OPTIONS --cubical --safe #-}
module MathMem.ExternalMath.FWOAIOrientedKernel.FWOAIOrientedKernel01Id9c5e1ef9 where

open import MathMem.Prelude

module _
  (S-S : (Type lzero))
  (op-kernelMean : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → S-S))))
  (op-one : S-S)
  (law-0 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((op-kernelMean x0 x1 x2) ≡ op-one)))))
  where
  gat-FW-OAI-OrientedKernel-n5-0-10219 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((op-kernelMean op-one (op-kernelMean (op-kernelMean x0 x1 x2) x1 op-one) op-one) ≡ op-one))))
  gat-FW-OAI-OrientedKernel-n5-0-10219 = (λ x0 → (λ x1 → (λ x2 → (law-0 op-one (op-kernelMean (op-kernelMean x0 x1 x2) x1 op-one) op-one))))
  gat-FW-OAI-OrientedKernel-n8-0-7024 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((op-kernelMean op-one (op-kernelMean (op-kernelMean op-one op-one op-one) op-one op-one) op-one) ≡ (op-kernelMean op-one op-one (op-kernelMean (op-kernelMean (op-kernelMean op-one op-one op-one) op-one op-one) op-one op-one))))))
  gat-FW-OAI-OrientedKernel-n8-0-7024 = (λ x0 → (λ x1 → (λ x2 → ((gat-FW-OAI-OrientedKernel-n5-0-10219 op-one op-one op-one) ∙ (sym (law-0 op-one op-one (op-kernelMean (op-kernelMean (op-kernelMean op-one op-one op-one) op-one op-one) op-one op-one)))))))
  gat-FW-OAI-OrientedKernel-n8-0-10372 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → (op-one ≡ (op-kernelMean op-one op-one op-one)))))
  gat-FW-OAI-OrientedKernel-n8-0-10372 = (λ x0 → (λ x1 → (λ x2 → (sym (law-0 op-one op-one op-one)))))
  gat-FW-OAI-OrientedKernel-n4-1-10322 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((op-kernelMean op-one op-one op-one) ≡ op-one))))
  gat-FW-OAI-OrientedKernel-n4-1-10322 = (λ x0 → (λ x1 → (λ x2 → (law-0 op-one op-one op-one))))
  gat-FW-OAI-OrientedKernel-n5-0-10269 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((op-kernelMean (op-kernelMean op-one (op-kernelMean x0 x1 x2) op-one) op-one x2) ≡ op-one))))
  gat-FW-OAI-OrientedKernel-n5-0-10269 = (λ x0 → (λ x1 → (λ x2 → (law-0 (op-kernelMean op-one (op-kernelMean x0 x1 x2) op-one) op-one x2))))
  gat-FW-OAI-OrientedKernel-n3-0-10220 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((op-kernelMean op-one op-one op-one) ≡ op-one))))
  gat-FW-OAI-OrientedKernel-n3-0-10220 = (λ x0 → (λ x1 → (λ x2 → (law-0 op-one op-one op-one))))
  gat-FW-OAI-OrientedKernel-n5-1-10220 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((op-kernelMean (op-kernelMean x0 (op-kernelMean x0 op-one x2) x2) op-one x2) ≡ op-one))))
  gat-FW-OAI-OrientedKernel-n5-1-10220 = (λ x0 → (λ x1 → (λ x2 → (law-0 (op-kernelMean x0 (op-kernelMean x0 op-one x2) x2) op-one x2))))
  gat-FW-OAI-OrientedKernel-n8-2-10220 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → (op-one ≡ (op-kernelMean op-one op-one (op-kernelMean op-one (op-kernelMean x0 x1 x2) op-one))))))
  gat-FW-OAI-OrientedKernel-n8-2-10220 = (λ x0 → (λ x1 → (λ x2 → (sym (law-0 op-one op-one (op-kernelMean op-one (op-kernelMean x0 x1 x2) op-one))))))
  gat-FW-OAI-OrientedKernel-n5-1-10219 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((op-kernelMean x0 (op-kernelMean x0 op-one x2) x2) ≡ op-one))))
  gat-FW-OAI-OrientedKernel-n5-1-10219 = (λ x0 → (λ x1 → (λ x2 → (law-0 x0 (op-kernelMean x0 op-one x2) x2))))
  gat-FW-OAI-OrientedKernel-n8-0-10209 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((op-kernelMean op-one (op-kernelMean x0 x1 x2) op-one) ≡ op-one))))
  gat-FW-OAI-OrientedKernel-n8-0-10209 = (λ x0 → (λ x1 → (λ x2 → (law-0 op-one (op-kernelMean x0 x1 x2) op-one))))
  gat-FW-OAI-OrientedKernel-n8-0-10627 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((op-kernelMean op-one (op-kernelMean op-one (op-kernelMean op-one op-one op-one) op-one) op-one) ≡ (op-kernelMean op-one (op-kernelMean op-one op-one op-one) (op-kernelMean op-one op-one op-one))))))
  gat-FW-OAI-OrientedKernel-n8-0-10627 = (λ x0 → (λ x1 → (λ x2 → ((gat-FW-OAI-OrientedKernel-n8-0-10209 op-one (op-kernelMean op-one op-one op-one) op-one) ∙ (sym (law-0 op-one (op-kernelMean op-one op-one op-one) (op-kernelMean op-one op-one op-one)))))))
