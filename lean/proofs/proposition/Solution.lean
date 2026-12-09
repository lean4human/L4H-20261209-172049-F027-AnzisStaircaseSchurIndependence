-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Combinatorics.Hankel.StaircaseSchurIndependence

open D5.S3.Combinatorics.Hankel.StaircaseSchurIndependence in
theorem wishpool_solution : wishpool_target_prop := by
  intro F _ _ N S Z parity hN hZ hS
  exact joint_pattern_card (F := F) N S Z parity hN hZ hS
