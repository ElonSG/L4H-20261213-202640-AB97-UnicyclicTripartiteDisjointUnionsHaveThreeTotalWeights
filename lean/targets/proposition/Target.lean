import Mathlib

open Finset
open scoped BigOperators

private abbrev LauGraphLabeling {α : Type} (G : SimpleGraph α) :=
  (α ⊕ G.edgeSet) ≃ Set.Icc (1 : ℕ) (Nat.card α + Nat.card G.edgeSet)

private noncomputable def lauGraphWeight {α : Type} [Finite α] (G : SimpleGraph α)
    (L : LauGraphLabeling G) (v : α) : ℕ := by
  classical
  letI : Fintype G.edgeSet := Fintype.ofFinite _
  exact (L (.inl v)).val +
    ∑ e ∈ (univ : Finset G.edgeSet).filter (fun e => e.val ∈ G.incidenceSet v), (L (.inr e)).val

private def lauGraphLocal {α : Type} [Finite α] (G : SimpleGraph α)
    (L : LauGraphLabeling G) : Prop :=
  ∀ u v, G.Adj u v → lauGraphWeight G L u ≠ lauGraphWeight G L v

private noncomputable def lauGraphCount {α : Type} [Finite α] (G : SimpleGraph α)
    (L : LauGraphLabeling G) : ℕ := by
  letI : Fintype α := Fintype.ofFinite α
  exact (univ.image (lauGraphWeight G L)).card

private def lauHasLATNumber {α : Type} [Finite α] (G : SimpleGraph α) (n : ℕ) : Prop :=
  (∀ L : LauGraphLabeling G, lauGraphLocal G L → n ≤ lauGraphCount G L) ∧
  ∃ L : LauGraphLabeling G, lauGraphLocal G L ∧ lauGraphCount G L = n

private def lauUnicyclicTripartite {α : Type} [Finite α] (G : SimpleGraph α) : Prop :=
  (G.Connected ∧ Nat.card G.edgeSet = Nat.card α) ∧ G.chromaticNumber = 3

private def lauDisjointUnion {ι : Type} {β : ι → Type} (G : ∀ i, SimpleGraph (β i)) :
    SimpleGraph (Σ i, β i) :=
  ⨆ i, (G i).map (Function.Embedding.sigmaMk i)

def wishpool_target_prop : Prop :=
  (∀ (α : Type) [Finite α] (G : SimpleGraph α),
    lauUnicyclicTripartite G → lauHasLATNumber G 3) ∧
  (∀ (ι : Type) [Finite ι] [Nonempty ι] (β : ι → Type) [∀ i, Finite (β i)]
    (G : ∀ i, SimpleGraph (β i)),
    (∀ i, lauUnicyclicTripartite (G i)) → lauHasLATNumber (lauDisjointUnion G) 3)
