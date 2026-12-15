{-# OPTIONS --cubical --safe #-}
module MathMem.GeneralAlgebra.HomologicalQuantumFi.HomologicalQuantumFi02Dep27605414 where

open import MathMem.Prelude

module _
  (S-Ob : (Type lzero))
  (S-Hom : ((x0 : S-Ob) → ((x1 : S-Ob) → (Type lzero))))
  (S-OD : (Type lzero))
  (S-HD : ((x0 : S-OD) → ((x1 : S-OD) → (Type lzero))))
  (op-id : ((x0 : S-Ob) → (S-Hom x0 x0)))
  (op-compose : ((x0 : S-Ob) → ((x1 : S-Ob) → ((x2 : S-Ob) → ((x3 : (S-Hom x0 x1)) → ((x4 : (S-Hom x1 x2)) → (S-Hom x0 x2)))))))
  (op-fo : ((x0 : S-Ob) → S-OD))
  (op-fm : ((x0 : S-Ob) → ((x1 : S-Ob) → ((x2 : (S-Hom x0 x1)) → (S-HD (op-fo x0) (op-fo x1))))))
  (op-idD : ((x0 : S-OD) → (S-HD x0 x0)))
  (op-compD : ((x0 : S-OD) → ((x1 : S-OD) → ((x2 : S-OD) → ((x3 : (S-HD x0 x1)) → ((x4 : (S-HD x1 x2)) → (S-HD x0 x2)))))))
  (op-tens : ((x0 : S-Ob) → ((x1 : S-Ob) → S-Ob)))
  (op-unit : S-Ob)
  (op-tensT : ((x0 : S-OD) → ((x1 : S-OD) → S-OD)))
  (op-unitT : S-OD)
  (op-zm : ((x0 : S-Ob) → ((x1 : S-Ob) → (S-HD (op-tensT (op-fo x0) (op-fo x1)) (op-fo (op-tens x0 x1))))))
  (op-zmi : ((x0 : S-Ob) → ((x1 : S-Ob) → (S-HD (op-fo (op-tens x0 x1)) (op-tensT (op-fo x0) (op-fo x1))))))
  (op-zu : (S-HD op-unitT (op-fo op-unit)))
  (op-zui : (S-HD (op-fo op-unit) op-unitT))
  (op-bra : ((x0 : S-Ob) → ((x1 : S-Ob) → (S-Hom (op-tens x0 x1) (op-tens x1 x0)))))
  (op-braT : ((x0 : S-OD) → ((x1 : S-OD) → (S-HD (op-tensT x0 x1) (op-tensT x1 x0)))))
  (law-2 : ((x0 : S-Ob) → ((x1 : S-Ob) → ((x2 : S-Ob) → ((x3 : S-Ob) → ((x4 : (S-Hom x0 x1)) → ((x5 : (S-Hom x1 x2)) → ((x6 : (S-Hom x2 x3)) → ((op-compose x0 x2 x3 (op-compose x0 x1 x2 x4 x5) x6) ≡ (op-compose x0 x1 x3 x4 (op-compose x1 x2 x3 x5 x6)))))))))))
  (law-4 : ((x0 : S-Ob) → ((x1 : S-Ob) → ((x2 : S-Ob) → ((x3 : (S-Hom x0 x1)) → ((x4 : (S-Hom x1 x2)) → ((op-fm x0 x2 (op-compose x0 x1 x2 x3 x4)) ≡ (op-compD (op-fo x0) (op-fo x1) (op-fo x2) (op-fm x0 x1 x3) (op-fm x1 x2 x4)))))))))
  (law-7 : ((op-compD op-unitT (op-fo op-unit) op-unitT op-zu op-zui) ≡ (op-idD op-unitT)))
  (law-8 : ((op-compD (op-fo op-unit) op-unitT (op-fo op-unit) op-zui op-zu) ≡ (op-idD (op-fo op-unit))))
  where
  gat-MathMem-homological-quantum-fi-imp3-2-9304 : ((x0 : S-Ob) → ((x1 : S-Ob) → ((x2 : ((op-tens x0 x1) ≡ (op-tens x1 x0))) → ((op-fo (op-tens x0 x1)) ≡ (op-fo (op-tens x1 x0))))))
  gat-MathMem-homological-quantum-fi-imp3-2-9304 = (λ x0 → (λ x1 → (λ x2 → (cong op-fo x2))))
  gat-MathMem-homological-quantum-fi-n7-0-9812 : ((x0 : S-Ob) → ((x1 : S-Ob) → ((x2 : ((op-tens x0 x1) ≡ (op-tens x1 x0))) → ((x3 : S-OD) → ((x4 : S-OD) → ((op-tensT x4 (op-tensT (op-fo (op-tens x1 x0)) x3)) ≡ (op-tensT x4 (op-tensT (op-fo (op-tens x0 x1)) x3))))))))
  gat-MathMem-homological-quantum-fi-n7-0-9812 = (λ x0 → (λ x1 → (λ x2 → (λ x3 → (λ x4 → (cong (op-tensT x4) (cong (λ f → f x3) (cong op-tensT (gat-MathMem-homological-quantum-fi-imp3-2-9304 x1 x0 (sym x2))))))))))
  gat-MathMem-homological-quantum-fi-imp2-2-9303 : ((x0 : S-OD) → ((x1 : S-OD) → ((x2 : ((op-tensT x0 x1) ≡ (op-tensT x1 x0))) → ((x3 : S-OD) → ((op-tensT x3 (op-tensT x1 x0)) ≡ (op-tensT x3 (op-tensT x0 x1)))))))
  gat-MathMem-homological-quantum-fi-imp2-2-9303 = (λ x0 → (λ x1 → (λ x2 → (λ x3 → (cong (op-tensT x3) (sym x2))))))
  gat-MathMem-homological-quantum-fi-n1-0-9904 : ((op-idD (op-fo op-unit)) ≡ (op-compD (op-fo op-unit) op-unitT (op-fo op-unit) op-zui op-zu))
  gat-MathMem-homological-quantum-fi-n1-0-9904 = (sym law-8)
