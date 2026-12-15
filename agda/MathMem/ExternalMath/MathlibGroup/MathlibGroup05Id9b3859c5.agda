{-# OPTIONS --cubical --safe #-}
module MathMem.ExternalMath.MathlibGroup.MathlibGroup05Id9b3859c5 where

open import MathMem.Prelude

module _
  (S-S : (Type lzero))
  (op-inv : ((x0 : S-S) → S-S))
  (op-mul : ((x0 : S-S) → ((x1 : S-S) → S-S)))
  (op-one : S-S)
  (law-0 : ((x0 : S-S) → ((op-mul (op-inv x0) x0) ≡ op-one)))
  where
  gat-Mathlib-Group-n2-3-9402 : ((x0 : S-S) → (op-one ≡ (op-mul (op-inv (op-mul (op-inv x0) x0)) (op-mul (op-inv x0) x0))))
  gat-Mathlib-Group-n2-3-9402 = (λ x0 → (sym (law-0 (op-mul (op-inv x0) x0))))
  gat-Mathlib-Group-imp2-2-9402 : ((x0 : S-S) → ((x1 : ((op-inv (op-inv x0)) ≡ (op-inv x0))) → ((x2 : S-S) → ((op-mul x2 (op-inv x0)) ≡ (op-mul x2 (op-inv (op-inv x0)))))))
  gat-Mathlib-Group-imp2-2-9402 = (λ x0 → (λ x1 → (λ x2 → (cong (op-mul x2) (sym x1)))))
  gat-Mathlib-Group-n2-0-9402 : ((x0 : S-S) → ((op-inv op-one) ≡ (op-inv (op-mul (op-inv x0) x0))))
  gat-Mathlib-Group-n2-0-9402 = (λ x0 → (cong op-inv (sym (law-0 x0))))
  gat-Mathlib-Group-n2-1-9402 : ((x0 : S-S) → ((x1 : S-S) → ((op-mul x1 op-one) ≡ (op-mul x1 (op-mul (op-inv x0) x0)))))
  gat-Mathlib-Group-n2-1-9402 = (λ x0 → (λ x1 → (cong (op-mul x1) (sym (law-0 x0)))))
  gat-Mathlib-Group-n2-0-9403 : ((x0 : S-S) → ((x1 : S-S) → ((op-mul (op-mul (op-inv (op-inv op-one)) (op-inv op-one)) op-one) ≡ (op-mul (op-mul (op-inv (op-inv op-one)) (op-inv op-one)) (op-mul (op-inv x0) x0)))))
  gat-Mathlib-Group-n2-0-9403 = (λ x0 → (λ x1 → (gat-Mathlib-Group-n2-1-9402 x0 (op-mul (op-inv (op-inv op-one)) (op-inv op-one)))))
