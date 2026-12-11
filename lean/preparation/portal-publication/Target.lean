import Mathlib

def CloitreBounds.seed : Bool × ℤ × ℤ := (false, 0, 0)

def CloitreBounds.omittedNeighbor : Bool × ℤ × ℤ := (true, 0, -1)

def CloitreBounds.neighbors (v : Bool × ℤ × ℤ) : List (Bool × ℤ × ℤ) :=
  let x := v.2.1
  let y := v.2.2
  if v.1 then
    [(false, x, y), (false, x + 1, y), (false, x, y + 1)]
  else
    [(true, x, y), (true, x - 1, y), (true, x, y - 1)]

def CloitreBounds.state (D : Finset (Bool × ℤ × ℤ)) (omitThird : Bool) :
    ℕ → (Bool × ℤ × ℤ) → Option (ℕ × ℕ)
  | 0, v =>
      if v ∈ D ∧ v = CloitreBounds.seed then some (0, 1) else none
  | t + 1, v =>
      match CloitreBounds.state D omitThird t v with
      | some data => some data
      | none =>
          if v ∈ D then
            let count := ((CloitreBounds.neighbors v).filter fun w =>
              (CloitreBounds.state D omitThird t w == some (t, 1)) &&
                !(omitThird && (w == CloitreBounds.seed) &&
                  (v == CloitreBounds.omittedNeighbor))).length
            if count = 0 then none else some (t + 1, count)
          else none

def CloitreBounds.isBorn : Option (ℕ × ℕ) → Bool
  | none => false
  | some (_, count) => count == 1

def CloitreBounds.countBorn (D : Finset (Bool × ℤ × ℤ))
    (omitThird : Bool) (t : ℕ) : ℕ :=
  (D.filter fun v =>
    CloitreBounds.isBorn (CloitreBounds.state D omitThird t v) = true).card

def CloitreBounds.box (n : ℕ) : Finset (Bool × ℤ × ℤ) :=
  let interval := Finset.Icc (-(n : ℤ)) (n : ℤ)
  Finset.product (Finset.univ : Finset Bool) (Finset.product interval interval)

def CloitreBounds.total (n : ℕ) : ℕ :=
  if n = 0 then 0 else CloitreBounds.countBorn (CloitreBounds.box n) true (n - 1)

def CloitreBounds.cone (r : ℕ) : Finset (Bool × ℤ × ℤ) :=
  (Finset.product (Finset.univ : Finset Bool)
    (Finset.product (Finset.Ico (0 : ℤ) (r : ℤ))
      (Finset.Ico (0 : ℤ) (r : ℤ)))).filter fun v =>
        2 * v.2.1 + v.2.2 + (if v.1 then 1 else 0) < (r : ℤ)

def CloitreBounds.coneMass (r : ℕ) : ℕ :=
  let D := CloitreBounds.cone r
  CloitreBounds.countBorn D false D.card

noncomputable def CloitreBounds.kappa : ℝ :=
  5 / 6 - (1 / 6) * (tsum fun k : ℕ =>
    ((CloitreBounds.coneMass (2 ^ (k + 1)) : ℝ) -
      (CloitreBounds.coneMass (2 ^ (k + 1) - 1) : ℝ)) / (4 : ℝ) ^ (k + 1))

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 3 ≤ n →
    9 * CloitreBounds.kappa / 8 < (CloitreBounds.total n : ℝ) / (n : ℝ) ^ 2 ∧
      (CloitreBounds.total n : ℝ) / (n : ℝ) ^ 2 < 3 * CloitreBounds.kappa / 2
