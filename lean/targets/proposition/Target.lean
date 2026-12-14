import Mathlib

open scoped BigOperators

abbrev DivianszkyDetectionEfficiency.BlochVector := Fin 3 → ℝ
abbrev DivianszkyDetectionEfficiency.BitStrategy (n m : ℕ) (Outcome : Type) :=
  (Fin n → Fin 2) × (Fin 2 → Fin m → Outcome)
abbrev DivianszkyDetectionEfficiency.Behavior (n m : ℕ) := Fin n → Fin m → Fin 3 → ℝ

noncomputable def DivianszkyDetectionEfficiency.dot
    (a b : DivianszkyDetectionEfficiency.BlochVector) : ℝ :=
  ∑ i, a i * b i

def DivianszkyDetectionEfficiency.unitBall (a : DivianszkyDetectionEfficiency.BlochVector) : Prop :=
  DivianszkyDetectionEfficiency.dot a a ≤ 1

def DivianszkyDetectionEfficiency.unitSphere (a : DivianszkyDetectionEfficiency.BlochVector) : Prop :=
  DivianszkyDetectionEfficiency.dot a a = 1

/-- A bit value is read as the corresponding outcome sign. -/
noncomputable def DivianszkyDetectionEfficiency.outcomeSign (b : Fin 2) : ℝ :=
  if b = 0 then 1 else -1

noncomputable def DivianszkyDetectionEfficiency.entrySum {n m : ℕ} (M : Matrix (Fin n) (Fin m) ℝ) : ℝ :=
  ∑ x, ∑ y, M x y

/-- The classical one-bit witness maximum from Eq. (12). -/
noncomputable def DivianszkyDetectionEfficiency.classicalBound {n m : ℕ} (M : Matrix (Fin n) (Fin m) ℝ) : ℝ :=
  sSup (Set.range (fun s : DivianszkyDetectionEfficiency.BitStrategy n m (Fin 2) =>
    ∑ x, ∑ y, M x y * DivianszkyDetectionEfficiency.outcomeSign (s.2 (s.1 x) y)))

/-- The rank-one qubit witness maximum from Eq. (8). -/
noncomputable def DivianszkyDetectionEfficiency.rankOneBound {n m : ℕ} (M : Matrix (Fin n) (Fin m) ℝ) : ℝ :=
  sSup {v : ℝ | ∃ (a : Fin n → DivianszkyDetectionEfficiency.BlochVector)
    (b : Fin m → DivianszkyDetectionEfficiency.BlochVector),
    (∀ x, DivianszkyDetectionEfficiency.unitSphere (a x)) ∧
    (∀ y, DivianszkyDetectionEfficiency.unitSphere (b y)) ∧
      v = ∑ x, ∑ y, M x y * DivianszkyDetectionEfficiency.dot (a x) (b y)}

/-- Eq. (19) across all finite sizes, on matrices with positive denominator. -/
noncomputable def DivianszkyDetectionEfficiency.detectionConstant : ℝ :=
  sSup {r : ℝ | ∃ (n m : ℕ) (M : Matrix (Fin n) (Fin m) ℝ),
    0 < n ∧ 0 < m ∧ DivianszkyDetectionEfficiency.entrySum M < DivianszkyDetectionEfficiency.classicalBound M ∧
      r = (DivianszkyDetectionEfficiency.rankOneBound M - DivianszkyDetectionEfficiency.entrySum M) /
        (DivianszkyDetectionEfficiency.classicalBound M - DivianszkyDetectionEfficiency.entrySum M)}

/-- The full conditional distributions from classical one-bit strategies with shared randomness. -/
def DivianszkyDetectionEfficiency.classicalBehaviors (n m : ℕ) :
    Set (DivianszkyDetectionEfficiency.Behavior n m) :=
  convexHull ℝ (Set.range (fun (s : DivianszkyDetectionEfficiency.BitStrategy n m (Fin 3)) =>
    ((fun x y o => if s.2 (s.1 x) y = o then 1 else 0) : DivianszkyDetectionEfficiency.Behavior n m)))

/-- Each effect is represented as (t I + r · σ) / 2. Outcomes 0, 1, 2 are +1, −1, and no click. -/
def DivianszkyDetectionEfficiency.symmetricQubitBehavior {n m : ℕ}
    (η : ℝ) (P : DivianszkyDetectionEfficiency.Behavior n m) : Prop :=
  ∃ (a : Fin n → DivianszkyDetectionEfficiency.BlochVector) (t : Fin m → Fin 3 → ℝ)
    (r : Fin m → Fin 3 → DivianszkyDetectionEfficiency.BlochVector),
    (∀ x, DivianszkyDetectionEfficiency.unitBall (a x)) ∧
    (∀ y o, 0 ≤ t y o ∧
      DivianszkyDetectionEfficiency.dot (r y o) (r y o) ≤ (t y o) ^ 2) ∧
    (∀ y, (∑ o, t y o) = 2) ∧
    (∀ y i, (∑ o, r y o i) = 0) ∧
    (∀ x y o, P x y o = (t y o + DivianszkyDetectionEfficiency.dot (a x) (r y o)) / 2) ∧
    (∀ x y, P x y 2 = 1 - η)

noncomputable def DivianszkyDetectionEfficiency.generalThreshold : ℝ :=
  sInf {η : ℝ | η ∈ Set.Icc (0 : ℝ) 1 ∧
    ∃ (n m : ℕ) (P : DivianszkyDetectionEfficiency.Behavior n m),
      0 < n ∧ 0 < m ∧ DivianszkyDetectionEfficiency.symmetricQubitBehavior η P ∧
        P ∉ DivianszkyDetectionEfficiency.classicalBehaviors n m}

/-- Tightness of the general symmetric detection-efficiency upper bound in §II.C. -/
def wishpool_target_prop : Prop :=
  DivianszkyDetectionEfficiency.generalThreshold =
    1 / DivianszkyDetectionEfficiency.detectionConstant
