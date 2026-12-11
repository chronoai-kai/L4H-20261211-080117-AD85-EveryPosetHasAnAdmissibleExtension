import Mathlib

-- ω-chain (note.tex §1): a subset whose inherited order is isomorphic to (ℕ, ≤).
def IsOmegaChain {α : Type} [PartialOrder α] (S : Set α) : Prop :=
  Nonempty (S ≃o ℕ)

-- Admissible (note.tex §1): the poset has a partition into ω-chains.
def OmegaAdmissible (α : Type) [PartialOrder α] : Prop :=
  ∃ C : Set (Set α), Setoid.IsPartition C ∧ ∀ S ∈ C, IsOmegaChain S

-- Proposition (existence): every poset P has an admissible extension.
def wishpool_target_prop : Prop :=
  ∀ (P : Type) [PartialOrder P],
    ∃ (Q : Type) (_ : PartialOrder Q), OmegaAdmissible Q ∧ Nonempty (P ↪o Q)
