import Mathlib

def erdos611IsMaximalClique {n : ℕ} (G : SimpleGraph (Fin n)) (K : Finset (Fin n)) :
    Prop :=
  G.IsClique (K : Set (Fin n)) ∧
    ∀ L : Finset (Fin n), G.IsClique (L : Set (Fin n)) → K ⊆ L → L ⊆ K

def erdos611ForcesSmallTransversal (c : ℝ) (n k : ℕ) : Prop :=
  ∀ G : SimpleGraph (Fin n),
    (∀ K : Finset (Fin n), erdos611IsMaximalClique G K → k ≤ K.card) →
    ∃ S : Finset (Fin n), (S.card : ℝ) < (1 - c) * (n : ℝ) ∧
      ∀ K : Finset (Fin n), erdos611IsMaximalClique G K →
        ∃ v ∈ K, v ∈ S

def wishpool_target_prop : Prop :=
  ∀ c : ℝ, 0 < c → c < 1 →
    ∃ a b : ℝ, 0 < a ∧ 0 < b ∧
      ∃ N : ℕ, ∀ n : ℕ, N ≤ n →
        ∃ k : ℕ, erdos611ForcesSmallTransversal c n k ∧
          (∀ j : ℕ, erdos611ForcesSmallTransversal c n j → k ≤ j) ∧
          a * (n : ℝ) ≤ (k : ℝ) ∧ (k : ℝ) ≤ b * (n : ℝ)
