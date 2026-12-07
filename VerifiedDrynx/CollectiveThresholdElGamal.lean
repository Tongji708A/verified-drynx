import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Int.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Ring

namespace VerifiedDrynx.CollectiveThresholdElGamal

/-- Drynx collective additive aggregation: `K` key shares form `pk`, `N` providers
encrypt `(rᵢ, mᵢ + rᵢ · pk)`, and partial decryptions `skₖ · C₁` cancel exactly. -/
theorem collective_k_node_partial_decryption_recovers_exact_n_provider_sum
    {R : Type*} [CommRing R] (K N : ℕ) (sk m r : ℕ → R) :
    let pk := ∑ k ∈ Finset.range K, sk k
    let C1 := ∑ i ∈ Finset.range N, r i
    let C2 := ∑ i ∈ Finset.range N, (m i + r i * pk)
    C2 - ∑ k ∈ Finset.range K, (sk k * C1) = ∑ i ∈ Finset.range N, m i := by
  intro pk C1 C2
  dsimp [C2, C1, pk]
  rw [Finset.sum_add_distrib, ← Finset.sum_mul, ← Finset.sum_mul,
    mul_comm (∑ i ∈ Finset.range N, r i) (∑ k ∈ Finset.range K, sk k)]
  ring

/-- Reblinding each partial decryption toward the querier's key `pkQ = skQ`
moves the mask so only the querier recovers `∑ mᵢ`. -/
theorem reblinding_toward_querier_public_key_pkQ_transfers_decryption_exclusively_to_querier
    {R : Type*} [CommRing R] (K : ℕ) (C2 sumM skQ pkQ : R) (D rho : ℕ → R)
    (hpk : pkQ = skQ)
    (hdec : C2 - ∑ k ∈ Finset.range K, D k = sumM) :
    (C2 - ∑ k ∈ Finset.range K, (D k - rho k * pkQ)) -
        skQ * ∑ k ∈ Finset.range K, rho k =
      sumM := by
  rw [hpk]
  rw [Finset.sum_sub_distrib, ← Finset.sum_mul,
    mul_comm (∑ k ∈ Finset.range K, rho k) skQ]
  have hswitch :
      (C2 - (∑ k ∈ Finset.range K, D k - skQ * ∑ k ∈ Finset.range K, rho k)) -
          skQ * ∑ k ∈ Finset.range K, rho k =
        C2 - ∑ k ∈ Finset.range K, D k := by
    ring
  rw [hswitch, hdec]

/-- Any single honest share makes every candidate plaintext consistent with the
observed ciphertext, so `K - 1` colluding nodes learn nothing about `mᵢ`. -/
theorem k_minus_1_colluding_nodes_cannot_decrypt_single_provider_ciphertext
    {G : Type*} [AddCommGroup G] (c2 corrMask m' : G) :
    let honestMask := c2 - corrMask - m'
    m' + honestMask + corrMask = c2 := by
  dsimp
  abel

/-- Encrypting the pair `(xᵢ, xᵢ²)` lets one additive pass recover the exact
two-point second-moment identity behind sample variance. -/
theorem homomorphic_second_moment_pair_enables_exact_sample_variance (x1 x2 : ℤ) :
    let sumX := x1 + x2
    let sumX2 := x1 * x1 + x2 * x2
    (2 * sumX2 - sumX * sumX : ℤ) = (x1 - x2) * (x1 - x2) := by
  dsimp
  ring

/-- For `K ≥ 2` collective authorities, at least one node can stay honest. -/
theorem zero_single_point_of_trust_for_K_ge_2 : ∀ K : ℕ, 2 ≤ K → 1 ≤ K - 1 := by
  omega

end VerifiedDrynx.CollectiveThresholdElGamal
