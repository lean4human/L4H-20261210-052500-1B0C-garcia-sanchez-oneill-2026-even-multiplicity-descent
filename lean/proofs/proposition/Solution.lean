-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.Arith.NumericalSemigroups.GarciaSanchezONeillEvenMultiplicityDescent

theorem wishpool_solution : wishpool_target_prop := by
  intro S hS k j hm hLower hUpper hj
  exact D5.S3.Arith.NumericalSemigroups.GarciaSanchezONeillEvenMultiplicityDescent.conjecture_3_9
    S hS (k := k) (j := j) hm hLower hUpper hj
