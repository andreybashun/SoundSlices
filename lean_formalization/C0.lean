import SoundSlices

namespace SoundSlices

noncomputable def c0_ref (x : ℝ) : ℝ := x / 4 + 1
noncomputable def c0_slice (x : ℝ) : ℝ := c0_ref x / (1 - (1 : ℝ)/8)

theorem c0_ref_domain (x : ℝ) (h0 : 0 ≤ x) (h2 : x ≤ 2) :
    0 ≤ c0_ref x ∧ c0_ref x ≤ 2 := by
  unfold c0_ref
  constructor <;> linarith

theorem c0_slice_domain (x : ℝ) (h0 : 0 ≤ x) (h2 : x ≤ 2) :
    0 ≤ c0_slice x ∧ c0_slice x ≤ 2 := by
  have hp : (0 : ℝ) < 1 - (1 : ℝ) / 8 := by norm_num
  unfold c0_slice c0_ref
  constructor
  · exact div_nonneg (by linarith) (le_of_lt hp)
  · apply (div_le_iff₀ hp).2
    norm_num <;> linarith

theorem c0_certificate :
    0 ≤ ((8 : ℝ)/5 - 4/3)/(4/3) ∧
      ((8 : ℝ)/5 - 4/3)/(4/3) ≤ ((1 : ℝ)/8)/(1-1/8-1/4) := by
  apply certified_two_point c0_ref c0_slice (4/3) (8/5) (1/8) (1/4)
  all_goals norm_num [c0_ref, c0_slice]

theorem c0_exact :
    c0_ref (4/3) = 4/3 ∧ c0_slice (8/5) = 8/5 ∧
    ((8 : ℝ)/5 - 4/3)/(4/3) = 1/5 ∧ ((1 : ℝ)/8)/(1-1/8-1/4) = 1/5 := by
  norm_num [c0_ref, c0_slice]

theorem c0_bad_k_valid (x y : ℝ) (h : x ≤ y) :
    c0_ref y - c0_ref x ≤ 1 * (y-x) := by
  unfold c0_ref
  linarith

theorem c0_bad_denominator :
    ((1 : ℝ)/8)/(1-1/8-1) = -1 ∧
    ((8 : ℝ)/5 - 4/3)/(4/3) > ((1 : ℝ)/8)/(1-1/8-1) := by
  norm_num

theorem c0_false_rejection :
    (4 : ℝ)/3 ≤ 3/2 ∧ ¬ ((8 : ℝ)/5 ≤ 3/2) := by
  norm_num

#print axioms c0_ref_domain
#print axioms c0_slice_domain
#print axioms c0_certificate
#print axioms c0_exact
#print axioms c0_bad_k_valid
#print axioms c0_bad_denominator
#print axioms c0_false_rejection

end SoundSlices
