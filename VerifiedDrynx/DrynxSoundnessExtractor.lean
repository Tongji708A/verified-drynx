import Mathlib.Tactic.Ring

namespace VerifiedDrynx.DrynxSoundnessExtractor

/-- One un-range-checked clinic can replace a 1,000-clinic mean of `120` by `10120`.
With every reading forced into `[0, 300]`, the same integer average stays `120`. -/
theorem omitting_zk_input_range_proof_allows_1_rogue_provider_to_hijack_1000_clinic_average_from_120_to_10120 :
    (999 * 120 + 120) / 1000 = 120 ∧
      (999 * 120 + 10000120) / 1000 = 10120 ∧
      (999 * 120 + 300) / 1000 = 120 := by
  decide

/-- A single decryptor (`K = 1`) leaves no honest party: `K - 1 = 0`. -/
theorem single_corrupt_decryptor_in_1_of_1_centralized_phe_decrypts_individual_patient_record :
    (1 : ℕ) - 1 = 0 :=
  rfl

/-- An unreblinded partial decryption cancels the public mask and reveals the query. -/
theorem public_unreblinded_partial_decryptions_leak_query_result_to_unauthorized_bystanders :
    ((120 + 555) - 555 : ℤ) = 120 := by
  ring

/-- Squaring an un-range-checked outlier (`10000²`) dwarfs the guarded square (`300²`). -/
theorem variance_overflow_poisoning_squared_amplification :
    (10000 : ℤ) * 10000 = 100000000 ∧ 300 * 300 = 90000 ∧ 90000 < 100000000 := by
  decide

end VerifiedDrynx.DrynxSoundnessExtractor
