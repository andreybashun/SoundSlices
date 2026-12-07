-- This module serves as the root of the `SoundSlices` library.
-- Import modules here that should be built as part of the library.
import Mathlib

namespace SoundSlices

/-! ## Tier 0: геометрическая рекурсия ошибки -/

lemma error_recursion_aux (d : ℕ → ℝ) (q g : ℝ) (hq0 : 0 ≤ q) (hq1 : q < 1) (_hg : 0 ≤ g)
    (h_rec : ∀ n, d (n+1) ≤ q * d n + g) (h_0 : d 0 = 0) :
    ∀ n, d n ≤ g * (1 - q^n) / (1 - q) := by
  intro n
  induction n with
  | zero =>
    rw [h_0, pow_zero]
    simp
  | succ n ih =>
    calc d (n+1)
      _ ≤ q * d n + g := h_rec n
      _ ≤ q * (g * (1 - q^n) / (1 - q)) + g := by
        gcongr
      _ = g * (1 - q^(n+1)) / (1 - q) := by
        have h1 : 1 - q ≠ 0 := by linarith
        field_simp [h1]
        ring

/-! ## T1.2: точный наклон аффинной петли -/

lemma affine_loop_exact (B c ε : ℝ) (hB : B < 1) (_hε_lt : ε < 1) (_hε_pos : 0 < ε) (h_denom : 1 - B - ε ≠ 0) :
  let x0 := c / (1 - B)
  let xs := c / (1 - B - ε)
  xs - x0 = (c * ε) / ((1 - B - ε) * (1 - B)) := by
  dsimp
  have hB_ne : 1 - B ≠ 0 := by linarith
  field_simp [hB_ne, h_denom]
  ring

/-! ## T1.1: minimal two-point certificate -/

theorem certified_two_point
    (f0 fs : ℝ → ℝ) (x0 xs ε kappa : ℝ)
    (h_x0_fix : f0 x0 = x0) (h_xs_fix : fs xs = xs)
    (hε : 0 < ε) (hε' : ε < 1) (hK : kappa < 1 - ε)
    (h_x0_pos : 0 < x0) (h_x0_le_xs : x0 ≤ xs)
    (h_secant : f0 xs - f0 x0 ≤ kappa * (xs - x0))
    (h_slice_xs : fs xs = f0 xs / (1 - ε)) :
    0 ≤ (xs - x0) / x0 ∧
      (xs - x0) / x0 ≤ ε / (1 - ε - kappa) := by
  have hp : 0 < 1 - ε := by linarith
  have hg : 0 < 1 - ε - kappa := by linarith
  have hs : xs * (1 - ε) = f0 xs := by
    calc
      xs * (1 - ε) = fs xs * (1 - ε) := by rw [h_xs_fix]
      _ = f0 xs := by rw [h_slice_xs, div_mul_cancel₀ _ (ne_of_gt hp)]
  have hmul : (xs - x0) * (1 - ε - kappa) ≤ ε * x0 := by
    nlinarith only [h_secant, hs, h_x0_fix]
  constructor
  · exact div_nonneg (sub_nonneg.mpr h_x0_le_xs) (le_of_lt h_x0_pos)
  · exact (div_le_div_iff₀ h_x0_pos hg).2 hmul

-- Compatibility wrapper: the old global one-sided hypothesis is stronger.
theorem certified_two_point_seg
    (f0 fs : ℝ → ℝ) (x0 xs ε kappa : ℝ)
    (h_x0_fix : f0 x0 = x0) (h_xs_fix : fs xs = xs)
    (hε : 0 < ε) (hε' : ε < 1) (hK : kappa < 1 - ε) (_hK' : 0 ≤ kappa)
    (h_x0_pos : 0 < x0) (h_x0_le_xs : x0 ≤ xs)
    (h_lip : ∀ x y, x ≤ y → f0 y - f0 x ≤ kappa * (y - x))
    (h_slice : ∀ x, fs x = f0 x / (1 - ε)) :
    (xs - x0) / x0 ≤ ε / ((1 - ε) - kappa) :=
  (certified_two_point f0 fs x0 xs ε kappa h_x0_fix h_xs_fix hε hε' hK
    h_x0_pos h_x0_le_xs (h_lip x0 xs h_x0_le_xs) (h_slice xs)).2

/-! ## T1.3: trajectory bound, without asserting convergence -/

theorem certified_iterate_bound
    (f0 : ℝ → ℝ) (x : ℕ → ℝ) (x0 ε kappa : ℝ)
    (hfix : f0 x0 = x0) (hx0 : x 0 = x0)
    (hε : 0 < ε) (hε' : ε < 1) (hK0 : 0 ≤ kappa)
    (hK : kappa < 1 - ε) (hxpos : 0 < x0)
    (h_step : ∀ n, x (n+1) = f0 (x n) / (1 - ε))
    (h_anchor : ∀ n, f0 (x n) - f0 x0 ≤ kappa * (x n - x0)) :
    ∀ n, x n - x0 ≤
      (ε * x0 / (1 - ε)) * (1 - (kappa / (1 - ε))^n) /
        (1 - kappa / (1 - ε)) := by
  have hp : 0 < 1 - ε := by linarith
  have hq0 : 0 ≤ kappa / (1 - ε) := div_nonneg hK0 (le_of_lt hp)
  have hq1 : kappa / (1 - ε) < 1 := by
    apply (div_lt_iff₀ hp).2
    simpa using hK
  have hg0 : 0 ≤ ε * x0 / (1 - ε) :=
    div_nonneg (mul_nonneg (le_of_lt hε) (le_of_lt hxpos)) (le_of_lt hp)
  have hrec : ∀ n, x (n+1) - x0 ≤
      (kappa / (1 - ε)) * (x n - x0) + ε * x0 / (1 - ε) := by
    intro n
    have ha : f0 (x n) ≤ x0 + kappa * (x n - x0) := by
      linarith [h_anchor n]
    calc
      x (n+1) - x0 = f0 (x n) / (1 - ε) - x0 := by rw [h_step n]
      _ ≤ (x0 + kappa * (x n - x0)) / (1 - ε) - x0 :=
        sub_le_sub_right (div_le_div_of_nonneg_right ha (le_of_lt hp)) _
      _ = (kappa / (1 - ε)) * (x n - x0) + ε * x0 / (1 - ε) := by
        field_simp [ne_of_gt hp] <;> ring
  exact error_recursion_aux (fun n => x n - x0) _ _ hq0 hq1 hg0 hrec
    (by simp [hx0])

/-! ## Decision polarity for upper resource requirements -/
theorem upper_cap_sound (x0 xs cap : ℝ)
    (horder : x0 ≤ xs) (hcert : xs ≤ cap) : x0 ≤ cap :=
  le_trans horder hcert

#print axioms error_recursion_aux
#print axioms affine_loop_exact
#print axioms certified_two_point
#print axioms certified_two_point_seg
#print axioms certified_iterate_bound
#print axioms upper_cap_sound

end SoundSlices
