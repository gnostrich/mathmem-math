{-# OPTIONS --cubical --safe #-}
module MathMem.ExternalMath.MathlibMulZeroClass.MathlibMulZeroClass01IdCdc11b42 where

open import MathMem.Prelude

module _
  (S-S : (Type lzero))
  (op-mul : ((x0 : S-S) → ((x1 : S-S) → S-S)))
  (op-zero : S-S)
  (law-0 : ((x0 : S-S) → ((op-mul op-zero x0) ≡ op-zero)))
  (law-1 : ((x0 : S-S) → ((op-mul x0 op-zero) ≡ op-zero)))
  where
  gat-Mathlib-MulZeroClass-n6-0-10527 : ((x0 : S-S) → ((x1 : S-S) → ((op-mul (op-mul (op-mul op-zero op-zero) (op-mul op-zero (op-mul op-zero op-zero))) op-zero) ≡ op-zero)))
  gat-Mathlib-MulZeroClass-n6-0-10527 = (λ x0 → (λ x1 → (law-1 (op-mul (op-mul op-zero op-zero) (op-mul op-zero (op-mul op-zero op-zero))))))
  gat-Mathlib-MulZeroClass-n8-1-10372 : ((x0 : S-S) → ((x1 : S-S) → ((op-mul op-zero op-zero) ≡ (op-mul op-zero (op-mul op-zero op-zero)))))
  gat-Mathlib-MulZeroClass-n8-1-10372 = (λ x0 → (λ x1 → (cong (op-mul op-zero) (sym (law-0 op-zero)))))
  gat-Mathlib-MulZeroClass-n8-0-10372 : ((x0 : S-S) → ((x1 : S-S) → ((op-mul (op-mul op-zero op-zero) (op-mul (op-mul op-zero op-zero) op-zero)) ≡ (op-mul (op-mul op-zero op-zero) op-zero))))
  gat-Mathlib-MulZeroClass-n8-0-10372 = (λ x0 → (λ x1 → (cong (op-mul (op-mul op-zero op-zero)) (law-1 (op-mul op-zero op-zero)))))
  gat-Mathlib-MulZeroClass-n8-0-10322 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((op-mul (op-mul x2 op-zero) op-zero) ≡ (op-mul (op-mul x2 op-zero) (op-mul (op-mul op-zero op-zero) op-zero))))))
  gat-Mathlib-MulZeroClass-n8-0-10322 = (λ x0 → (λ x1 → (λ x2 → (cong (op-mul (op-mul x2 op-zero)) (sym (law-1 (op-mul op-zero op-zero)))))))
  gat-Mathlib-MulZeroClass-n8-3-10322 : ((x0 : S-S) → ((x1 : S-S) → ((op-mul (op-mul op-zero op-zero) (op-mul op-zero op-zero)) ≡ (op-mul (op-mul op-zero op-zero) op-zero))))
  gat-Mathlib-MulZeroClass-n8-3-10322 = (λ x0 → (λ x1 → (cong (op-mul (op-mul op-zero op-zero)) (law-0 op-zero))))
  gat-Mathlib-MulZeroClass-imp6-2-10322 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : ((op-mul x0 x1) ≡ (op-mul x1 x0))) → ((x3 : S-S) → ((x4 : S-S) → ((x5 : S-S) → ((op-mul x5 (op-mul x4 (op-mul x3 (op-mul x1 x0)))) ≡ (op-mul x5 (op-mul x4 (op-mul x3 (op-mul x0 x1)))))))))))
  gat-Mathlib-MulZeroClass-imp6-2-10322 = (λ x0 → (λ x1 → (λ x2 → (λ x3 → (λ x4 → (λ x5 → (cong (op-mul x5) (cong (op-mul x4) (cong (op-mul x3) (sym x2))))))))))
  gat-Mathlib-MulZeroClass-n8-0-10220 : ((x0 : S-S) → ((x1 : S-S) → ((op-mul (op-mul (op-mul op-zero (op-mul x1 op-zero)) op-zero) op-zero) ≡ op-zero)))
  gat-Mathlib-MulZeroClass-n8-0-10220 = (λ x0 → (λ x1 → (law-1 (op-mul (op-mul op-zero (op-mul x1 op-zero)) op-zero))))
  gat-Mathlib-MulZeroClass-w25-1 : ((x0 : S-S) → (op-zero ≡ (op-mul (op-mul op-zero (op-mul op-zero x0)) op-zero)))
  gat-Mathlib-MulZeroClass-w25-1 = (λ x0 → (sym (law-1 (op-mul op-zero (op-mul op-zero x0)))))
  gat-Mathlib-MulZeroClass-w25-0 : ((x0 : S-S) → ((op-mul op-zero (op-mul x0 op-zero)) ≡ op-zero))
  gat-Mathlib-MulZeroClass-w25-0 = (λ x0 → (law-0 (op-mul x0 op-zero)))
  gat-Mathlib-MulZeroClass-n8-1-10627 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((op-mul x2 (op-mul op-zero op-zero)) ≡ (op-mul x2 op-zero)))))
  gat-Mathlib-MulZeroClass-n8-1-10627 = (λ x0 → (λ x1 → (λ x2 → (cong (op-mul x2) (law-0 op-zero)))))
