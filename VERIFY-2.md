# Verification checklist: Physical Tether Theorem (part 2 of 2)

This is the second half of the checklist. `VERIFY-1.md` holds the header,
Part 1 (M1-M3) and Part 2 (D1-D9). Items cited across the two files (for
example D3, D7, D9) are the items defined there.

## Part 3. Non-aggregation (MATH)

**M4. Theorem 2 (Non-Aggregation).** A non-constant field has no single
value equal to it at every point; under `RequiresGlobalScalar` the set of
admissible mappings is empty. `PTT.non_aggregation_pointwise`,
`PTT.non_aggregation_empty`
Scope: Theorem 2(b) is about constructs proposed as the value of the
intensive variable for S. The paper's Appendix A.2 states that
`RequiresGlobalScalar` "is the correct operational reading of what an
intensive global construct requires" (D8). A construct not proposed as
such a value is outside its scope.

**M5. Theorem 3 (Thermodynamic Application).** Such a construct is neither
tethered nor valid. `PTT.thermodynamic_application`

**M6. Corollary 1.** Such a construct is not a scientifically valid probe.
`PTT.corollary_one`
Scope: as M4. The paper titles it "Conditional intensive-field corollary".

**M7. Full chain from the classical laws.** Zeroth Law, Clausius, a
non-equilibrium state, and mappings that report the temperature of S:
the construct is neither tethered nor valid.
`PttClassical.not_valid_of_classical`,
`PttClassical.not_tethered_of_classical`,
`PttClassical.not_valid_of_heat_flow`

**M8. Aggregator choice (Theorem 2(b), aggregation form).** Under
Assumption 2 no mapping satisfies Definition 3(ii); the set of admissible
mappings is empty; the construct is not useful, not valid, not tethered.
A construct built by aggregation passes Definition 8 exactly when the laws
fix its aggregator, so the criterion is not rigged.
`PttClassical.admissibleMaps_eq_empty`,
`PttClassical.useful_iff_fixed_by_laws`,
`PttClassical.not_useful_of_aggregator_choice`,
`PttClassical.not_valid_of_aggregator_choice`,
`PttClassical.not_tethered_of_aggregator_choice`.
This route does not depend on whether GMST is called a temperature, an
index, or anything else.

**M9. Route B is Bridgman's criterion itself.** Take the concept to be the
set of all aggregation operations in `F` (Bridgman: the
concept is synonymous with its set of operations). Bridgman's criterion
for ONE concept holds exactly when those operations agree up to
empirical-content equivalence; under aggregator choice it fails. The
criterion's statement (`bridgman_on_all_aggregators`) uses none of
Definitions 8, 9, 10.
`PttClassical.bridgman_on_all_aggregators`,
`PttClassical.not_bridgman_of_aggregator_choice`,
`PttClassical.useful_def3_iff_bridgman`.

**M10. Suppes-Zinnes applied to aggregation (conditional).** IF the
procedures in `F` are taken as admissible representations of one quantity,
and two of them are not equivalent, then some statement about empirical
content has a truth value that depends on which procedure is used: it is
physically meaningless in Suppes-Zinnes-Roberts's sense, and the set of
procedures is not a valid probe (Definition 9).
`PttClassical.meaningless_of_aggregator_choice`,
`PttClassical.not_valid_image_of_aggregator_choice`.
M10 is conditional on its IF and supplementary. D3's verdict for GMST does
not use it: D3 uses the empty set of admissible representations (M8, M13)
with `meaningless_of_empty`.

**M11. GMST is not energy, not entropy, not a local value.** Two states
of the surface can have the same internal energy and the same entropy and
different area-weighted means, so GMST is not a function of internal
energy and entropy; internal energy is not a function of GMST; GMST is not
the value of the field at any fixed point. A parcel of constant heat
capacity `c` at temperature `T` has internal energy `c T` and entropy
`c log T`, each up to a constant.
`PttClassical.same_energy_entropy_different_mean`,
`PttClassical.mean_not_function_of_energy_entropy`,
`PttClassical.mean_not_function_of_additive`,
`PttClassical.additive_not_function_of_mean`,
`PttClassical.mean_not_local_value`

**M12. Single-valuedness, as mathematics.** `graphOf M` is every
(physical state, value) pair a construct produces by any of its procedures.
`SingleValued symA G`: if the construct pairs state `s` with values `v` and
`w`, then `v` and `w` are equal up to empirical-content equivalence: one
value for one physical state (PTT Remark 4).
`PttClassical.useful_iff_singleValued`: Definition 8 (hence Definition 9)
holds exactly when the construct has an admissible mapping and is
single-valued. `PttClassical.bridgman_iff_singleValued`: Bridgman's
criterion is single-valuedness.
`PttClassical.not_singleValued_of_aggregator_choice`: a construct computed
by aggregators that are not equivalent is not single-valued; some physical
state receives two values.
With O3, GMST is not single-valued, hence not a useful or valid probe.
Bridgman p. 10 (D1) is the classical source for this item, not an objection
to it: non-equivalent operations are different concepts and "strictly there
should be a separate name" for each. GMST is ONE name used for non-equivalent
operations (O3). That is exactly what Bridgman's sentence forbids. Splitting
GMST into separately named procedures (one per agency) does not rescue it.
Each is published as an estimate of the same one quantity (NASA: GISTEMP v4
"is an estimate of global surface temperature change"), so they are
operations under one name (Route B). And the paper's construct, as
described, fixes none of the choices, so its permitted set holds
non-equivalent recipes (D9).

**M13. No aggregator returns a temperature of S (PTT Theorems 2 and 3).**
An aggregator for a construct proposed as the temperature of S would have
to return, at every state, the temperature of the system in the sense of
D4-D6; on a system with a non-constant temperature field no value is the
temperature of the system (D7), so the set of such aggregators is empty,
`F = ∅` (Theorem 2(a)); then no mapping is admissible (Theorem 2(b)), and
the construct is neither valid nor tethered (Theorem 3).
`PttClassical.no_law_required_aggregator`,
`PttClassical.admissibleMaps_eq_empty_of_none_required`,
`PttClassical.not_valid_of_none_required`,
`PttClassical.not_tethered_of_none_required`,
`PttClassical.gmst_not_valid_not_tethered`.
The hypothesis `hF` says which aggregators are in F: those that return a
temperature of S. The paper's Theorem 2(a) sentence, "the second law
supplies no aggregation operator that maps the local temperature field to
a temperature of S", is the conclusion `F = ∅`. "Temperature of S" has one classical meaning, the
Maxwell / Zeroth Law definition (D4-D6), which is `IsTemperatureOf`. It is
not an added restriction: an aggregator the laws supply for a temperature
of S returns a temperature of S by the meaning of the words.
`PttClassical.no_aggregator_returns_temperature` (no hypothesis on `F`): at
a non-equilibrium state NO aggregator, law-required or chosen, returns the
temperature of the system. Classical science and thermodynamics define no
other temperature of a system: there is no definition of a "temperature
statistic" or "temperature-valued statistic" anywhere in them. A number
produced by an aggregator at a non-equilibrium state is therefore not a
temperature of the system (Q1).
`no_law_required_aggregator` applies to any set of aggregators whose
members return a temperature of S, including the set permitted for a
construct proposed as the temperature of S (D9).

## Part 4. Application to the Earth's surface (OBSERVATION)

**O1. The Earth's surface is a non-equilibrium system.** At any single
moment, surface stations at different locations read different
temperatures (polar and tropical stations at the same UTC time differ by
tens of degrees). The local temperature field is non-constant, which is
`NonEquilibrium` (D7).

**O2. GMST, as used by the IPCC, NASA, and others, is calculated by
aggregating a local intensive temperature field over a non-equilibrium
system (the surface air and ocean water of the Earth) using an
area-weighted arithmetic mean** (IPCC 2018; Lenssen et al. 2019). GMST
therefore satisfies the paper's Assumption 1: a global construct on a
non-equilibrium system formed by combining local intensive values. Each
producer publishes the number as global surface temperature: the IPCC AR6
Summary for Policymakers (A.1.2) reports global surface temperature 1.09 °C
higher in 2011-2020 than 1850-1900; NASA states that GISTEMP v4 "is an
estimate of global surface temperature change".

**O3. Several procedures are published as GMST, and they are not
equivalent.** NASA GISS, NOAA, JMA, the UK Met Office (HadCRUT) and Berkeley
Earth each publish the output of their own procedure as GMST. These
procedures give different values for the same physical states; such
differences are widely documented across the published GMST datasets.
The procedures are different operations: for example, NOAA does not infer temperatures in polar regions
lacking observations and NASA does, which NASA states accounts for much of
the difference between the two records (https://www.nasa.gov/?p=51209).
Illustration: NASA GISS's 2020 value is above its 2016 value, and NOAA's 2020
value is below its 2016 value (https://www.nasa.gov/?p=51209). An opposite
ordering cannot be removed by any change of units or baseline, so the
procedures are not equivalent. That is the hypothesis of
`not_singleValued_of_aggregator_choice` (M12), applied to the set of
procedures published as GMST.

**O4. Heat capacity per unit area is not the same everywhere on the
surface.** An ocean grid box (mixed layer of water) and a dry-land grid box
(thin surface layer of soil and rock) have very different heat capacity
per unit area. So area weights and heat-capacity weights are not
proportional: `w x * a y ≠ w y * a x` for such a pair. Grid-box areas are
positive.

## Conclusion

### What classical thermodynamics and observation establish alone

O1, D4, D6, D7, O4, M11 (no PTT definition used):

1. The Earth's surface has no temperature.
2. GMST is not the temperature of the Earth's surface and carries no
   thermal meaning for it: for every value, a reference body at that value
   in contact with the surface exchanges energy with it somewhere.
3. Any statement that the surface, taken as one system, has a temperature,
   or that its temperature changed, is false.
4. GMST is not the surface's internal energy, not its entropy, and not a
   function of them.

### The paper's conclusion: GMST is untethered and physically meaningless

The paper adds no postulate to classical science. Its definitions are
proved equivalent to classical principles: Definitions 8 and 9 to
Bridgman's operational criterion and Suppes-Zinnes meaningfulness (D1, D2);
Definition 10 to Definition 8 (M2); `NonEquilibrium` and
`RequiresGlobalScalar` to Maxwell's definition of temperature and the
Zeroth Law (D7, D8); Definition 3(ii) to Definition 3(i) plus classical
realism (D9, M9).
Being computable from the state is not enough: the rules permitted for one
construct must give one value per state, whichever one a person chooses
(classical realism, D9), and one name must denote one set of operations
(Bridgman, D1).

The GMST conclusions (untethered, not valid, physically meaningless in the
sense of D3) follow by Route B alone: the hypothesis of Theorem 3 is
aggregator choice (Assumption 2, M8), and O3 supplies it. No claim that
GMST is a temperature is used. Route A additionally covers GMST as
published under the name "global surface temperature" (O2). The paper's
Conclusion section is a summary; its theorem-level content is Theorems
2(b) and 3.

**Route A (thermodynamic, the paper's own route).** O1, O2, D4 to D9, M4 to
M7, M13: GMST combines local intensive values over a non-equilibrium
system (O1, O2); no aggregator returns a temperature of S (M13), so
it has no admissible mapping (Definition 3(ii), D9); it is untethered and
not valid.

**Route B (aggregator choice).** O3, D1, D9, M8, M9, M12:
GMST's rule (grid, area weights, baseline, infilling, station selection) is
chosen, and the permitted choices are not equivalent.
GMST has no admissible mapping; it is untethered, not a scientifically
valid probe of physical reality (Definition 9), and physically meaningless.

## Provenance of every premise

| Premise | Lean name | Kind | Source |
|---|---|---|---|
| Bridgman's operational criterion | `BridgmanCriterion` | Classical | Bridgman 1927 (D1) |
| Meaningfulness of a measurement statement | `Meaningful` | Classical | Suppes 1959; Suppes & Zinnes 1963; Roberts 1979; KLST 1971 (D2) |
| Physically meaningless | `PhysicallyMeaningless` | Classical | Negation of D2 (D3) |
| Thermal equilibrium; Zeroth Law | `ThermalEquilibriumAt`, `ThermalContact.zeroth` | Classical | Maxwell 1871; Planck 1897 (D4) |
| Second Law, Clausius form | `ThermalContact.clausius_equal`, `clausius_out`, `clausius_in` | Classical | Clausius 1854; PTT Theorem 2(a) proof (D5) |
| Temperature of S | `IsTemperatureOf` | Classical definition applied to S | Maxwell 1871 (D6) |
| Admissibility (Definition 3(ii)) | `AdmissibleDef3`, `RequiresAggregatorChoice` | Classical: single-valuedness of a physical quantity; Bridgman's criterion | Classical realism; KLST 1971-1990; Bridgman 1927 via `not_single_valued_of_aggregator_choice`, `useful_def3_iff_bridgman` (D9) |
| Non-constant surface temperature field | `NonEquilibrium` | Observation | O1 |
| GMST published as "global surface temperature" | `IsTemperatureOf` applied to GMST (Route A only; Route B does not use it) | Observation | O2 |
| Non-equivalent procedures presented as computing GMST | `RequiresAggregatorChoice` | Observation (Route B) | O3 |
| Heat capacity per unit area differs across the surface | `w x * a y ≠ w y * a x` | Observation (M11) | O4 |

PTT definitions and their classical equivalents:

| PTT definition | Proved equivalent to | Theorem |
|---|---|---|
| Definition 8, Useful probe | Bridgman's criterion; Suppes-Zinnes meaningfulness | `useful_iff_bridgman`, `useful_iff_all_meaningful` |
| Definition 9, Valid probe | Same as Definition 8 | `valid_iff_bridgman`, `valid_iff_all_meaningful` |
| Definition 10, Tethered | Definition 8 | `PTT.physical_tether` |
| `NonEquilibrium` | No value is the temperature of S (Maxwell, Zeroth Law) | `nonEquilibrium_iff_no_temperature` |
| `RequiresGlobalScalar` | Every mapping reports the temperature of S (Maxwell) | `requiresGlobalScalar_iff_reports_temperature` |
| Definition 3(ii) with Definition 8 | Bridgman's criterion on the operations in `F` | `useful_def3_iff_bridgman` |
