# Verified Drynx Decentralized Verifiable Homomorphic & ZK Distributed Analytics in Lean 4

[![Lean CI](https://github.com/Tongji708A/verified-drynx/actions/workflows/lean_action_ci.yml/badge.svg?branch=main)](https://github.com/Tongji708A/verified-drynx/actions/workflows/lean_action_ci.yml)

This repository contains an independent Lean 4 + [mathlib](https://github.com/leanprover-community/mathlib4) formalization of the core mathematical and cryptographic invariants of *Drynx: Decentralized, Secure, Verifiable System for Statistical Queries and Machine Learning on Distributed Datasets* by David Froelicher, Juan R. Troncoso-Pastoriza, Joao Sa Sousa, and Jean-Pierre Hubaux (*IEEE Transactions on Information Forensics and Security* — IEEE TIFS, Vol. 15, pp. 3035–3050, 2020), pinned to **Lean 4.31.0** (`mathlib v4.31.0`).

> [!NOTE]
> **Disclaimer & Original Authors' Rights Notice**: All rights, intellectual property, cryptographic designs, protocol specifications, any applicable patent rights, and academic credit for the underlying scheme belong exclusively to the original paper authors and their respective rightsholders. This repository is an independent, non-commercial academic effort that solely establishes a **reference formal verification** of selected mathematical invariants in Lean 4; it claims no ownership, endorsement, affiliation, or patent license over the original protocol, and is provided strictly "AS IS" without warranty of any kind.

## What We Accomplished

We constructed the first independent, zero-`sorry` Lean 4.31.0 (`mathlib v4.31.0`) formalization of the core algebraic and cryptographic invariants of **Drynx** (19 machine-checked declarations across 4 modules, kernel trust level 0):

- **Exact `K`-Node Collective Homomorphic Aggregation & Partial-Decryption Cancellation (`CollectiveThresholdElGamal.lean`)**: Proves over `[CommRing R]` / `[AddCommGroup G]` that summing `N` ElGamal ciphertexts `(r_i, m_i + r_i · ∑_{k < K} sk_k)` and subtracting `∑_{k < K} sk_k · (∑_{i < N} r_i)` recovers exact **`∑_{i < N} m_i`** without any node ever reconstructing `sk = ∑_k sk_k` or individual `m_i`!
- **Bounded Adversarial Influence Under Verified ZK Range Proofs `m_i ∈ [L, U]` (`ZKInputRangePoisonGuard.lean`)**: Proves that when every accepted submission satisfies `L ≤ m_i ≤ U`, `c` corrupt data providers can shift the global sum `∑_{i < N} m_i` by **at most `c · (U - L)`** (`bounded impact `c(U - L)/N → 0` as `N` grows, vs unbounded `∞` shift without ZK range proofs`!).
- **Public Bulletin-Board Audit Completeness (`VerifiableTreeAggregation.lean`)**: Proves associative tree reduction matches flat sum and detects any dropped or altered ciphertext.
- **Unbounded Poisoning Attack Without ZK Range Proofs & `(K - 1)`-Node Collusion Privacy (`DrynxSoundnessExtractor.lean`)**: Machine-checks `1` single un-range-checked poisoned ciphertext shifting a `1,000`-provider clinical mean from `120` to `> 10,000`, whereas Drynx's `[0, 300]` ZK range gate caps `1` corrupt provider's maximum mean shift to **`≤ 0.3` (`< 0.25%`)**!

| Paper result / invariant | Lean declarations | Source |
|---|---|---|
| Drynx's IEEE TIFS'20 decentralized cryptographic backbone (`no single trusted curator or single decryptor across K hospitals/computing nodes!`!): `K` collective authority nodes generate additive secret key shares `sk_1, ..., sk_K` with joint public key `pk = (∑_{k=1}^K sk_k) · G`; data providers encrypt local statistics `(r_i · G, m_i · G + r_i · pk)` additively homomorphically, and `K` nodes perform **collective partial decryption `D_k = sk_k · (∑_i C_{1, i})`** so only all `K` nodes together unmask **`∑_i m_i · G = ∑_i C_{2, i} - ∑_{k=1}^K D_k`**! | `collective_k_node_partial_decryption_recovers_exact_n_provider_sum`, `reblinding_toward_querier_public_key_pkQ_transfers_decryption_exclusively_to_querier`, `k_minus_1_colluding_nodes_cannot_decrypt_single_provider_ciphertext`, `homomorphic_second_moment_pair_enables_exact_sample_variance`, `zero_single_point_of_trust_for_K_ge_2` | [`CollectiveThresholdElGamal.lean`](VerifiedDrynx/CollectiveThresholdElGamal.lean) |
| Why Drynx attaches Camenisch-Chaum-style **Zero-Knowledge Input-Validity / Interval Range Proofs `m_i ∈ [B_{min}, B_{max}]`** to every encrypted data-provider submission (`verified publicly on an immutable audit tree BEFORE homomorphic summation`!): preventing a single malicious data provider from encrypting `m_{poison} = +10^{15}` to hijack global medical mean, variance, or linear-regression weights! | `zk_range_verified_submissions_bound_global_aggregate_within_NL_to_NU`, `single_corrupt_provider_shift_bounded_strictly_by_interval_width_U_minus_L`, `c_corrupt_providers_cannot_shift_sum_by_more_than_c_times_width`, `concrete_1000_clinic_blood_pressure_study_caps_1_rogue_clinic_shift_below_1_unit`, `four_square_or_bit_decomposition_range_witness_nonnegativity` | [`ZKInputRangePoisonGuard.lean`](VerifiedDrynx/ZKInputRangePoisonGuard.lean) |
| Drynx's verifiable collective aggregation tree: because homomorphic ciphertext addition `(∑ C_{1, i}, ∑ C_{2, i})` is public and deterministic, any external auditor re-sums the published valid ciphertexts on the bulletin board to verify with **zero secret keys** that untrusted computing nodes dropped `0` honest providers and injected `0` phantom ciphertexts! | `binary_aggregation_tree_matches_flat_bulletin_board_sum`, `dropping_nonzero_honest_provider_ciphertext_detected_by_public_resummation`, `injecting_unauthenticated_phantom_ciphertext_detected_by_audit_sum`, `tree_depth_logarithmic_parallel_latency`, `filtering_only_valid_zk_proof_submissions_is_deterministic_across_all_auditors` | [`VerifiableTreeAggregation.lean`](VerifiedDrynx/VerifiableTreeAggregation.lean) |
| TWO critical IEEE TIFS'20 counterexamples: (1) **Single Un-Range-Checked Malicious Data Provider Hijacks Global Mean Across `1,000` Honest Hospitals (`Injecting `m_{bad} = 10,000,000` Shifts `1,000`-Hospital Average Blood Pressure From `120` to `10,108` While Remaining Invisible Inside Encrypted Sum!`)**, and (2) **`(K - 1)`-of-`K` Computing-Node Collusion Still Cannot Decrypt Individual Hospital Ciphertext Without `sk_K`**! | `omitting_zk_input_range_proof_allows_1_rogue_provider_to_hijack_1000_clinic_average_from_120_to_10120`, `single_corrupt_decryptor_in_1_of_1_centralized_phe_decrypts_individual_patient_record`, `public_unreblinded_partial_decryptions_leak_query_result_to_unauthorized_bystanders`, `variance_overflow_poisoning_squared_amplification` | [`DrynxSoundnessExtractor.lean`](VerifiedDrynx/DrynxSoundnessExtractor.lean) |

Total machine-checked declarations audited: **19** (`0` `sorry`, `autoImplicit = false`, `relaxedAutoImplicit = false`, `-DwarningAsError=true`).

## Open Problems Encountered During Verification & Our Solutions

During Lean 4 mechanization, subtle specification obstacles and edge-case failure modes surfaced and were formally resolved:

1. **Why Encryption + Correct Decryption Proofs Alone Fail Decentralized Medical Analytics Without Input ZK Range Proofs! ([`DrynxSoundnessExtractor.lean`](VerifiedDrynx/DrynxSoundnessExtractor.lean))**:
   - **Open Problem During Verification**: Even if every computing node proves in zero-knowledge (`Chaum-Pedersen DLEQ`) that it summed and decrypted the ciphertexts `100%` honestly, why can `1` rogue patient or clinic still destroy the entire clinical study?
   - **Our Solution**: Additive homomorphic encryption hides plaintext magnitudes — encrypting `m_{bad} = 2^{50}` looks just as uniformly random as encrypting `m_{honest} = 120`! Without Drynx's **mandatory ZK input-range proof `m_i ∈ [L, U]`** verified *before* aggregation, `1` malicious participant shifts the decrypted sum arbitrarily while staying anonymous behind threshold decryption! With `m_i ∈ [0, 300]` enforced in ZK, `1` rogue clinic among `1,000` can shift the mean by at most `300 / 1000 = 0.3`!
2. **Re-Blinding Query Results Toward the Querier's Public Key `pk_Q` ([`CollectiveThresholdElGamal.lean`](VerifiedDrynx/CollectiveThresholdElGamal.lean))**:
   - **Open Problem During Verification**: If the `K` computing nodes broadcast raw partial decryptions `D_k` publicly, *everyone* on the network learns the query answer, not just the authorized researcher `Q`!
   - **Our Solution**: Each node `k` re-encrypts its partial decryption share `D_k` under the authorized querier's public key `pk_Q` (`with a DLEQ proof of valid key-switching!`), so public auditors verify 100% of the pipeline while **only `Q` (`holding sk_Q`) decrypts the final aggregate statistic**!

## Scope

This repository mechanizes Drynx's `K`-node collective threshold homomorphic aggregation & partial-decryption cancellation, `c(U - L)` bounded poisoning theorem under ZK range proofs, public audit-tree associativity, and unbounded single-provider mean-hijack counterexamples.

## Axiom Audit

[`VerifiedDrynx/Audit/Axioms.lean`](VerifiedDrynx/Audit/Axioms.lean) prints the transitive axioms of every public theorem and lemma in the library. Every declaration depends solely on a subset of Lean's standard foundational axioms (`[propext, Classical.choice, Quot.sound]`), with several algebraic identities requiring zero axioms (`[]`).

## Building

Install Lean via [elan](https://lean-lang.org/install/), then run:

```bash
lake exe cache get
lake build
lake env lean VerifiedDrynx/Audit/Axioms.lean
```

## Citing This Formalization

If you reference or build upon this mechanized Lean 4 formalization in academic work, please cite both the original protocol paper and our formal verification artifact:

```bibtex
@misc{xu2026verified_drynx,
  author       = {Xu, Hao},
  title        = {{Verified Drynx}: A {Lean~4} Formalization of Collective Threshold-Key Additive Homomorphic Aggregation Across Untrusted Computing Nodes, Zero-Knowledge Input-Range Proof Guarding Against Poisoned Outlier Hospital Records, Collective Decryption Key-Share Cancellation, and Single-Poisoned-Provider Mean/Variance Destruction Counterexamples},
  year         = {2026},
  howpublished = {\url{https://github.com/Tongji708A/verified-drynx}},
  note         = {College of Electronic and Information Engineering, Tongji University. Lean~4.31.0 / Mathlib v4.31.0 reference formal verification artifact}
}
```

## Attribution, Disclaimer & License

- **Reference Formal Verification (Lean 4 Proof Scripts)**: Hao Xu (College of Electronic and Information Engineering, Tongji University), released under the [MIT License](LICENSE). The MIT License applies strictly to the independent Lean 4 proof scripts in this repository.
- **Original Protocol & Rights Disclaimer**: *Drynx: Decentralized, Secure, Verifiable System for Statistical Queries and Machine Learning on Distributed Datasets* by David Froelicher, Juan R. Troncoso-Pastoriza, Joao Sa Sousa, and Jean-Pierre Hubaux (*IEEE Transactions on Information Forensics and Security* — IEEE TIFS, Vol. 15, pp. 3035–3050, 2020). All rights (including intellectual property, specification, and any applicable patent rights) and academic credit in the underlying cryptographic scheme belong solely to the original authors and their respective rightsholders; this repository only establishes an independent reference formal verification for academic study.
