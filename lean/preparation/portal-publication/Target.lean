import Mathlib

def wishpool_target_prop : Prop :=
  ∀ t c : ℕ, 1 ≤ t → 1 ≤ c →
    ∃ d : ℕ, 1 ≤ d ∧
      ∀ (V : Type*) [Finite V] (G : SimpleGraph V),
        G.CliqueFree t → (d : ENat) ≤ G.chromaticNumber →
          ∃ A B : Set V,
            Disjoint A B ∧
            (∀ a ∈ A, ∀ b ∈ B, ¬ G.Adj a b) ∧
            (c : ENat) ≤ (G.induce A).chromaticNumber ∧
            (c : ENat) ≤ (G.induce B).chromaticNumber
