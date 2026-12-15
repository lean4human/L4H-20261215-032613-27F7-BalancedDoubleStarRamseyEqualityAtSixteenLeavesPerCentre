import Mathlib

def wishpool_target_prop : Prop :=
  let isDoubleStarEdge : (Bool ⊕ (Fin 16 ⊕ Fin 16)) → (Bool ⊕ (Fin 16 ⊕ Fin 16)) → Prop :=
    fun u v =>
      match u, v with
      | .inl b, .inl d => b ≠ d
      | .inl b, .inr (.inl _) | .inr (.inl _), .inl b => b = false
      | .inl b, .inr (.inr _) | .inr (.inr _), .inl b => b = true
      | .inr _, .inr _ => False
  ∀ χ : SimpleGraph.TopEdgeLabeling (Fin 34) (Fin 3),
    ∃ (omitted : Fin 3) (copy : (Bool ⊕ (Fin 16 ⊕ Fin 16)) ≃ Fin 34),
      ∀ u v, isDoubleStarEdge u v → ((χ.labelGraph omitted)ᶜ).Adj (copy u) (copy v)
