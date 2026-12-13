-- trureturing-ref: 79423b14f1cbdb7bf43e9aa4c323db93de180ae4
import Target
import D5.S3.Combinatorics.EdgeLabeling.LauConjecture31Refutation

open D5.S3.Combinatorics.EdgeLabeling.LauConjecture31Refutation

open private graph graph_in_class graph_lat_four from
  D5.S3.Combinatorics.EdgeLabeling.LauConjecture31Refutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  have hThree : HasLATNumber graph 3 := h.1 (Fin 12) graph graph_in_class
  obtain ⟨_, labeling, hlocal, hcount⟩ := hThree
  have hlower := graph_lat_four.1 labeling hlocal
  omega
