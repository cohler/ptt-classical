import PttClassical.Meaningfulness

set_option linter.style.header false

/-!
# Aggregator choice: PTT Definition 3(ii), Assumption 2, Theorem 2(b)

`ptt-lean` encodes the thermodynamic route to non-validity through the
hypothesis `RequiresGlobalScalar`. The PTT paper has a second route that
does not mention temperature at all, and that route is formalized here.

## The paper's text

* Definition 3(ii): an admissible operational mapping has any aggregation
  operator uniquely fixed by the governing laws, up to empirical-content
  equivalence.
* Definition 5: two mappings are equivalent when they have the same image
  in the quotient space, `ind symA φ = ind symA ψ` (`PTT.equivMap`).
* Assumption 2: the construction of the construct requires choosing an
  aggregation operator from a family of possible aggregators.
* Theorem 2(b): no map satisfies Definition 3, so the set of admissible
  mappings is empty.

## Vocabulary

* `Agg` : aggregation operators (choices of grid, area weights, baseline,
  infilling, station selection, and so on).
* `build : Agg → S → R` : the mapping obtained by using aggregator `a`.
* `F : Set Agg` : a set of aggregators for one construct; with `F` the
  set the physical laws permit for that construct (Definition 3(i)), see
  `admissibleDef3_iff_permitted_and_independent`.
* `AggEquiv symA build a b` : aggregators `a` and `b` give equivalent
  mappings in the sense of Definition 5.
* `AdmissibleDef3 symA build F φ` : `φ` is built with an aggregator in `F`
  that is equivalent to every aggregator in `F`, that is, the value is the
  same whichever member of `F` is used, up to empirical-content equivalence
  (Definition 3(ii)).
* `RequiresAggregatorChoice symA build F` : `F` contains two
  aggregators that are NOT equivalent (Assumption 2).

## Results

* `admissibleMaps_eq_empty` : under Assumption 2 no mapping satisfies
  Definition 3(ii). The set of admissible mappings is empty (Theorem 2(b)).
* `useful_iff_fixed_by_laws` : a construct built by aggregation is a useful
  probe (Definition 8) EXACTLY when `F` is nonempty and all its members
  agree up to equivalence. The criterion is not rigged: a set of agreeing
  aggregators passes.
* `not_useful_of_aggregator_choice`, `not_valid_of_aggregator_choice`,
  `not_tethered_of_aggregator_choice` : under Assumption 2 the construct is
  not useful, not valid, not tethered.

This route does not depend on whether the construct is called a
temperature, an index, or anything else, and it does not depend on whether
two available aggregators happen to give different numbers in some state:
a chosen aggregator is not admissible at all.
-/

namespace PttClassical

open PTT

variable {S R Agg : Type*}

/-- Aggregators `a` and `b` give mappings that are equivalent in the sense
of PTT Definition 5. -/
def AggEquiv (symA : Setoid R) (build : Agg → S → R) (a b : Agg) : Prop :=
  equivMap symA (build a) (build b)

/-- PTT Definition 3(ii): `φ` is built with an aggregator in `F` that is
equivalent to every member of `F`, up to empirical-content equivalence. -/
def AdmissibleDef3 (symA : Setoid R) (build : Agg → S → R) (F : Set Agg)
    (φ : S → R) : Prop :=
  ∃ a ∈ F, φ = build a ∧ ∀ b ∈ F, AggEquiv symA build a b

/-- Classical realism, the clause "independent of human description or
choice": with `P` the aggregators the physical laws permit (Definition
3(i)), the value does not depend on which permitted aggregator, that is,
which description, a person chooses. -/
def IndependentOfChoice (symA : Setoid R) (build : Agg → S → R) (P : Set Agg) :
    Prop :=
  ∀ a ∈ P, ∀ b ∈ P, AggEquiv symA build a b

/-- Definition 3(ii) DERIVED from Definition 3(i) and classical realism.
With `P` the aggregators the physical laws permit, a mapping satisfies
Definition 3(ii) exactly when it is built with a permitted aggregator
(Definition 3(i)) and its value is independent of which permitted
aggregator is chosen (classical realism). -/
theorem admissibleDef3_iff_permitted_and_independent (symA : Setoid R)
    (build : Agg → S → R) (P : Set Agg) (φ : S → R) :
    AdmissibleDef3 symA build P φ ↔
      (∃ a ∈ P, φ = build a) ∧ IndependentOfChoice symA build P := by
  constructor
  · rintro ⟨a, ha, hφ, hall⟩
    refine ⟨⟨a, ha, hφ⟩, ?_⟩
    intro b hb c hc
    have hab : AggEquiv symA build a b := hall b hb
    have hac : AggEquiv symA build a c := hall c hc
    unfold AggEquiv equivMap at hab hac ⊢
    exact hab.symm.trans hac
  · rintro ⟨⟨a, ha, hφ⟩, hind⟩
    exact ⟨a, ha, hφ, fun b hb => hind a ha b hb⟩

/-- The set of mappings admissible under Definition 3(ii). -/
def admissibleMaps (symA : Setoid R) (build : Agg → S → R) (F : Set Agg) :
    Set (S → R) :=
  {φ | AdmissibleDef3 symA build F φ}

/-- `F` contains two aggregators that are not
equivalent, so the construction requires a choice. -/
def RequiresAggregatorChoice (symA : Setoid R) (build : Agg → S → R)
    (F : Set Agg) : Prop :=
  ∃ a ∈ F, ∃ b ∈ F, ¬ AggEquiv symA build a b

/-- PTT Theorem 2(b), aggregation form: under Assumption 2 no mapping is
admissible. -/
theorem admissibleMaps_eq_empty (symA : Setoid R) (build : Agg → S → R)
    (F : Set Agg) (h : RequiresAggregatorChoice symA build F) :
    admissibleMaps symA build F = ∅ := by
  ext φ
  simp only [Set.mem_empty_iff_false, iff_false]
  rintro ⟨a, -, -, hall⟩
  obtain ⟨b, hb, c, hc, hbc⟩ := h
  apply hbc
  have hab : AggEquiv symA build a b := hall b hb
  have hac : AggEquiv symA build a c := hall c hc
  unfold AggEquiv equivMap at hab hac ⊢
  exact hab.symm.trans hac

/-- A construct built by aggregation is a useful probe (Definition 8)
exactly when `F` is nonempty and all its members agree up to equivalence. -/
theorem useful_iff_fixed_by_laws (symA : Setoid R) (build : Agg → S → R)
    (F : Set Agg) :
    Useful symA (admissibleMaps symA build F) ↔
      F.Nonempty ∧ ¬ RequiresAggregatorChoice symA build F := by
  constructor
  · intro hU
    have hne := hU.1
    refine ⟨?_, fun h => ?_⟩
    · obtain ⟨φ, a, ha, -, -⟩ := hne
      exact ⟨a, ha⟩
    · rw [admissibleMaps_eq_empty symA build F h] at hne
      exact Set.not_nonempty_empty hne
  · rintro ⟨⟨a, ha⟩, hfix⟩
    have hall : ∀ b ∈ F, ∀ c ∈ F, AggEquiv symA build b c := by
      intro b hb c hc
      by_contra hbc
      exact hfix ⟨b, hb, c, hc, hbc⟩
    refine ⟨⟨build a, a, ha, rfl, fun b hb => hall a ha b hb⟩, ?_⟩
    intro s P φ ψ hφ hψ
    obtain ⟨b, hb, rfl, -⟩ := hφ
    obtain ⟨c, hc, rfl, -⟩ := hψ
    have hbc : AggEquiv symA build b c := hall b hb c hc
    unfold AggEquiv equivMap at hbc
    rw [hbc]

/-- Under Assumption 2 the construct is not a useful probe (Definition 8). -/
theorem not_useful_of_aggregator_choice (symA : Setoid R) (build : Agg → S → R)
    (F : Set Agg) (h : RequiresAggregatorChoice symA build F) :
    ¬ Useful symA (admissibleMaps symA build F) := fun hU =>
  ((useful_iff_fixed_by_laws symA build F).mp hU).2 h

/-- Under Assumption 2 the construct is not a scientifically valid probe
(Definition 9). -/
theorem not_valid_of_aggregator_choice (symA : Setoid R) (build : Agg → S → R)
    (F : Set Agg) (h : RequiresAggregatorChoice symA build F) :
    ¬ Valid symA (admissibleMaps symA build F) :=
  not_useful_of_aggregator_choice symA build F h

/-- Under Assumption 2 the construct is not tethered (Definition 10). -/
theorem not_tethered_of_aggregator_choice (symA : Setoid R)
    (build : Agg → S → R) (F : Set Agg)
    (h : RequiresAggregatorChoice symA build F) :
    ¬ Tethered symA (admissibleMaps symA build F) := fun hT =>
  not_useful_of_aggregator_choice symA build F h
    ((physical_tether symA _).mpr hT)

/-- Route B is Bridgman's criterion itself. Take the concept to be the set of
all aggregation operations in `F` (Bridgman 1927: the concept
is synonymous with its set of operations). Bridgman's criterion for ONE
concept holds exactly when all aggregators in `F` agree up to equivalence.
Under Assumption 2 it fails. No PTT definition is used in the statement. -/
theorem bridgman_on_all_aggregators (symA : Setoid R) (build : Agg → S → R)
    (F : Set Agg) :
    BridgmanCriterion symA (build '' F) ↔
      F.Nonempty ∧ ¬ RequiresAggregatorChoice symA build F := by
  constructor
  · rintro ⟨⟨φ, a, ha, -⟩, hagree⟩
    refine ⟨⟨a, ha⟩, ?_⟩
    rintro ⟨b, hb, c, hc, hbc⟩
    apply hbc
    unfold AggEquiv equivMap
    funext s
    exact (ind_eq_iff symA (build b) (build c) s).mpr
      (hagree ⟨b, hb, rfl⟩ ⟨c, hc, rfl⟩ s)
  · rintro ⟨⟨a, ha⟩, hfix⟩
    refine ⟨⟨build a, a, ha, rfl⟩, ?_⟩
    rintro φ ψ ⟨b, hb, rfl⟩ ⟨c, hc, rfl⟩ s
    have hbc : AggEquiv symA build b c := by
      by_contra h
      exact hfix ⟨b, hb, c, hc, h⟩
    unfold AggEquiv equivMap at hbc
    exact (ind_eq_iff symA (build b) (build c) s).mp (congrFun hbc s)

/-- Under Assumption 2, the operations that compute the construct do not
define one concept in Bridgman's sense. -/
theorem not_bridgman_of_aggregator_choice (symA : Setoid R)
    (build : Agg → S → R) (F : Set Agg)
    (h : RequiresAggregatorChoice symA build F) :
    ¬ BridgmanCriterion symA (build '' F) := fun hB =>
  ((bridgman_on_all_aggregators symA build F).mp hB).2 h

/-- Route B without Definition 3(ii). Let `F` be the procedures that are
presented as computing the same quantity (an observation, not a law). If two
of them are not equivalent, then some statement about empirical content has
a truth value that depends on which procedure is used: it is physically
meaningless in the sense of Suppes (1959), Suppes & Zinnes (1963) and
Roberts (1979). -/
theorem meaningless_of_aggregator_choice (symA : Setoid R) (build : Agg → S → R)
    (F : Set Agg) (h : RequiresAggregatorChoice symA build F) :
    ∃ σ : R → Bool, StatementRespects symA σ ∧ PhysicallyMeaningless (build '' F) σ := by
  have hnotU : ¬ Useful symA (build '' F) := fun hU =>
    not_bridgman_of_aggregator_choice symA build F h ((useful_iff_bridgman symA _).mp hU)
  rcases (not_useful_iff symA (build '' F)).mp hnotU with hempty | hσ
  · exfalso
    obtain ⟨a, ha, -⟩ := h
    have hmem : build a ∈ build '' F := ⟨a, ha, rfl⟩
    rw [hempty] at hmem
    exact (Set.mem_empty_iff_false _).mp hmem
  · exact hσ

/-- Route B without Definition 3(ii): the set of procedures presented as
computing the construct is not a valid probe (Definition 9). -/
theorem not_valid_image_of_aggregator_choice (symA : Setoid R)
    (build : Agg → S → R) (F : Set Agg)
    (h : RequiresAggregatorChoice symA build F) :
    ¬ Valid symA (build '' F) := fun hV =>
  not_bridgman_of_aggregator_choice symA build F h ((valid_iff_bridgman symA _).mp hV)

/-- Definition 3(ii) adds no postulate to classical science. A construct
built by aggregation satisfies PTT Definition 8 under Definition 3(ii)
exactly when the operations in `F` satisfy Bridgman's (1927)
operational criterion. -/
theorem useful_def3_iff_bridgman (symA : Setoid R) (build : Agg → S → R)
    (F : Set Agg) :
    Useful symA (admissibleMaps symA build F) ↔ BridgmanCriterion symA (build '' F) :=
  (useful_iff_fixed_by_laws symA build F).trans
    (bridgman_on_all_aggregators symA build F).symm

/-- Classical realism, single-valuedness (PTT Definition 3(ii), Remark 4).
If the construct requires a choice between aggregators that are not
equivalent, then some physical state is assigned two values that differ in
empirical content, one for each choice: the construct is not single-valued
on the physical states. -/
theorem not_single_valued_of_aggregator_choice (symA : Setoid R)
    (build : Agg → S → R) (F : Set Agg)
    (h : RequiresAggregatorChoice symA build F) :
    ∃ a ∈ F, ∃ b ∈ F, ∃ s : S, ind symA (build a) s ≠ ind symA (build b) s := by
  obtain ⟨a, ha, b, hb, hab⟩ := h
  refine ⟨a, ha, b, hb, ?_⟩
  by_contra hall
  push Not at hall
  apply hab
  unfold AggEquiv equivMap
  funext s
  exact hall s

/-- The construct published under one name: every pair (physical state,
value) produced by any of the procedures in `M`. -/
def graphOf (M : Set (S → R)) : Set (S × R) :=
  {p | ∃ φ ∈ M, p.2 = φ p.1}

/-- Single-valuedness (classical realism, PTT Remark 4): one value for one
physical state. Any two values the construct gives at the same physical
state are equal, up to empirical-content equivalence. -/
def SingleValued (symA : Setoid R) (G : Set (S × R)) : Prop :=
  ∀ (s : S) (v w : R), (s, v) ∈ G → (s, w) ∈ G → symA.r v w

/-- Bridgman's criterion is single-valuedness of the construct. -/
theorem bridgman_iff_singleValued (symA : Setoid R) (M : Set (S → R)) :
    BridgmanCriterion symA M ↔ M.Nonempty ∧ SingleValued symA (graphOf M) := by
  constructor
  · rintro ⟨hne, hagree⟩
    refine ⟨hne, ?_⟩
    rintro s v w ⟨φ, hφ, hv⟩ ⟨ψ, hψ, hw⟩
    dsimp only at hv hw
    subst hv
    subst hw
    exact hagree hφ hψ s
  · rintro ⟨hne, hsv⟩
    refine ⟨hne, ?_⟩
    intro φ ψ hφ hψ s
    exact hsv s (φ s) (ψ s) ⟨φ, hφ, rfl⟩ ⟨ψ, hψ, rfl⟩

/-- PTT Definition 8 (and so Definition 9) is single-valuedness: a construct
is a useful probe exactly when it has an admissible mapping and gives one
value for one physical state. -/
theorem useful_iff_singleValued (symA : Setoid R) (M : Set (S → R)) :
    Useful symA M ↔ M.Nonempty ∧ SingleValued symA (graphOf M) :=
  (useful_iff_bridgman symA M).trans (bridgman_iff_singleValued symA M)

/-- A construct computed by aggregators that are not equivalent is not
single-valued: some physical state receives two values. -/
theorem not_singleValued_of_aggregator_choice (symA : Setoid R)
    (build : Agg → S → R) (F : Set Agg)
    (h : RequiresAggregatorChoice symA build F) :
    ¬ SingleValued symA (graphOf (build '' F)) := by
  intro hsv
  obtain ⟨a, ha, b, hb, s, hs⟩ := not_single_valued_of_aggregator_choice symA build F h
  apply hs
  apply (ind_eq_iff symA (build a) (build b) s).mpr
  exact hsv s (build a s) (build b s) ⟨build a, ⟨a, ha, rfl⟩, rfl⟩
    ⟨build b, ⟨b, hb, rfl⟩, rfl⟩

/-- Classical realism applied to ONE quantity `q`: every permitted
aggregator is a description of `q`, so it returns `q`'s single value at
every state, up to empirical-content equivalence. -/
def DescribesQuantity (symA : Setoid R) (build : Agg → S → R) (P : Set Agg)
    (q : S → R) : Prop :=
  ∀ a ∈ P, ∀ s, symA.r (build a s) (q s)

/-- `IndependentOfChoice` says exactly that all permitted aggregators are
descriptions of one and the same quantity. Agreement between permitted
aggregators is not an extra demand: it is what "the same quantity,
independent of description" means. -/
theorem independentOfChoice_iff_one_quantity (symA : Setoid R)
    (build : Agg → S → R) (P : Set Agg) (hP : P.Nonempty) :
    IndependentOfChoice symA build P ↔
      ∃ q : S → R, DescribesQuantity symA build P q := by
  constructor
  · intro h
    obtain ⟨a₀, ha₀⟩ := hP
    refine ⟨build a₀, fun a ha s => ?_⟩
    have h' : ind symA (build a) = ind symA (build a₀) := h a ha a₀ ha₀
    exact (ind_eq_iff symA (build a) (build a₀) s).mp (congrFun h' s)
  · rintro ⟨q, hq⟩ a ha b hb
    change ind symA (build a) = ind symA (build b)
    funext s
    apply (ind_eq_iff symA (build a) (build b) s).mpr
    exact symA.iseqv.trans (hq a ha s) (symA.iseqv.symm (hq b hb s))

/-- Under aggregator choice the aggregators do not describe one quantity:
no `q` exists that every one of them returns. -/
theorem no_single_quantity_of_aggregator_choice (symA : Setoid R)
    (build : Agg → S → R) (F : Set Agg)
    (h : RequiresAggregatorChoice symA build F) :
    ¬ ∃ q : S → R, DescribesQuantity symA build F q := by
  rintro ⟨q, hq⟩
  obtain ⟨a, ha, b, hb, hab⟩ := h
  exact hab ((independentOfChoice_iff_one_quantity symA build F ⟨a, ha⟩).mpr
    ⟨q, hq⟩ a ha b hb)

end PttClassical
