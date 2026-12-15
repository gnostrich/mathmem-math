{-# OPTIONS --cubical --safe #-}
module MathMem.ExternalMath.MathlibRightDistribClass.MathlibRightDistribClass01Imp0c654361 where

open import MathMem.Prelude

module _
  (S-S : (Type lzero))
  (op-add : ((x0 : S-S) → ((x1 : S-S) → S-S)))
  (op-mul : ((x0 : S-S) → ((x1 : S-S) → S-S)))
  (law-0 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((op-mul (op-add x0 x1) x2) ≡ (op-add (op-mul x0 x2) (op-mul x1 x2)))))))
  where
  gat-Mathlib-RightDistribClass-n6-3-10015 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((op-mul (op-add (op-mul (op-add x0 x1) x2) x1) x2) ≡ (op-add (op-mul (op-mul (op-add x0 x1) x2) x2) (op-mul x1 x2))))))
  gat-Mathlib-RightDistribClass-n6-3-10015 = (λ x0 → (λ x1 → (λ x2 → (law-0 (op-mul (op-add x0 x1) x2) x1 x2))))
  gat-Mathlib-RightDistribClass-n2-0-9303 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((x3 : S-S) → ((op-mul x3 (op-add (op-mul x0 x2) (op-mul x1 x2))) ≡ (op-mul x3 (op-mul (op-add x0 x1) x2)))))))
  gat-Mathlib-RightDistribClass-n2-0-9303 = (λ x0 → (λ x1 → (λ x2 → (λ x3 → (cong (op-mul x3) ((sym (law-0 x0 x1 x2)) ∙ refl))))))
  gat-Mathlib-RightDistribClass-n3-3-9903 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((x3 : S-S) → ((x4 : S-S) → ((op-add x4 (op-mul x3 (op-add (op-mul x0 x2) (op-mul x1 x2)))) ≡ (op-add x4 (op-mul x3 (op-mul (op-add x0 x1) x2)))))))))
  gat-Mathlib-RightDistribClass-n3-3-9903 = (λ x0 → (λ x1 → (λ x2 → (λ x3 → (λ x4 → (cong (op-add x4) (gat-Mathlib-RightDistribClass-n2-0-9303 x0 x1 x2 x3)))))))
  gat-Mathlib-RightDistribClass-imp3-2-9404 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : ((op-add x0 x1) ≡ (op-add x1 x0))) → ((x3 : S-S) → ((x4 : S-S) → ((op-mul x4 (op-mul x3 (op-add x1 x0))) ≡ (op-mul x4 (op-mul x3 (op-add x0 x1)))))))))
  gat-Mathlib-RightDistribClass-imp3-2-9404 = (λ x0 → (λ x1 → (λ x2 → (λ x3 → (λ x4 → (cong (op-mul x4) (cong (op-mul x3) (sym x2))))))))
  gat-Mathlib-RightDistribClass-imp3-2-9903 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : ((op-add x0 x1) ≡ (op-add x1 x0))) → ((x3 : S-S) → ((x4 : S-S) → ((op-mul x4 (op-mul x3 (op-add x1 x0))) ≡ (op-mul x4 (op-mul x3 (op-add x0 x1)))))))))
  gat-Mathlib-RightDistribClass-imp3-2-9903 = (λ x0 → (λ x1 → (λ x2 → (λ x3 → (λ x4 → (gat-Mathlib-RightDistribClass-imp3-2-9404 x0 x1 x2 x3 x4))))))
  gat-Mathlib-RightDistribClass-n2-0-9705 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : ((op-add x0 x1) ≡ (op-add x1 x0))) → ((x3 : S-S) → ((x4 : S-S) → ((op-mul x4 (op-add x3 (op-add x0 x1))) ≡ (op-mul x4 (op-add x3 (op-add x1 x0)))))))))
  gat-Mathlib-RightDistribClass-n2-0-9705 = (λ x0 → (λ x1 → (λ x2 → (λ x3 → (λ x4 → (cong (op-mul x4) (cong (op-add x3) x2)))))))
  gat-Mathlib-RightDistribClass-imp2-2-9303 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : ((op-add x0 x1) ≡ (op-add x1 x0))) → ((x3 : S-S) → ((op-add x3 (op-add x1 x0)) ≡ (op-add x3 (op-add x0 x1)))))))
  gat-Mathlib-RightDistribClass-imp2-2-9303 = (λ x0 → (λ x1 → (λ x2 → (λ x3 → (cong (op-add x3) (sym x2))))))
  gat-Mathlib-RightDistribClass-n2-1-9303 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((op-add (op-mul (op-mul (op-add x0 x1) x2) x2) (op-mul x1 x2)) ≡ (op-mul (op-add (op-mul (op-add x0 x1) x2) x1) x2)))))
  gat-Mathlib-RightDistribClass-n2-1-9303 = (λ x0 → (λ x1 → (λ x2 → ((sym (law-0 (op-mul (op-add x0 x1) x2) x1 x2)) ∙ refl))))
  gat-Mathlib-RightDistribClass-n2-1-9403 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((x3 : S-S) → ((x4 : S-S) → ((op-mul x4 (op-mul x3 (op-mul (op-add x0 x1) x2))) ≡ (op-mul x4 (op-mul x3 (op-add (op-mul x0 x2) (op-mul x1 x2))))))))))
  gat-Mathlib-RightDistribClass-n2-1-9403 = (λ x0 → (λ x1 → (λ x2 → (λ x3 → (λ x4 → (cong (op-mul x4) (cong (op-mul x3) (law-0 x0 x1 x2))))))))
  gat-Mathlib-RightDistribClass-n2-1-9404 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((x3 : S-S) → ((x4 : S-S) → ((op-mul x4 (op-mul x3 (op-mul (op-add x0 x1) x2))) ≡ (op-mul x4 (op-mul x3 (op-add (op-mul x0 x2) (op-mul x1 x2))))))))))
  gat-Mathlib-RightDistribClass-n2-1-9404 = (λ x0 → (λ x1 → (λ x2 → (λ x3 → (λ x4 → (gat-Mathlib-RightDistribClass-n2-1-9403 x0 x1 x2 x3 x4))))))
  gat-Mathlib-RightDistribClass-imp2-2-9403 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : ((op-add x0 x1) ≡ (op-add x1 x0))) → ((x3 : S-S) → ((op-add x3 (op-add x1 x0)) ≡ (op-add x3 (op-add x0 x1)))))))
  gat-Mathlib-RightDistribClass-imp2-2-9403 = (λ x0 → (λ x1 → (λ x2 → (λ x3 → (cong (op-add x3) (sym x2))))))
  gat-Mathlib-RightDistribClass-n2-0-9402 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((x3 : S-S) → ((op-mul x3 (op-add (op-mul x0 x2) (op-mul x1 x2))) ≡ (op-mul x3 (op-mul (op-add x0 x1) x2)))))))
  gat-Mathlib-RightDistribClass-n2-0-9402 = (λ x0 → (λ x1 → (λ x2 → (λ x3 → (cong (op-mul x3) ((sym (law-0 x0 x1 x2)) ∙ refl))))))
  gat-Mathlib-RightDistribClass-n2-0-9403 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : S-S) → ((x3 : S-S) → ((op-mul x3 (op-add (op-mul x0 x2) (op-mul x1 x2))) ≡ (op-mul x3 (op-mul (op-add x0 x1) x2)))))))
  gat-Mathlib-RightDistribClass-n2-0-9403 = (λ x0 → (λ x1 → (λ x2 → (λ x3 → (gat-Mathlib-RightDistribClass-n2-0-9402 x0 x1 x2 x3)))))
  gat-Mathlib-RightDistribClass-imp7-2-10016 : ((x0 : S-S) → ((x1 : S-S) → ((x2 : ((op-add x0 x1) ≡ (op-add x1 x0))) → ((x3 : S-S) → ((x4 : S-S) → ((x5 : S-S) → ((op-mul x5 (op-mul x4 (op-mul x3 (op-add x0 x1)))) ≡ (op-mul x5 (op-mul x4 (op-mul x3 (op-add x1 x0)))))))))))
  gat-Mathlib-RightDistribClass-imp7-2-10016 = (λ x0 → (λ x1 → (λ x2 → (λ x3 → (λ x4 → (λ x5 → (cong (op-mul x5) (gat-Mathlib-RightDistribClass-imp3-2-9404 x1 x0 (sym x2) x3 x4))))))))
