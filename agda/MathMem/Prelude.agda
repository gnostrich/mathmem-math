{-# OPTIONS --cubical --safe #-}
-- Standalone Cubical Agda Prelude for MathMem (`bridges/cubical/MathMem/Prelude.agda`)
--
-- Zero external dependencies: uses ONLY Agda's built-in Cubical primitives.
-- `_≡_` is `Agda.Builtin.Cubical.Path._≡_`, which is definitionally identical to
-- `Cubical.Foundations.Prelude._≡_` in `agda/cubical` — so every standalone
-- MathMem certificate plugs directly into `agda/cubical` adapters with zero conversion.

module MathMem.Prelude where

open import Agda.Primitive public
  using (Level; lzero; lsuc; _⊔_)

open import Agda.Primitive.Cubical public
  using (I; i0; i1; primIMin; primIMax; primINeg; primTransp; primHComp; IsOne; itIsOne)

open import Agda.Builtin.Cubical.Path public
  using (PathP; _≡_)

open import Agda.Builtin.Bool public
  using (Bool; true; false)

open import Agda.Builtin.Sigma public
  using (Σ; _,_; fst; snd)

Type : (ℓ : Level) → Set (lsuc ℓ)
Type ℓ = Set ℓ

infixr 30 _∙_
infixr 20 _&&_
infix  3 ¬_

refl : ∀ {ℓ} {A : Type ℓ} {x : A} → x ≡ x
refl {x = x} = λ _ → x

sym : ∀ {ℓ} {A : Type ℓ} {x y : A} → x ≡ y → y ≡ x
sym p i = p (primINeg i)

cong : ∀ {ℓ ℓ'} {A : Type ℓ} {B : Type ℓ'} (f : A → B) {x y : A} → x ≡ y → f x ≡ f y
cong f p i = f (p i)

transport : ∀ {ℓ} {A B : Type ℓ} → A ≡ B → A → B
transport p a = primTransp (λ i → p i) i0 a

_∙_ : ∀ {ℓ} {A : Type ℓ} {x y z : A} → x ≡ y → y ≡ z → x ≡ z
_∙_ {x = x} p q i =
  primHComp
    (λ j → λ
      { (i = i0) → x
      ; (i = i1) → q j
      })
    (p i)

trans : ∀ {ℓ} {A : Type ℓ} {x y z : A} → x ≡ y → y ≡ z → x ≡ z
trans = _∙_

data ⊥ : Type lzero where

⊥-elim : ∀ {ℓ} {A : Type ℓ} → ⊥ → A
⊥-elim ()

record ⊤ : Type lzero where
  constructor tt

¬_ : ∀ {ℓ} → Type ℓ → Type ℓ
¬ A = A → ⊥

_&&_ : Bool → Bool → Bool
true  && b = b
false && _ = false

&&-l : ∀ {a b : Bool} → (a && b) ≡ true → a ≡ true
&&-l {true}  _ = refl
&&-l {false} p = p

&&-r : ∀ {a b : Bool} → (a && b) ≡ true → b ≡ true
&&-r {true}  p = p
&&-r {false} p =
  let absurd : ⊥
      absurd = transport (λ i → disc (p i)) tt
  in ⊥-elim absurd
  where
    disc : Bool → Type lzero
    disc false = ⊤
    disc true  = ⊥

true≢false : ¬ (true ≡ false)
true≢false p = transport (λ i → disc (p i)) tt
  where
    disc : Bool → Type lzero
    disc true  = ⊤
    disc false = ⊥
