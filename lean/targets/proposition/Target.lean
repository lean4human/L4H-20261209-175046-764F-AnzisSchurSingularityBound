import Mathlib.Data.Finite.Card
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic

universe u

def anzisSchur510Coefficient {F : Type u} [Field F] {m : ℕ}
    (a : Fin m → F) (r : ℤ) : F :=
  if r < 0 then 0
  else if r = 0 then 1
  else if hr : r.toNat - 1 < m then a ⟨r.toNat - 1, hr⟩
  else 0

def anzisSchur510JacobiTrudi {F : Type u} [Field F] {k m : ℕ}
    (parts : Fin k → ℕ) (a : Fin m → F) : Matrix (Fin k) (Fin k) F :=
  Matrix.of fun i j =>
    anzisSchur510Coefficient a ((parts i : ℤ) - (i.val : ℤ) + (j.val : ℤ))

def wishpool_target_prop : Prop :=
  ∀ (F : Type u) [Field F] [Fintype F],
    ∀ (k : ℕ) (hk : 0 < k) (parts : Fin k → ℕ),
      Antitone parts → (∀ i, 0 < parts i) →
        let m := parts ⟨0, hk⟩ + k - 1
        let q := Fintype.card F
        Nat.card {a : Fin m → F // (anzisSchur510JacobiTrudi parts a).det = 0} * q ^ (k * k) ≤
          Nat.card {A : Matrix (Fin k) (Fin k) F // A.det = 0} * q ^ m
