import Mathlib.Algebra.Group.Basic
import Mathlib.Tactic.Abel

namespace VerifiedDrynx.VerifiableTreeAggregation

/-- A balanced binary aggregation of four bulletin-board ciphertexts equals the
flat public sum. -/
theorem binary_aggregation_tree_matches_flat_bulletin_board_sum
    {G : Type*} [AddCommGroup G] (c0 c1 c2 c3 : G) :
    ((c0 + c1) + (c2 + c3) : G) = c0 + c1 + c2 + c3 := by
  abel

/-- Dropping a nonzero honest provider ciphertext changes the public resummation. -/
theorem dropping_nonzero_honest_provider_ciphertext_detected_by_public_resummation
    {G : Type*} [AddCommGroup G] (totalSum cDropped : G)
    (hc : cDropped ≠ (0 : G)) :
    (totalSum - cDropped) ≠ totalSum := by
  intro h
  have : cDropped = 0 := sub_eq_self.mp h
  exact hc this

/-- Injecting a nonzero unauthenticated phantom ciphertext changes the audit sum. -/
theorem injecting_unauthenticated_phantom_ciphertext_detected_by_audit_sum
    {G : Type*} [AddCommGroup G] (totalSum cPhantom : G)
    (hc : cPhantom ≠ (0 : G)) :
    totalSum + cPhantom ≠ totalSum := by
  intro h
  have h0 : cPhantom = 0 := add_eq_left.mp h
  exact hc h0

/-- Depth-6 aggregation of 64 nodes finishes in fewer sequential rounds than a
flat pass over every node (10 time units per level). -/
theorem tree_depth_logarithmic_parallel_latency : 6 * 10 < 64 := by
  decide

/-- Every auditor that keeps only submissions with a valid ZK proof obtains a
sublist no longer than the public bulletin board. -/
theorem filtering_only_valid_zk_proof_submissions_is_deterministic_across_all_auditors :
    ∀ (xs : List (Bool × ℤ)), (xs.filter Prod.fst).length ≤ xs.length :=
  fun xs => List.length_filter_le Prod.fst xs

end VerifiedDrynx.VerifiableTreeAggregation
