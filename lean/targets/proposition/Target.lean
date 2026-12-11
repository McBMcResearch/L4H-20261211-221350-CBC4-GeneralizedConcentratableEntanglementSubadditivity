import Mathlib

open scoped MatrixOrder ComplexOrder

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (ψ : (Fin n → Fin 2) → ℂ), (∑ w, ‖ψ w‖ ^ 2) = 1 →
    ∀ (K : ℝ), 1 < K →
      let powerTrace (α : Finset (Fin n)) : ℝ :=
        if α = ∅ then 1
        else
          let join (x : (↥α → Fin 2))
              (z : ({i : Fin n // i ∉ α} → Fin 2)) : Fin n → Fin 2 :=
            (Equiv.piEquivPiSubtypeProd (· ∈ α) (fun _ => Fin 2)).symm (x, z)
          let ρ : Matrix (↥α → Fin 2) (↥α → Fin 2) ℂ :=
            fun x y => ∑ z : ({i : Fin n // i ∉ α} → Fin 2),
              ψ (join x z) * star (ψ (join y z))
          (Matrix.trace (ρ ^ K)).re
      let gce (s : Finset (Fin n)) : ℝ :=
        (1 - (1 / 2 ^ s.card) * ∑ α ∈ s.powerset, powerTrace α) / (K - 1)
      ∀ s t : Finset (Fin n), s.Nonempty → t.Nonempty → Disjoint s t →
        gce (s ∪ t) ≤ gce s + gce t
