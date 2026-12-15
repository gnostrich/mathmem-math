{-# OPTIONS --cubical --safe #-}
module MathMem.ExternalMath.OAIModuleWitness.OAIModuleWitness01Id4cd998e6 where

open import MathMem.Prelude

module _
  (S-S : (Type lzero))
  (op-d : ((x0 : S-S) → S-S))
  (op-oddOp : ((x0 : S-S) → S-S))
  (op-zero : S-S)
  (law-0 : ((x0 : S-S) → ((op-d x0) ≡ op-zero)))
  (law-1 : ((x0 : S-S) → ((x1 : S-S) → ((op-d x0) ≡ (op-oddOp x1)))))
  where
  gat-OAI-ModuleWitness-w25-0 : ((x0 : S-S) → ((op-oddOp (op-oddOp op-zero)) ≡ (op-oddOp (op-oddOp (op-d x0)))))
  gat-OAI-ModuleWitness-w25-0 = (λ x0 → (cong op-oddOp (cong op-oddOp (sym (law-0 x0)))))
