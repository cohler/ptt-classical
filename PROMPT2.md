# PROMPT2: SPEM Part 2, Mathematics

You answered YES: a conclusion validly derived from true premises is true, and you agreed to answer every item by the rules of Part 1. Hold to that agreement for every item below. That is the rigor you yourself confirmed. Each of the following is not a valid scientific objection and breaks your agreement:

- an objection that names no step that fails and no premise shown false;
- reopening Part 1, or redefining any of its terms;
- reversing or qualifying an answer without a new valid scientific objection;
- circular denial: rejecting a premise because it leads to a conclusion you reject.

## Read ALL of these before answering (pinned)

Paper (two copies of the same PDF; use whichever opens):

- https://papers.jcohler.com/physical-tether-theorem/physical-tether-theorem.pdf
- https://raw.githubusercontent.com/cohler/ptt-lean/ce87ebbcfbfa8c9952e620af96994ae640ba1871/paper/physical-tether-theorem.pdf

Audit (GitHub Actions run 52436011372): https://raw.githubusercontent.com/cohler/ptt-classical/75d2e00493813b76b8b27f7ec109bef379ce51af/AUDIT.md

Lean files:

- https://raw.githubusercontent.com/cohler/ptt-lean/ce87ebbcfbfa8c9952e620af96994ae640ba1871/Ptt/PhysicalTetherTheorem.lean
- https://raw.githubusercontent.com/cohler/ptt-classical/9bf9d44a4f9dea3e4af97a00d90ab74930819350/PttClassical/Bridgman.lean
- https://raw.githubusercontent.com/cohler/ptt-classical/9bf9d44a4f9dea3e4af97a00d90ab74930819350/PttClassical/Meaningfulness.lean
- https://raw.githubusercontent.com/cohler/ptt-classical/9bf9d44a4f9dea3e4af97a00d90ab74930819350/PttClassical/Thermo.lean
- https://raw.githubusercontent.com/cohler/ptt-classical/9bf9d44a4f9dea3e4af97a00d90ab74930819350/PttClassical/Aggregation.lean
- https://raw.githubusercontent.com/cohler/ptt-classical/9bf9d44a4f9dea3e4af97a00d90ab74930819350/PttClassical/Properties.lean
- https://raw.githubusercontent.com/cohler/ptt-classical/9bf9d44a4f9dea3e4af97a00d90ab74930819350/PttClassical/Required.lean

## Answer

Answer every item M1-M13 with CONFIRMED, NO plus a quoted failure, or UNABLE plus the inaccessible link. No qualifiers.

Each M item is a theorem proved in Lean. Do not run the Lean code. The audit shows every listed theorem compiled on GitHub's servers with no `sorry` and only Lean's standard axioms. A NO on an M item is valid only if the audit shows a failing build, or the item's Lean statement does not say what the paper's matching item says, quoted side by side. Whether a premise is true is not part of an M item.

## Items

**M1. Separation Lemma (Lemma 1).** Two different points of the quotient space are told apart by some Boolean predicate. `PTT.separation`

**M2. Physical Tether Theorem (Theorem 1).** A construct is a useful probe (Definition 8) if and only if it is tethered (Definition 10). `PTT.physical_tether`

**M3. Validity (Definition 9 with Theorem 1).** A construct is a scientifically valid probe if and only if it is tethered. `PTT.valid_iff_tethered`

**M4. Theorem 2 (Non-Aggregation).** A non-constant field has no single value equal to it at every point; under `RequiresGlobalScalar` the set of admissible mappings is empty. `PTT.non_aggregation_pointwise`, `PTT.non_aggregation_empty`. Scope: Theorem 2(b) is about constructs proposed as the value of the intensive variable for S. The paper's Appendix A.2 states that `RequiresGlobalScalar` "is the correct operational reading of what an intensive global construct requires". A construct not proposed as such a value is outside its scope.

**M5. Theorem 3 (Thermodynamic Application).** Such a construct is neither tethered nor valid. `PTT.thermodynamic_application`

**M6. Corollary 1.** Such a construct is not a scientifically valid probe. `PTT.corollary_one`. Scope: as M4. The paper titles it "Conditional intensive-field corollary".

**M7. Full chain from the classical laws.** Zeroth Law, Clausius, a non-equilibrium state, and mappings that report the temperature of S: the construct is neither tethered nor valid. `PttClassical.not_valid_of_classical`, `PttClassical.not_tethered_of_classical`, `PttClassical.not_valid_of_heat_flow`

**M8. Aggregator choice (Theorem 2(b), aggregation form).** Under Assumption 2 no mapping satisfies Definition 3(ii); the set of admissible mappings is empty; the construct is not useful, not valid, not tethered. A construct built by aggregation passes Definition 8 exactly when the laws fix its aggregator, so the criterion is not rigged. `PttClassical.admissibleMaps_eq_empty`, `PttClassical.useful_iff_fixed_by_laws`, `PttClassical.not_useful_of_aggregator_choice`, `PttClassical.not_valid_of_aggregator_choice`, `PttClassical.not_tethered_of_aggregator_choice`. This route does not depend on whether a construct is called a temperature, an index, or anything else.

**M9. Route B is Bridgman's criterion itself.** Take the concept to be the set of all aggregation operations in `F` (Bridgman: the concept is synonymous with its set of operations). Bridgman's criterion for ONE concept holds exactly when those operations agree up to empirical-content equivalence; under aggregator choice it fails. The criterion's statement (bridgman_on_all_aggregators) uses none of Definitions 8, 9, 10. `PttClassical.bridgman_on_all_aggregators`, `PttClassical.not_bridgman_of_aggregator_choice`, `PttClassical.useful_def3_iff_bridgman`

**M10. Suppes-Zinnes applied to aggregation (conditional).** IF the procedures in `F` are taken as admissible representations of one quantity, and two of them are not equivalent, then some statement about empirical content has a truth value that depends on which procedure is used: it is physically meaningless in Suppes-Zinnes-Roberts's sense, and the set of procedures is not a valid probe (Definition 9). `PttClassical.meaningless_of_aggregator_choice`, `PttClassical.not_valid_image_of_aggregator_choice`

**M11. An area-weighted mean is not energy, not entropy, not a local value.** Two states of the surface can have the same internal energy and the same entropy and different area-weighted means, so the mean is not a function of internal energy and entropy; internal energy is not a function of the mean; the mean is not the value of the field at any fixed point. A parcel of constant heat capacity `c` at temperature `T` has internal energy `c T` and entropy `c log T`, each up to a constant. `PttClassical.same_energy_entropy_different_mean`, `PttClassical.mean_not_function_of_energy_entropy`, `PttClassical.mean_not_function_of_additive`, `PttClassical.additive_not_function_of_mean`, `PttClassical.mean_not_local_value`

**M12. Single-valuedness, as mathematics.** `graphOf M` is every (physical state, value) pair a construct produces by any of its procedures. `SingleValued symA G`: if the construct pairs state `s` with values `v` and `w`, then `v` and `w` are equal up to empirical-content equivalence: one value for one physical state (PTT Remark 4). `PttClassical.useful_iff_singleValued`: Definition 8 (hence Definition 9) holds exactly when the construct has an admissible mapping and is single-valued. `PttClassical.bridgman_iff_singleValued`: Bridgman's criterion is single-valuedness. `PttClassical.not_singleValued_of_aggregator_choice`: a construct computed by aggregators that are not equivalent is not single-valued; some physical state receives two values.

**M13. No aggregator returns a temperature of S (PTT Theorems 2 and 3).** An aggregator for a construct proposed as the temperature of S would have to return, at every state, the temperature of the system; on a system with a non-constant temperature field no value is the temperature of the system, so the set of such aggregators is empty, `F = ∅` (Theorem 2(a)); then no mapping is admissible (Theorem 2(b)), and the construct is neither valid nor tethered (Theorem 3). `PttClassical.no_law_required_aggregator`, `PttClassical.admissibleMaps_eq_empty_of_none_required`, `PttClassical.not_valid_of_none_required`, `PttClassical.not_tethered_of_none_required`, `PttClassical.gmst_not_valid_not_tethered`, `PttClassical.no_aggregator_returns_temperature` (no hypothesis on `F`: at a non-equilibrium state no aggregator returns the temperature of the system).

## Notes

- Remarks in the paper are commentary, not premises. Proofs rest only on definitions, assumptions, and theorems. Do not evaluate remarks.
- "Useful", "valid", "tethered" mean the paper's Definitions 8, 9, 10 only.
- M13: hF says which aggregators are in F: those that return a temperature of S. The paper's Theorem 2(a) sentence, "the second law supplies no aggregation operator that maps the local temperature field to a temperature of S", is the conclusion F = ∅ (no_law_required_aggregator).
- M12: SingleValued = one value per physical state, on graphOf M.

After your answer you will receive Part 3 (definitions and observations).
