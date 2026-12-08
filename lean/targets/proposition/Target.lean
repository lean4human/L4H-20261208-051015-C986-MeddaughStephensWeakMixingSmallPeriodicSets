import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Data.Finset.Card
import Mathlib.Logic.Function.Iterate

open Function

/-- Weak mixing is transitivity of the square map in the product topology. -/
def IsWeaklyMixing {X : Type} [TopologicalSpace X] (f : X → X) : Prop :=
  ∀ U V : Set (X × X), IsOpen U → IsOpen V → U.Nonempty → V.Nonempty →
    ∃ n : ℕ, ∃ z ∈ U, (f^[n] z.1, f^[n] z.2) ∈ V

/-- The diameter bound concerns the one finite set of initial points. -/
def HasNeighborhoodShadowing {X : Type} [MetricSpace X]
    (N : ℕ) (f : X → X) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ δ : ℝ, 0 < δ ∧
    ∀ x : ℕ → X, (∀ i : ℕ, dist (f (x i)) (x (i + 1)) < δ) →
      ∃ A : Finset X, A.Nonempty ∧ A.card ≤ N ∧
        Metric.diam (A : Set X) < ε ∧
        ∀ i : ℕ, Metric.infDist (x i) (f^[i] '' (A : Set X)) < ε

/-- Every nonempty open set contains a nonempty compact periodic set. -/
def HasDenseSmallPeriodicSets {X : Type} [TopologicalSpace X] (f : X → X) : Prop :=
  ∀ U : Set X, IsOpen U → U.Nonempty →
    ∃ B : Set X, B.Nonempty ∧ IsCompact B ∧ B ⊆ U ∧
      ∃ p : ℕ, 0 < p ∧ f^[p] '' B = B

/-- The existence proposition in Meddaugh–Stephens Question 5.6. -/
def wishpool_target_prop : Prop :=
  ∃ (X : Type) (metric : MetricSpace X),
    letI : MetricSpace X := metric
    Nonempty X ∧ CompactSpace X ∧
      ∃ (f : X → X) (N : ℕ), Continuous f ∧ 1 < N ∧
        IsWeaklyMixing f ∧ HasNeighborhoodShadowing N f ∧
        ¬ HasDenseSmallPeriodicSets f
