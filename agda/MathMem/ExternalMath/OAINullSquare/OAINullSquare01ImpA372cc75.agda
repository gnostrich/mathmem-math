{-# OPTIONS --cubical --safe #-}
module MathMem.ExternalMath.OAINullSquare.OAINullSquare01ImpA372cc75 where

open import MathMem.Prelude

module _
  (S-S : (Type lzero))
  (op-N-d : ((x0 : S-S) → S-S))
  (op-neg : ((x0 : S-S) → S-S))
  (op-oddOp : ((x0 : S-S) → S-S))
  (op-squareHomotopy : ((x0 : S-S) → S-S))
  (op-sub : ((x0 : S-S) → ((x1 : S-S) → S-S)))
  (law-0 : ((x0 : S-S) → ((op-N-d (op-oddOp x0)) ≡ (op-neg (op-oddOp (op-N-d x0))))))
  (law-1 : ((x0 : S-S) → ((op-N-d (op-squareHomotopy x0)) ≡ (op-sub (op-oddOp (op-oddOp x0)) (op-squareHomotopy (op-N-d x0))))))
  where
  inv-OAI-NullSquare-0 : (x : S-S) → S-S
  inv-OAI-NullSquare-0 x = (op-oddOp (op-N-d x))
  gat-OAI-NullSquare-n8-1-10220 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((op-sub x2 (op-sub x1 (op-N-d (op-oddOp (op-N-d (op-squareHomotopy x0)))))) ≡ (op-sub x2 (op-sub x1 (op-N-d (op-oddOp (op-sub (op-oddOp (op-oddOp x0)) (op-squareHomotopy (op-N-d x0)))))))))))
  gat-OAI-NullSquare-n8-1-10220 = (λ x0 → (λ x1 → (λ x2 → (cong (op-sub x2) (cong (op-sub x1) (cong op-N-d (cong op-oddOp (law-1 x0))))))))
  gat-OAI-NullSquare-n4-0-10220 : ((x0 : S-S) → ((x1 : ((op-neg x0) ≡ (op-oddOp x0))) → ((x2 : S-S) → ((x3 : S-S) → ((op-N-d (op-squareHomotopy (op-squareHomotopy (op-sub x3 (op-sub x2 (op-neg (op-oddOp (op-N-d x0)))))))) ≡ (op-N-d (op-squareHomotopy (op-squareHomotopy (op-sub x3 (op-sub x2 (op-N-d (op-neg x0))))))))))))
  gat-OAI-NullSquare-n4-0-10220 = (λ x0 → (λ x1 → (λ x2 → (λ x3 → (cong op-N-d (cong op-squareHomotopy (cong op-squareHomotopy (cong (op-sub x3) (cong (op-sub x2) (sym (transport (cong (λ y-eq → (op-N-d (op-neg x0)) ≡ y-eq) (law-0 x0)) (cong op-N-d x1))))))))))))
  gat-OAI-NullSquare-imp8-2-10209 : ((x0 : S-S) → ((x1 : ((op-neg x0) ≡ (op-oddOp x0))) → ((x2 : S-S) → ((x3 : S-S) → ((op-squareHomotopy (op-squareHomotopy (op-sub x3 (op-sub x2 (op-N-d (op-neg x0)))))) ≡ (op-squareHomotopy (op-squareHomotopy (op-sub x3 (op-sub x2 (op-neg (op-oddOp (op-N-d x0))))))))))))
  gat-OAI-NullSquare-imp8-2-10209 = (λ x0 → (λ x1 → (λ x2 → (λ x3 → (cong op-squareHomotopy (cong op-squareHomotopy (cong (op-sub x3) (cong (op-sub x2) (transport (cong (λ y-eq → (op-N-d (op-neg x0)) ≡ y-eq) (law-0 x0)) (cong op-N-d x1))))))))))
  gat-OAI-NullSquare-n3-1-10209 : ((x0 : S-S) → ((x1 : S-S) → ((op-sub x1 (op-oddOp (op-sub (op-oddOp (op-oddOp x0)) (op-squareHomotopy (op-N-d x0))))) ≡ (op-sub x1 (op-oddOp (op-N-d (op-squareHomotopy x0)))))))
  gat-OAI-NullSquare-n3-1-10209 = (λ x0 → (λ x1 → (cong (op-sub x1) (cong op-oddOp ((sym (law-1 x0)) ∙ refl)))))
  gat-OAI-NullSquare-n1-0-10627 : ((x0 : S-S) → ((x1 : ((op-neg x0) ≡ (op-oddOp x0))) → ((x2 : S-S) → ((x3 : S-S) → ((op-squareHomotopy (op-squareHomotopy (op-sub x3 (op-sub x2 (op-neg (op-oddOp (op-N-d x0))))))) ≡ (op-squareHomotopy (op-squareHomotopy (op-sub x3 (op-sub x2 (op-N-d (op-neg x0)))))))))))
  gat-OAI-NullSquare-n1-0-10627 = (λ x0 → (λ x1 → (λ x2 → (λ x3 → (cong op-squareHomotopy (cong op-squareHomotopy (cong (op-sub x3) (cong (op-sub x2) (sym (transport (cong (λ y-eq → (op-N-d (op-neg x0)) ≡ y-eq) (law-0 x0)) (cong op-N-d x1)))))))))))
