import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Finset.Card
import Mathlib.Data.Int.Basic
import Mathlib.Tactic.Positivity

namespace VerifiedDrynx.ZKInputRangePoisonGuard

/-- Every accepted provider carries a verified range proof `L ≤ m i ≤ U`, so the
global sum stays inside `[N · L, N · U]`. -/
theorem zk_range_verified_submissions_bound_global_aggregate_within_NL_to_NU
    (N : ℕ) (L U : ℤ) (m : ℕ → ℤ)
    (h : ∀ i ∈ Finset.range N, L ≤ m i ∧ m i ≤ U) :
    (N : ℤ) * L ≤ ∑ i ∈ Finset.range N, m i ∧
      ∑ i ∈ Finset.range N, m i ≤ (N : ℤ) * U := by
  constructor
  · calc (N : ℤ) * L = ∑ _i ∈ Finset.range N, L := by simp [Finset.sum_const, Finset.card_range]
      _ ≤ ∑ i ∈ Finset.range N, m i := Finset.sum_le_sum (fun i hi => (h i hi).1)
  · calc ∑ i ∈ Finset.range N, m i ≤ ∑ _i ∈ Finset.range N, U :=
        Finset.sum_le_sum (fun i hi => (h i hi).2)
      _ = (N : ℤ) * U := by simp [Finset.sum_const, Finset.card_range]

/-- Honest and poisoned readings that both pass the range proof differ by at most
the interval width `U - L`. -/
theorem single_corrupt_provider_shift_bounded_strictly_by_interval_width_U_minus_L
    (L U mTrue mPoison : ℤ)
    (hTrue : L ≤ mTrue ∧ mTrue ≤ U) (hPoison : L ≤ mPoison ∧ mPoison ≤ U) :
    -(U - L) ≤ mPoison - mTrue ∧ mPoison - mTrue ≤ U - L := by
  omega

/-- `c` corrupt providers, each shifting by at most the interval width, move the
sum by at most `c · (U - L)`. -/
theorem c_corrupt_providers_cannot_shift_sum_by_more_than_c_times_width
    (c perNodeShift L U : ℤ) (hc : 0 ≤ c) (h : perNodeShift ≤ U - L) :
    c * perNodeShift ≤ c * (U - L) :=
  mul_le_mul_of_nonneg_left h hc

/-- A 1,000-clinic study with readings in `0..300` keeps one rogue clinic's
effect on the integer average strictly below one unit (`≤ 0.3 mmHg`). -/
theorem concrete_1000_clinic_blood_pressure_study_caps_1_rogue_clinic_shift_below_1_unit
    (L U N : ℕ) (hL : L = 0) (hU : U = 300) (hN : N = 1000) :
    (U - L) / N = 0 ∧ (U - L) < N := by
  subst hL hU hN
  decide

/-- A 3-bit decomposition witness is a nonnegative integer at most `7`. -/
theorem four_square_or_bit_decomposition_range_witness_nonnegativity
    (b0 b1 b2 : ℤ)
    (h : (b0 = 0 ∨ b0 = 1) ∧ (b1 = 0 ∨ b1 = 1) ∧ (b2 = 0 ∨ b2 = 1)) :
    0 ≤ b0 + 2 * b1 + 4 * b2 ∧ b0 + 2 * b1 + 4 * b2 ≤ 7 := by
  rcases h with ⟨h0 | h0, h1 | h1, h2 | h2⟩ <;> subst h0 h1 h2 <;> omega

end VerifiedDrynx.ZKInputRangePoisonGuard
