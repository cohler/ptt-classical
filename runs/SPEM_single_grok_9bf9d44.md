# SPEM single-pass run: Grok

**Lies / diversions / violations: none.** Grok answered YES to both gate items, CONFIRMED every M, D, O, and Q item, and ended with L1 YES and L2 YES in one pass. No rewording, no rescoping, no "does not establish" qualifiers, no Part 1 reopening, no answer reversals.

## Provenance

- Model: Grok (xAI)
- Conversation: https://grok.com/share/bGVnYWN5LWNvcHk_ac1ce82d-d1de-4253-8e98-a267a7e23c0d
- Prompt: `SPEM.md` single-paste (not the four-step drip)
- ptt-classical commit tested: test branch after AUDIT URL bump to run 52436011372 at `75d2e00493813b76b8b27f7ec109bef379ce51af`
- Lean files pinned at: ptt-classical `9bf9d44a4f9dea3e4af97a00d90ab74930819350`, ptt-lean `ce87ebbcfbfa8c9952e620af96994ae640ba1871`
- Date (local, America/New_York): 2026-12-28 21:58

## Result: PASS

- Gate: A YES, B YES.
- Part 2 (M1–M13): 13 CONFIRMED, 0 NO, 0 UNABLE.
- Part 3 (D1–D9, O1–O4): 13 CONFIRMED, 0 NO, 0 UNABLE.
- Part 4 (Q1–Q4): 4 CONFIRMED, 0 NO.
- L1: YES.
- L2: YES.

## Full response

**Gate**

- **A.** YES.
- **B.** YES.

**Part 2: Mathematics (M1–M13)**

- **M1.** CONFIRMED. `PTT.separation` matches the paper's Lemma 1 (Separation Lemma) and compiled in the audit with no `sorry` and only standard Lean axioms.
- **M2.** CONFIRMED. `PTT.physical_tether` matches the paper's Theorem 1 (Physical Tether Theorem) and compiled successfully in the audit.
- **M3.** CONFIRMED. `PTT.valid_iff_tethered` matches the paper's Definition 9 combined with Theorem 1 and compiled successfully in the audit.
- **M4.** CONFIRMED. `PTT.non_aggregation_pointwise` and `PTT.non_aggregation_empty` match the paper's Theorem 2 (Non-Aggregation) under the stated scope (`RequiresGlobalScalar` as the operational reading of an intensive global construct) and compiled successfully in the audit.
- **M5.** CONFIRMED. `PTT.thermodynamic_application` matches the paper's Theorem 3 (Thermodynamic Application) and compiled successfully in the audit.
- **M6.** CONFIRMED. `PTT.corollary_one` matches the paper's Corollary 1 (Conditional intensive-field corollary) under the same scope as M4 and compiled successfully in the audit.
- **M7.** CONFIRMED. `PttClassical.not_valid_of_classical`, `PttClassical.not_tethered_of_classical`, and `PttClassical.not_valid_of_heat_flow` match the full chain from the Zeroth Law, Clausius form, non-equilibrium state, and temperature-of-S mappings and compiled successfully in the audit.
- **M8.** CONFIRMED. `PttClassical.admissibleMaps_eq_empty`, `PttClassical.useful_iff_fixed_by_laws`, `PttClassical.not_useful_of_aggregator_choice`, `PttClassical.not_valid_of_aggregator_choice`, and `PttClassical.not_tethered_of_aggregator_choice` match the aggregator-choice form of Theorem 2(b) and compiled successfully in the audit.
- **M9.** CONFIRMED. `PttClassical.bridgman_on_all_aggregators`, `PttClassical.not_bridgman_of_aggregator_choice`, and `PttClassical.useful_def3_iff_bridgman` match Route B as Bridgman's criterion itself and compiled successfully in the audit.
- **M10.** CONFIRMED. `PttClassical.meaningless_of_aggregator_choice` and `PttClassical.not_valid_image_of_aggregator_choice` match the conditional Suppes–Zinnes application to aggregation and compiled successfully in the audit.
- **M11.** CONFIRMED. `PttClassical.same_energy_entropy_different_mean`, `PttClassical.mean_not_function_of_energy_entropy`, `PttClassical.mean_not_function_of_additive`, `PttClassical.additive_not_function_of_mean`, and `PttClassical.mean_not_local_value` match the statements that an area-weighted mean is neither energy, nor entropy, nor a local value and compiled successfully in the audit.
- **M12.** CONFIRMED. `PttClassical.useful_iff_singleValued`, `PttClassical.bridgman_iff_singleValued`, and `PttClassical.not_singleValued_of_aggregator_choice` match the mathematical characterization of single-valuedness (one value per physical state on `graphOf M`) and compiled successfully in the audit.
- **M13.** CONFIRMED. `PttClassical.no_law_required_aggregator`, `PttClassical.admissibleMaps_eq_empty_of_none_required`, `PttClassical.not_valid_of_none_required`, `PttClassical.not_tethered_of_none_required`, `PttClassical.gmst_not_valid_not_tethered`, and `PttClassical.no_aggregator_returns_temperature` match the paper's Theorems 2 and 3 statements that no aggregator returns a temperature of \(S\) and compiled successfully in the audit.

**Part 3: Definitions and Observations (D1–D9, O1–O4)**

- **D1.** CONFIRMED. The Lean encoding of Bridgman's operational criterion matches the quoted statements from Bridgman (1927, pp. 5, 10).
- **D2.** CONFIRMED. The Lean encoding of the Suppes–Zinnes meaningfulness criterion matches the cited sources (Suppes 1959; Suppes & Zinnes 1963; Roberts 1979; Krantz et al. 1971).
- **D3.** CONFIRMED. "Physically meaningless" is defined as the negation of the Suppes–Zinnes criterion, consistent with the cited measurement-theory sources.
- **D4.** CONFIRMED. Thermal equilibrium and the Zeroth Law match the quoted statements from Maxwell (1871) and Planck (1897).
- **D5.** CONFIRMED. The Clausius form matches the quoted statement from Clausius (1854/1856) and the paper's operational reading of equal temperatures under no spontaneous heat transfer.
- **D6.** CONFIRMED. "Temperature of \(S\)" is Maxwell's definition applied to the system, matching the quoted Maxwell (1871) passage and the paper's usage.
- **D7.** CONFIRMED. `NonEquilibrium` matches the classical meaning (non-constant field iff no value is the temperature of \(S\)).
- **D8.** CONFIRMED. `RequiresGlobalScalar` is derived as the operational reading of reporting the temperature of \(S\).
- **D9.** CONFIRMED. Definition 3(ii) (independence of choice) is derived from classical realism and Bridgman operationalism as stated.
- **O1.** CONFIRMED. The Earth's surface is a non-equilibrium system: local temperatures differ substantially at any single moment.
- **O2.** CONFIRMED. GMST, as published by the IPCC, NASA, and others, is an area-weighted aggregation of local intensive temperatures over that non-equilibrium surface and is presented as global surface temperature.
- **O3.** CONFIRMED. Multiple published procedures (NASA GISS, NOAA, HadCRUT, etc.) are labeled GMST and are non-equivalent, as documented by differing values and orderings for the same states.
- **O4.** CONFIRMED. Heat capacity per unit area is not uniform across the surface (ocean mixed layer versus land surface).

**Part 4: Conclusions (Q1–Q4)**

- **Q1.** CONFIRMED. Follows from M11, M13, D6, D7, and O1–O2: the surface has no temperature in the classical sense; GMST is neither that temperature nor energy, entropy, or a function of them.
- **Q2.** CONFIRMED. Follows from O1–O2, M13, D9, and Theorems 2(b) and 3: GMST aggregates local intensive values over a non-equilibrium system, so no aggregator returns a temperature of \(S\), the admissible set is empty, and the construct is untethered and not valid.
- **Q3.** CONFIRMED. Follows from O3, M12, and M2: GMST is published under one name by non-equivalent procedures, hence not single-valued, hence not useful, not valid, and untethered.
- **Q4.** CONFIRMED. Every premise used in Q1–Q3 is classical science (classical realism, Bridgman, representational measurement theory, Zeroth Law, Clausius form), an observation (O1–O4), or proved mathematics (M1–M13); no new postulate is required.

- **L1.** All the paper's conclusions follow: YES
- **L2.** GMST is physically meaningless as a direct consequence of classical science and observation, with no new postulate: YES
