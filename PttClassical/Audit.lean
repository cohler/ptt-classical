import PttClassical.Bridgman
import PttClassical.Meaningfulness
import PttClassical.Thermo
import PttClassical.Aggregation
import PttClassical.Properties
import PttClassical.Required

set_option linter.style.header false

/-!
# Axiom audit

Prints the axioms used by every main theorem of the Physical Tether
Theorem formalization (`ptt-lean`) and of this companion library. The CI
workflow fails if any of them uses `sorry` or any axiom other than
`propext`, `Classical.choice`, `Quot.sound`.
-/

-- ptt-lean (paper v1.1)
#print axioms PTT.separation
#print axioms PTT.physical_tether
#print axioms PTT.valid_iff_tethered
#print axioms PTT.non_aggregation_pointwise
#print axioms PTT.non_aggregation_empty
#print axioms PTT.thermodynamic_application
#print axioms PTT.corollary_one

-- ptt-classical: Bridgman (1927)
#print axioms PttClassical.useful_iff_bridgman
#print axioms PttClassical.valid_iff_bridgman

-- ptt-classical: Suppes (1959), Suppes & Zinnes (1963), Roberts (1979)
#print axioms PttClassical.useful_iff_all_meaningful
#print axioms PttClassical.not_useful_iff
#print axioms PttClassical.valid_iff_all_meaningful
#print axioms PttClassical.not_valid_iff
#print axioms PttClassical.bridgman_iff_all_meaningful

-- ptt-classical: Zeroth Law and Clausius
#print axioms PttClassical.heat_flows_hot_to_cold
#print axioms PttClassical.nonEquilibrium_iff_no_temperature
#print axioms PttClassical.nonEquilibrium_iff_heat_flows
#print axioms PttClassical.requiresGlobalScalar_iff_reports_temperature
#print axioms PttClassical.not_valid_of_classical
#print axioms PttClassical.not_tethered_of_classical
#print axioms PttClassical.not_valid_of_heat_flow

-- ptt-classical: aggregator choice (PTT Definition 3(ii), Assumption 2)
#print axioms PttClassical.admissibleMaps_eq_empty
#print axioms PttClassical.useful_iff_fixed_by_laws
#print axioms PttClassical.not_useful_of_aggregator_choice
#print axioms PttClassical.not_valid_of_aggregator_choice
#print axioms PttClassical.not_tethered_of_aggregator_choice
#print axioms PttClassical.bridgman_on_all_aggregators
#print axioms PttClassical.not_bridgman_of_aggregator_choice
#print axioms PttClassical.meaningless_of_aggregator_choice
#print axioms PttClassical.not_valid_image_of_aggregator_choice

-- ptt-classical: GMST is none of the kinds of thermodynamic property
#print axioms PttClassical.mean_does_not_determine_additive
#print axioms PttClassical.additive_does_not_determine_mean
#print axioms PttClassical.additive_not_function_of_mean
#print axioms PttClassical.mean_not_function_of_additive
#print axioms PttClassical.mean_not_local_value
#print axioms PttClassical.same_energy_entropy_different_mean
#print axioms PttClassical.mean_not_function_of_energy_entropy
#print axioms PttClassical.useful_def3_iff_bridgman
#print axioms PttClassical.not_single_valued_of_aggregator_choice
#print axioms PttClassical.bridgman_iff_singleValued
#print axioms PttClassical.useful_iff_singleValued
#print axioms PttClassical.not_singleValued_of_aggregator_choice

-- ptt-classical: Definition 3(ii) with the aggregators the laws require
#print axioms PttClassical.admissibleMaps_eq_empty_of_none_required
#print axioms PttClassical.not_valid_of_none_required
#print axioms PttClassical.not_tethered_of_none_required
#print axioms PttClassical.no_law_required_aggregator
#print axioms PttClassical.gmst_not_valid_not_tethered
#print axioms PttClassical.admissibleDef3_iff_permitted_and_independent
#print axioms PttClassical.independentOfChoice_iff_one_quantity
#print axioms PttClassical.no_single_quantity_of_aggregator_choice
#print axioms PttClassical.no_aggregator_returns_temperature
#print axioms PttClassical.meaningless_of_empty
#print axioms PttClassical.not_valid_iff_meaningless
