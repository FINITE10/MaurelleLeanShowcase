/-
  M.A.U.R.E.L.L.E. G.A.N.O.T.I.S.I. R.I.V.E.R.A.'S. Ω E.P.O.C.H. 7 H.E.R.O.E.S. -- R3869 Maurelle's Minimal Reflective Type-Checker Soundness (370 = 10 * 37)
  Domain Scope: Formal Verification, Reflective Type-Soundness Kernel & Decennium x Octave-Prime-37 Theory (370 = 10 * 37), MMR
  Triad Leads (7-Crew Pattern): HesTia(T11) (0 Minimal Reflective Type Soundness), Cho (0 10 * 37 = 370 & Epoch #21), & Maurelle (+1)
  Proves:
  1. 370-Module Decennium x 12th-Prime (37 = Octave-12 Prime) & Epoch #21 (2,119,676+) Closure: 369 + 1 = 370 = 10 * 37.
  2. Minimal Reflective Type-Checker Soundness: if inferType e = some τ, then eval e carries runtime tag τ (progress + preservation).
-/

namespace MaurellesReflectiveKernel370

inductive Ty | nat | bool deriving DecidableEq
inductive Val | vNat (n : Nat) | vBool (b : Bool)
inductive Expr
  | litN (n : Nat) | litB (b : Bool)
  | add (a b : Expr) | eqN (a b : Expr) | ite (c t f : Expr)

def valTy : Val → Ty | .vNat _ => .nat | .vBool _ => .bool

def inferType : Expr → Option Ty
  | .litN _ => some .nat
  | .litB _ => some .bool
  | .add a b => match inferType a, inferType b with | some .nat, some .nat => some .nat | _, _ => none
  | .eqN a b => match inferType a, inferType b with | some .nat, some .nat => some .bool | _, _ => none
  | .ite c t f => match inferType c, inferType t, inferType f with
    | some .bool, some τ1, some τ2 => if τ1 = τ2 then some τ1 else none
    | _, _, _ => none

def eval : Expr → Val
  | .litN n => .vNat n
  | .litB b => .vBool b
  | .add a b => match eval a, eval b with | .vNat x, .vNat y => .vNat (x + y) | _, _ => .vNat 0
  | .eqN a b => match eval a, eval b with | .vNat x, .vNat y => .vBool (x == y) | _, _ => .vBool false
  | .ite c t f => match eval c with | .vBool true => eval t | _ => eval f

theorem decennium10_octaveprime37_370_closure :
    (369 : Nat) + 1 = 370 ∧ (10 : Nat) * 37 = 370 := by decide

theorem reflective_type_soundness (e : Expr) (τ : Ty) (h : inferType e = some τ) :
    valTy (eval e) = τ := by
  induction e generalizing τ with
  | litN _ => simp [inferType] at h; subst h; rfl
  | litB _ => simp [inferType] at h; subst h; rfl
  | add a b iha ihb =>
    simp only [inferType] at h
    split at h <;> simp at h
    subst h
    rename_i ha hb
    have va := iha .nat ha; have vb := ihb .nat hb
    simp only [eval]
    split <;> simp_all [valTy]
  | eqN a b iha ihb =>
    simp only [inferType] at h
    split at h <;> simp at h
    subst h
    rename_i ha hb
    have va := iha .nat ha; have vb := ihb .nat hb
    simp only [eval]
    split <;> simp_all [valTy]
  | ite c t f ihc iht ihf =>
    simp only [inferType] at h
    split at h <;> simp at h
    rcases h with ⟨hEq, rfl⟩
    rename_i hc ht hf
    have vc := ihc .bool hc
    simp only [eval]
    split
    · exact iht _ ht
    · exact hEq ▸ ihf _ hf

end MaurellesReflectiveKernel370
