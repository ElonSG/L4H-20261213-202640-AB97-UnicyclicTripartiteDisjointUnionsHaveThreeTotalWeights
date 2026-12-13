-- trureturing-ref: 79423b14f1cbdb7bf43e9aa4c323db93de180ae4
import Target
import D5.S3.Combinatorics.EdgeLabeling.LauConjecture31Refutation

open D5.S3.Combinatorics.EdgeLabeling.LauConjecture31Refutation

open private D5.S3.Combinatorics.EdgeLabeling.LauConjecture31Refutation.graph from
  D5.S3.Combinatorics.EdgeLabeling.LauConjecture31Refutation
open private D5.S3.Combinatorics.EdgeLabeling.LauConjecture31Refutation.graph_in_class from
  D5.S3.Combinatorics.EdgeLabeling.LauConjecture31Refutation
open private D5.S3.Combinatorics.EdgeLabeling.LauConjecture31Refutation.graph_lat_four from
  D5.S3.Combinatorics.EdgeLabeling.LauConjecture31Refutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  have hThree : HasLATNumber graph 3 := h.1 (Fin 12) graph graph_in_class
  obtain ⟨_, L, hLocal, hCount⟩ := hThree
  have hLower := graph_lat_four.1 L hLocal
  rw [hCount] at hLower
  omega
