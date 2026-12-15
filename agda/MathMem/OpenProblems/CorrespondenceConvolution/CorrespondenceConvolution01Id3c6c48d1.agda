{-# OPTIONS --cubical --safe #-}
module MathMem.OpenProblems.CorrespondenceConvolution.CorrespondenceConvolution01Id3c6c48d1 where

open import MathMem.Prelude

module _
  (S-Obj : (Type lzero))
  (S-Corr : ((x0 : S-Obj) → ((x1 : S-Obj) → (Type lzero))))
  (op-diag : ((x0 : S-Obj) → (S-Corr x0 x0)))
  (op-conv : ((x0 : S-Obj) → ((x1 : S-Obj) → ((x2 : S-Obj) → ((x3 : (S-Corr x0 x1)) → ((x4 : (S-Corr x1 x2)) → (S-Corr x0 x2)))))))
  (op-trans : ((x0 : S-Obj) → ((x1 : S-Obj) → ((x2 : (S-Corr x0 x1)) → (S-Corr x1 x0)))))
  (op-meet : ((x0 : S-Obj) → ((x1 : S-Obj) → ((x2 : (S-Corr x0 x1)) → ((x3 : (S-Corr x0 x1)) → (S-Corr x0 x1))))))
  (law-0 : ((x0 : S-Obj) → ((x1 : S-Obj) → ((x2 : (S-Corr x1 x0)) → ((op-trans x0 x1 (op-trans x1 x0 x2)) ≡ x2)))))
  (law-1 : ((x0 : S-Obj) → ((x1 : S-Obj) → ((x2 : S-Obj) → ((x3 : (S-Corr x0 x2)) → ((x4 : (S-Corr x2 x1)) → ((op-trans x0 x1 (op-conv x0 x2 x1 x3 x4)) ≡ (op-conv x1 x2 x0 (op-trans x2 x1 x4) (op-trans x0 x2 x3)))))))))
  (law-2 : ((x0 : S-Obj) → ((x1 : S-Obj) → ((x2 : (S-Corr x0 x1)) → ((op-meet x0 x1 x2 x2) ≡ x2)))))
  (law-3 : ((x0 : S-Obj) → ((x1 : S-Obj) → ((x2 : (S-Corr x0 x1)) → ((x3 : (S-Corr x0 x1)) → ((op-meet x0 x1 x2 x3) ≡ (op-meet x0 x1 x3 x2)))))))
  (law-4 : ((x0 : S-Obj) → ((x1 : S-Obj) → ((x2 : (S-Corr x0 x1)) → ((op-conv x0 x0 x1 (op-diag x0) x2) ≡ x2)))))
  (law-5 : ((x0 : S-Obj) → ((x1 : S-Obj) → ((x2 : S-Obj) → ((x3 : S-Obj) → ((x4 : (S-Corr x0 x3)) → ((x5 : (S-Corr x3 x1)) → ((x6 : (S-Corr x1 x2)) → ((op-conv x0 x1 x2 (op-conv x0 x3 x1 x4 x5) x6) ≡ (op-conv x0 x3 x2 x4 (op-conv x3 x1 x2 x5 x6)))))))))))
  (law-6 : ((x0 : S-Obj) → ((x1 : S-Obj) → ((x2 : (S-Corr x0 x1)) → ((op-conv x0 x1 x1 x2 (op-diag x1)) ≡ x2)))))
  (law-7 : ((x0 : S-Obj) → ((op-trans x0 x0 (op-diag x0)) ≡ (op-diag x0))))
  (law-8 : ((x0 : S-Obj) → ((x1 : S-Obj) → ((x2 : (S-Corr x0 x1)) → ((x3 : (S-Corr x0 x1)) → ((x4 : (S-Corr x0 x1)) → ((op-meet x0 x1 (op-meet x0 x1 x2 x3) x4) ≡ (op-meet x0 x1 x2 (op-meet x0 x1 x3 x4)))))))))
  (law-9 : ((x0 : S-Obj) → ((x1 : S-Obj) → ((x2 : (S-Corr x0 x1)) → ((x3 : (S-Corr x0 x1)) → ((op-trans x0 x1 (op-meet x0 x1 x2 x3)) ≡ (op-meet x1 x0 (op-trans x0 x1 x2) (op-trans x0 x1 x3))))))))
  where
  gat-CorrespondenceConvolution-n2-0-7103 : ((x0 : S-Obj) → ((op-diag x0) ≡ (op-trans x0 x0 (op-trans x0 x0 (op-diag x0)))))
  gat-CorrespondenceConvolution-n2-0-7103 = (λ x0 → (sym (law-0 x0 x0 (op-diag x0))))
  gat-CorrespondenceConvolution-n4-0-9607 : ((x0 : S-Obj) → ((x1 : S-Obj) → ((x2 : (S-Corr x0 x1)) → ((op-conv x0 x0 x1 (op-trans x0 x0 (op-trans x0 x0 (op-diag x0))) x2) ≡ x2))))
  gat-CorrespondenceConvolution-n4-0-9607 = (λ x0 → (λ x1 → (λ x2 → (transport (cong (λ y-eq → (op-conv x0 x0 x1 (op-trans x0 x0 (op-trans x0 x0 (op-diag x0))) x2) ≡ y-eq) (law-4 x0 x1 x2)) (cong (λ f → f x2) (cong (op-conv x0 x0 x1) (law-0 x0 x0 (op-diag x0))))))))
