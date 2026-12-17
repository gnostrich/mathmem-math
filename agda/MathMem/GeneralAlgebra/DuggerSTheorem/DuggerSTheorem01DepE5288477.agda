{-# OPTIONS --cubical --safe #-}
module MathMem.GeneralAlgebra.DuggerSTheorem.DuggerSTheorem01DepE5288477 where

open import MathMem.Prelude

module _
  (S-Ob : (Type lzero))
  (S-Hom : ((x0 : S-Ob) → ((x1 : S-Ob) → (Type lzero))))
  (S-W : ((x0 : S-Ob) → ((x1 : S-Ob) → ((x2 : (S-Hom x0 x1)) → (Type lzero)))))
  (S-Psh : (Type lzero))
  (S-PHom : ((x0 : S-Psh) → ((x1 : S-Psh) → (Type lzero))))
  (S-Model : (Type lzero))
  (op-id : ((x0 : S-Ob) → (S-Hom x0 x0)))
  (op-compose : ((x0 : S-Ob) → ((x1 : S-Ob) → ((x2 : S-Ob) → ((x3 : (S-Hom x0 x1)) → ((x4 : (S-Hom x1 x2)) → (S-Hom x0 x2)))))))
  (op-yo : ((x0 : S-Ob) → S-Psh))
  (op-yof : ((x0 : S-Ob) → ((x1 : S-Ob) → ((x2 : (S-Hom x0 x1)) → (S-PHom (op-yo x0) (op-yo x1))))))
  (op-pid : ((x0 : S-Psh) → (S-PHom x0 x0)))
  (op-pcomp : ((x0 : S-Psh) → ((x1 : S-Psh) → ((x2 : S-Psh) → ((x3 : (S-PHom x0 x1)) → ((x4 : (S-PHom x1 x2)) → (S-PHom x0 x2)))))))
  (op-yoinv : ((x0 : S-Ob) → ((x1 : S-Ob) → ((x2 : (S-PHom (op-yo x0) (op-yo x1))) → (S-Hom x0 x1)))))
  (op-Cmod : S-Model)
  (op-Lmod : S-Model)
  (op-Lloc : ((x0 : S-Ob) → S-Ob))
  (op-unit : ((x0 : S-Ob) → (S-Hom x0 (op-Lloc x0))))
  (op-Lf : ((x0 : S-Ob) → ((x1 : S-Ob) → ((x2 : (S-Hom x0 x1)) → (S-Hom (op-Lloc x0) (op-Lloc x1))))))
  (law-2 : ((x0 : S-Ob) → ((x1 : S-Ob) → ((x2 : S-Ob) → ((x3 : S-Ob) → ((x4 : (S-Hom x0 x1)) → ((x5 : (S-Hom x1 x2)) → ((x6 : (S-Hom x2 x3)) → ((op-compose x0 x2 x3 (op-compose x0 x1 x2 x4 x5) x6) ≡ (op-compose x0 x1 x3 x4 (op-compose x1 x2 x3 x5 x6)))))))))))
  (law-3 : ((x0 : S-Ob) → ((x1 : S-Ob) → ((x2 : S-Ob) → ((x3 : (S-Hom x0 x1)) → ((x4 : (S-Hom x1 x2)) → ((op-yof x0 x2 (op-compose x0 x1 x2 x3 x4)) ≡ (op-pcomp (op-yo x0) (op-yo x1) (op-yo x2) (op-yof x0 x1 x3) (op-yof x1 x2 x4)))))))))
  (law-5 : ((x0 : S-Psh) → ((x1 : S-Psh) → ((x2 : S-Psh) → ((x3 : S-Psh) → ((x4 : (S-PHom x0 x1)) → ((x5 : (S-PHom x1 x2)) → ((x6 : (S-PHom x2 x3)) → ((op-pcomp x0 x2 x3 (op-pcomp x0 x1 x2 x4 x5) x6) ≡ (op-pcomp x0 x1 x3 x4 (op-pcomp x1 x2 x3 x5 x6)))))))))))
  (law-6 : ((x0 : S-Ob) → ((x1 : S-Ob) → ((x2 : (S-Hom x0 x1)) → ((op-yoinv x0 x1 (op-yof x0 x1 x2)) ≡ x2)))))
  where
  gat-MathMem-Dugger-s-theorem-n1-0-10527 : ((x0 : S-Ob) → ((x1 : S-Ob) → ((x2 : (S-Hom x0 x1)) → ((op-Lf x0 x1 x2) ≡ (op-Lf x0 x1 (op-yoinv x0 x1 (op-yof x0 x1 x2)))))))
  gat-MathMem-Dugger-s-theorem-n1-0-10527 = (λ x0 → (λ x1 → (λ x2 → (cong (op-Lf x0 x1) (sym (law-6 x0 x1 x2))))))
  gat-MathMem-Dugger-s-theorem-n3-1-10220 : ((x0 : S-Ob) → ((x1 : S-Ob) → ((x2 : (S-Hom x0 x1)) → ((op-Lf x0 x1 (op-yoinv x0 x1 (op-yof x0 x1 x2))) ≡ (op-Lf x0 x1 x2)))))
  gat-MathMem-Dugger-s-theorem-n3-1-10220 = (λ x0 → (λ x1 → (λ x2 → (cong (op-Lf x0 x1) (law-6 x0 x1 x2)))))
  gat-MathMem-Dugger-s-theorem-n1-0-10628 : ((x0 : S-Ob) → ((x1 : S-Ob) → ((x2 : (S-Hom x0 x1)) → ((op-Lf x0 x1 x2) ≡ (op-Lf x0 x1 (op-yoinv x0 x1 (op-yof x0 x1 x2)))))))
  gat-MathMem-Dugger-s-theorem-n1-0-10628 = (λ x0 → (λ x1 → (λ x2 → (gat-MathMem-Dugger-s-theorem-n1-0-10527 x0 x1 x2))))
