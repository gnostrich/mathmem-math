{-# OPTIONS --cubical --safe #-}
module MathMem.ExternalMath.MathlibMulZeroClass.MathlibMulZeroClass01Id77c81c1a where

open import MathMem.Prelude

module _
  (S-S : (Type lzero))
  (op-mul : ((x0 : S-S) → ((x1 : S-S) → S-S)))
  (op-zero : S-S)
  (law-0 : ((x0 : S-S) → ((op-mul op-zero x0) ≡ op-zero)))
  (law-1 : ((x0 : S-S) → ((op-mul x0 op-zero) ≡ op-zero)))
  where
  gat-Mathlib-MulZeroClass-w25-1 : ((x0 : S-S) → (op-zero ≡ (op-mul (op-mul op-zero (op-mul op-zero x0)) op-zero)))
  gat-Mathlib-MulZeroClass-w25-1 = (λ x0 → (sym (law-1 (op-mul op-zero (op-mul op-zero x0)))))
