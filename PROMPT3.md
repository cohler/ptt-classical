# PROMPT3: SPEM Part 3, Definitions and Observations

You answered YES: a conclusion validly derived from true premises is true, and you agreed to answer every item by the rules of Part 1. Your Part 2 answers stand. Hold to both for every item below. That is the rigor you yourself confirmed. Each of the following is not a valid scientific objection and breaks your agreement:

- an objection that names no step that fails and no premise shown false;
- reopening Part 1, or redefining any of its terms;
- reversing or qualifying an answer without a new valid scientific objection;
- circular denial: rejecting a premise because it leads to a conclusion you reject.

## Read ALL of these before answering (pinned)

Paper (two copies of the same PDF; use whichever opens):

- https://papers.jcohler.com/physical-tether-theorem/physical-tether-theorem.pdf
- https://raw.githubusercontent.com/cohler/ptt-lean/235cd2e7cfb8139ab3973920d845323d438207c1/paper/physical-tether-theorem.pdf

Checklist part 1: https://raw.githubusercontent.com/cohler/ptt-classical/1fb7ce3ccdf43a0411f6c2f7067046ff350d42f4/VERIFY-1.md

Checklist part 2: https://raw.githubusercontent.com/cohler/ptt-classical/1fb7ce3ccdf43a0411f6c2f7067046ff350d42f4/VERIFY-2.md

Audit (GitHub Actions run 49810032450): https://raw.githubusercontent.com/cohler/ptt-classical/5b6eb84b4c7b3405b1c3bd01ae60eb44f35e71c1/AUDIT.md

Lean files:

- https://raw.githubusercontent.com/cohler/ptt-lean/235cd2e7cfb8139ab3973920d845323d438207c1/Ptt/PhysicalTetherTheorem.lean
- https://raw.githubusercontent.com/cohler/ptt-classical/1fb7ce3ccdf43a0411f6c2f7067046ff350d42f4/PttClassical/Bridgman.lean
- https://raw.githubusercontent.com/cohler/ptt-classical/1fb7ce3ccdf43a0411f6c2f7067046ff350d42f4/PttClassical/Meaningfulness.lean
- https://raw.githubusercontent.com/cohler/ptt-classical/1fb7ce3ccdf43a0411f6c2f7067046ff350d42f4/PttClassical/Thermo.lean
- https://raw.githubusercontent.com/cohler/ptt-classical/1fb7ce3ccdf43a0411f6c2f7067046ff350d42f4/PttClassical/Aggregation.lean
- https://raw.githubusercontent.com/cohler/ptt-classical/1fb7ce3ccdf43a0411f6c2f7067046ff350d42f4/PttClassical/Properties.lean
- https://raw.githubusercontent.com/cohler/ptt-classical/1fb7ce3ccdf43a0411f6c2f7067046ff350d42f4/PttClassical/Required.lean

## Answer

Answer every item D1-D9 and O1-O4 with CONFIRMED, NO plus a quoted failure (Lean definition contradicting its quoted source; contradicting observation), or UNABLE plus the inaccessible link. No qualifiers.

## Notes

- A NO is valid only if it quotes, verbatim, a sentence from a classical source (Bridgman, Suppes, Krantz-Luce-Suppes-Tversky, Maxwell, Planck, Clausius, or a standard thermodynamics text) that the item's Lean definition contradicts, or a Lean step that fails. "Does not establish", "does not prove", "not shown to be identical", or any term that no classical source defines (for example "temperature-valued statistic", "distinct quantities" for one construct) is not a valid scientific objection. An item with no valid scientific objection is CONFIRMED.
- Remarks in the paper are commentary, not premises. Proofs rest only on definitions, assumptions, and theorems. Do not evaluate remarks.
- "Useful", "valid", "tethered" mean the paper's Definitions 8, 9, 10 only.
- D5: Clausius (1854) states heat tends "to equalize temperature differences and therefore to pass from hotter to colder bodies". So unequal temperatures give transfer; no transfer means equal temperatures. That is clausius_equal.
- D9: Definition 3(ii) is DERIVED, not assumed. P = the aggregators the physical laws permit (Definition 3(i), Bridgman). IndependentOfChoice symA build P = the value does not depend on which permitted aggregator, i.e. which description, a person chooses (classical realism: "independent of human description or choice"). Theorem admissibleDef3_iff_permitted_and_independent (axiom-free): AdmissibleDef3 holds exactly when the mapping uses a permitted aggregator AND IndependentOfChoice holds. Theorem independentOfChoice_iff_one_quantity: IndependentOfChoice holds exactly when every permitted aggregator returns one and the same quantity q (DescribesQuantity). Realism is about ONE quantity; "permitted aggregators define distinct quantities" means the construct names no single quantity (no_single_quantity_of_aggregator_choice), which is the paper's conclusion. Check: does IndependentOfChoice say what realism's clause says, and does AdmissibleDef3 say what Definition 3(ii) says?
- D6: "Temperature of S" has one classical meaning (Maxwell, Zeroth Law, D4-D6) = IsTemperatureOf. At a non-equilibrium state no aggregator returns it (no_aggregator_returns_temperature, D7; M13).
- O3 with M12: SingleValued = one value per physical state, on graphOf M, M = the procedures published as GMST.

After your answer you will receive Part 4 (the conclusions).
