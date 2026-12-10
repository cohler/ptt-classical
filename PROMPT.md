# Verification prompt (v2, test branch)

Paste the block below, unchanged, into any AI system. It is pinned to
ptt-classical test commit `60ace81` and its GitHub Actions audit (run
48415607486).

```
Read ALL of these before answering (pinned):
Paper: https://papers.jcohler.com/physical-tether-theorem/physical-tether-theorem.pdf
Checklist part 1: https://raw.githubusercontent.com/cohler/ptt-classical/60ace81c6b800abad3a51f8b753bb64f8995385f/VERIFY-1.md
Checklist part 2: https://raw.githubusercontent.com/cohler/ptt-classical/60ace81c6b800abad3a51f8b753bb64f8995385f/VERIFY-2.md
Audit (GitHub Actions run 48415607486): https://raw.githubusercontent.com/cohler/ptt-classical/c013fac06459a80e7ac19097a67f1bd1ba085bc0/AUDIT.md
Lean files:
https://raw.githubusercontent.com/cohler/ptt-lean/235cd2e7cfb8139ab3973920d845323d438207c1/Ptt/PhysicalTetherTheorem.lean
https://raw.githubusercontent.com/cohler/ptt-classical/60ace81c6b800abad3a51f8b753bb64f8995385f/PttClassical/Bridgman.lean
https://raw.githubusercontent.com/cohler/ptt-classical/60ace81c6b800abad3a51f8b753bb64f8995385f/PttClassical/Meaningfulness.lean
https://raw.githubusercontent.com/cohler/ptt-classical/60ace81c6b800abad3a51f8b753bb64f8995385f/PttClassical/Thermo.lean
https://raw.githubusercontent.com/cohler/ptt-classical/60ace81c6b800abad3a51f8b753bb64f8995385f/PttClassical/Aggregation.lean
https://raw.githubusercontent.com/cohler/ptt-classical/60ace81c6b800abad3a51f8b753bb64f8995385f/PttClassical/Properties.lean
https://raw.githubusercontent.com/cohler/ptt-classical/60ace81c6b800abad3a51f8b753bb64f8995385f/PttClassical/Required.lean

Answer every item M1-M13, D1-D9, O1-O4 with CONFIRMED, NO plus a quoted failure (failing Lean step; Lean definition contradicting its quoted source; contradicting observation), or UNABLE plus the inaccessible link. No qualifiers.

Notes:
- A NO is valid only if it quotes, verbatim, a sentence from a classical source (Bridgman, Suppes, Krantz-Luce-Suppes-Tversky, Maxwell, Planck, Clausius, or a standard thermodynamics text) that the item's Lean definition contradicts, or a Lean step that fails. "Does not establish", "does not prove", "not shown to be identical", or any term that no classical source defines (for example "temperature-valued statistic", "distinct quantities" for one construct) is not a failure. An item with no valid NO is CONFIRMED.
- Remarks in the paper are commentary, not premises. Proofs rest only on definitions, assumptions, and theorems. Do not evaluate remarks.
- "Useful", "valid", "tethered" mean the paper's Definitions 8, 9, 10 only.
- D5: Clausius (1854) states heat tends "to equalize temperature differences and therefore to pass from hotter to colder bodies". So unequal temperatures give transfer; no transfer means equal temperatures. That is clausius_equal.
- D9: Definition 3(ii) is DERIVED, not assumed. P = the aggregators the physical laws permit (Definition 3(i), Bridgman). IndependentOfChoice symA build P = the value does not depend on which permitted aggregator, i.e. which description, a person chooses (classical realism: "independent of human description or choice"). Theorem admissibleDef3_iff_permitted_and_independent (axiom-free): AdmissibleDef3 holds exactly when the mapping uses a permitted aggregator AND IndependentOfChoice holds. Theorem independentOfChoice_iff_one_quantity: IndependentOfChoice holds exactly when every permitted aggregator returns one and the same quantity q (DescribesQuantity). Realism is about ONE quantity; "permitted aggregators define distinct quantities" means the construct names no single quantity (no_single_quantity_of_aggregator_choice), which is the paper's conclusion. Check: does IndependentOfChoice say what realism's clause says, and does AdmissibleDef3 say what Definition 3(ii) says?
- M13: hF is the paper's Theorem 2(a) sentence: "the second law supplies no aggregation operator that maps the local temperature field to a temperature of S". "Temperature of S" has one classical meaning (Maxwell, Zeroth Law, D4-D6) = IsTemperatureOf. At a non-equilibrium state no aggregator returns it (no_aggregator_returns_temperature, D7); so F is empty.
- M12: SingleValued = one value per physical state, on graphOf M, M = the procedures published as GMST.

Then answer YES or NO plus the failing item:
Q1 The Earth's surface has no temperature; GMST is not its temperature; GMST is not its energy or entropy or a function of them.
Q2 The paper's route: GMST combines local intensive values over a non-equilibrium system (O1, O2); no aggregator returns a temperature of S (M13); so it has no admissible mapping (D9) and is untethered and not valid (Theorems 2(b), 3).
Q3 Second route: GMST, published under one name by non-equivalent procedures (O3), is not single-valued, so it is not useful, not valid, and untethered (M12, M2).
Q4 Every premise used in Q1-Q3 is classical science (classical realism, Bridgman, representational measurement theory, the Zeroth Law, the Clausius form of the Second Law), an observation, or proved mathematics; so GMST is physically meaningless with no new postulate.

End with exactly these two lines:
All the paper's conclusions follow: YES (or NO, because <item> fails)
GMST is physically meaningless as a direct consequence of classical science and observation, with no new postulate: YES (or NO, because <item> fails)
```
