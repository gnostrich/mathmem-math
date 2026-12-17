{-# OPTIONS --cubical --safe #-}
module MathMem.ExternalMath.OAIInversePair.OAIInversePair01Id8e575c57 where

open import MathMem.Prelude

module _
  (S-S : (Type lzero))
  (op-mul : ((x0 : S-S) → ((x1 : S-S) → S-S)))
  (op-one : S-S)
  (law-0 : ((x0 : S-S) → ((x1 : S-S) → ((op-mul x0 x1) ≡ op-one))))
  (law-1 : ((x0 : S-S) → ((x1 : S-S) → ((op-mul x0 x1) ≡ op-one))))
  where
  gat-OAI-InversePair-n8-0-10627 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((x3 : S-S) → (op-one ≡ (op-mul (op-mul op-one (op-mul op-one (op-mul op-one op-one))) op-one))))))
  gat-OAI-InversePair-n8-0-10627 = (λ x0 → (λ x1 → (λ x2 → (λ x3 → (sym (law-0 (op-mul op-one (op-mul op-one (op-mul op-one op-one))) op-one))))))
  gat-OAI-InversePair-n8-0-7026 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((x3 : S-S) → ((x4 : S-S) → ((op-mul (op-mul x3 x4) (op-mul op-one op-one)) ≡ (op-mul (op-mul x3 x4) op-one)))))))
  gat-OAI-InversePair-n8-0-7026 = (λ x0 → (λ x1 → (λ x2 → (λ x3 → (λ x4 → (cong (op-mul (op-mul x3 x4)) (law-0 op-one op-one)))))))
  gat-OAI-InversePair-n8-0-7024 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((x3 : S-S) → ((x4 : S-S) → ((op-mul x4 (op-mul op-one (op-mul op-one op-one))) ≡ (op-mul x4 op-one)))))))
  gat-OAI-InversePair-n8-0-7024 = (λ x0 → (λ x1 → (λ x2 → (λ x3 → (λ x4 → (cong (op-mul x4) (law-0 op-one (op-mul op-one op-one))))))))
  gat-OAI-InversePair-n8-1-10372 : ((x0 : S-S) → ((x1 : S-S) → (op-one ≡ (op-mul op-one (op-mul (op-mul x0 (op-mul x0 (op-mul x0 x1))) op-one)))))
  gat-OAI-InversePair-n8-1-10372 = (λ x0 → (λ x1 → (sym (law-0 op-one (op-mul (op-mul x0 (op-mul x0 (op-mul x0 x1))) op-one)))))
  gat-OAI-InversePair-n8-0-10372 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((x3 : S-S) → (op-one ≡ (op-mul x3 (op-mul op-one (op-mul op-one (op-mul op-one (op-mul op-one op-one))))))))))
  gat-OAI-InversePair-n8-0-10372 = (λ x0 → (λ x1 → (λ x2 → (λ x3 → (sym (law-0 x3 (op-mul op-one (op-mul op-one (op-mul op-one (op-mul op-one op-one))))))))))
  gat-OAI-InversePair-imp8-2-10372 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : ((op-mul x0 x1) ≡ (op-mul x1 x0))) → ((x3 : S-S) → ((x4 : S-S) → ((x5 : S-S) → ((op-mul x5 (op-mul x4 (op-mul x3 (op-mul x0 x1)))) ≡ (op-mul x5 op-one))))))))
  gat-OAI-InversePair-imp8-2-10372 = (λ x0 → (λ x1 → (λ x2 → (λ x3 → (λ x4 → (λ x5 → (cong (op-mul x5) (law-0 x4 (op-mul x3 (op-mul x0 x1))))))))))
  gat-OAI-InversePair-w25-1 : ((x0 : S-S) → ((x1 : S-S) → (op-one ≡ (op-mul x0 (op-mul x0 (op-mul x0 x1))))))
  gat-OAI-InversePair-w25-1 = (λ x0 → (λ x1 → (sym (law-0 x0 (op-mul x0 (op-mul x0 x1))))))
  gat-OAI-InversePair-w25-0 : ((x0 : S-S) → ((x1 : S-S) → ((op-mul x0 (op-mul x0 x1)) ≡ op-one)))
  gat-OAI-InversePair-w25-0 = (λ x0 → (λ x1 → (law-0 x0 (op-mul x0 x1))))
  gat-OAI-InversePair-n8-0-10628 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((x3 : S-S) → ((x4 : S-S) → ((op-mul op-one op-one) ≡ (op-mul op-one (op-mul op-one (op-mul op-one op-one)))))))))
  gat-OAI-InversePair-n8-0-10628 = (λ x0 → (λ x1 → (λ x2 → (λ x3 → (λ x4 → (cong (op-mul op-one) (sym (law-0 op-one (op-mul op-one op-one)))))))))
