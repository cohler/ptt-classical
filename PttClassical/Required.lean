import PttClassical.Aggregation
import PttClassical.Thermo

set_option linter.style.header false

/-!
# Definition 3(ii) for a construct proposed as the temperature of S

PTT Definition 3(ii): every aggregation operator required by the
construction of `A` is uniquely determined by the governing physical laws,
up to empirical-content equivalence. Choices of aggregator not dictated by
the governing physical laws are excluded.

Here `F` is a set of aggregators for one construct. `AdmissibleDef3` (in
`Aggregation.lean`) says a mapping is admissible exactly when it is built
with a member of `F` that is equivalent to every member of `F`. For a
construct proposed as the temperature of S, the aggregators permitted are
those whose output is a temperature of S (`hF`); at a non-equilibrium state
that set is empty.

## Results

* `admissibleMaps_eq_empty_of_none_required` : if the set `F` of
  aggregators is empty, no mapping is admissible.
* `not_valid_of_none_required`, `not_tethered_of_none_required` : the
  construct is then neither valid (Definition 9) nor tethered
  (Definition 10).
* `no_law_required_aggregator` : PTT Theorem 2(a). On a system with a
  non-constant temperature field, every aggregator in a set `F` whose members
  return the temperature of the system (Zeroth Law and Clausius form of the
  Second Law) would need a value that is the temperature of the system; no
  value is, so `F = ∅`.
* `gmst_not_valid_not_tethered` : PTT Theorem 3 for GMST. The construct is
  neither valid nor tethered.
-/

namespace PttClassical

open PTT

/-- If the set `F` of aggregators is empty, no mapping is admissible under
Definition 3(ii). -/
theorem admissibleMaps_eq_empty_of_none_required {S R Agg : Type*}
    (symA : Setoid R) (build : Agg → S → R) (F : Set Agg) (hF : F = ∅) :
    admissibleMaps symA build F = ∅ := by
  subst hF
  ext φ
  simp only [Set.mem_empty_iff_false, iff_false]
  rintro ⟨a, ha, -⟩
  exact (Set.mem_empty_iff_false a).mp ha

/-- If the set `F` of aggregators is empty, the construct is not a
scientifically valid probe (Definition 9). -/
theorem not_valid_of_none_required {S R Agg : Type*}
    (symA : Setoid R) (build : Agg → S → R) (F : Set Agg) (hF : F = ∅) :
    ¬ Valid symA (admissibleMaps symA build F) := by
  rw [admissibleMaps_eq_empty_of_none_required symA build F hF]
  rintro ⟨⟨φ, hφ⟩, -⟩
  exact (Set.mem_empty_iff_false φ).mp hφ

/-- If the set `F` of aggregators is empty, the construct is not tethered
(Definition 10). -/
theorem not_tethered_of_none_required {S R Agg : Type*}
    (symA : Setoid R) (build : Agg → S → R) (F : Set Agg) (hF : F = ∅) :
    ¬ Tethered symA (admissibleMaps symA build F) := fun hT =>
  not_valid_of_none_required symA build F hF ((valid_iff_tethered symA _).mpr hT)

/-- PTT Theorem 2(a): on a system with a non-constant temperature field,
no aggregator returns a temperature of the system. An aggregator for a
construct proposed as the temperature of S would have to return, at every
state, the temperature of the system (Zeroth Law and Clausius form of the Second Law,
`IsTemperatureOf`); at a non-equilibrium state no value is the temperature
of the system. The hypothesis `hF` says which aggregators are in `F`: those
that return a temperature of S. The paper's Theorem 2(a) sentence, "the
second law supplies no aggregation operator that maps the local temperature
field to a temperature of S", is the conclusion `F = ∅`. A law-supplied aggregator
for a temperature of S is one that returns a temperature of S; "temperature
of S" has exactly one classical meaning, Maxwell's (`IsTemperatureOf`). -/
theorem no_law_required_aggregator {S Ω Agg : Type*}
    (fieldOf : S → PTT.Field Ω) (contact : ∀ s : S, ThermalContact Ω (fieldOf s))
    (s₀ : S) (hne : NonEquilibrium (fieldOf s₀))
    (build : Agg → S → ℝ) (F : Set Agg)
    (hF : ∀ a ∈ F, ∀ s : S, IsTemperatureOf (contact s) (build a s)) :
    F = ∅ := by
  ext a
  simp only [Set.mem_empty_iff_false, iff_false]
  intro ha
  exact (nonEquilibrium_iff_no_temperature (contact s₀)).mp hne (build a s₀) (hF a ha s₀)

/-- PTT Theorem 2(a) with NO hypothesis on `F`: at a non-equilibrium
state, no aggregator, whether required by a law or chosen by a person,
returns the temperature of the system in the classical sense (Maxwell's
definition and the Zeroth Law, D4-D6; Clausius, D5). A number that is not
the temperature of the system in that sense is not the temperature of the
system in classical science. -/
theorem no_aggregator_returns_temperature {S Ω Agg : Type*}
    (fieldOf : S → PTT.Field Ω) (contact : ∀ s : S, ThermalContact Ω (fieldOf s))
    (s₀ : S) (hne : NonEquilibrium (fieldOf s₀))
    (build : Agg → S → ℝ) (a : Agg) :
    ¬ IsTemperatureOf (contact s₀) (build a s₀) :=
  (nonEquilibrium_iff_no_temperature (contact s₀)).mp hne (build a s₀)

/-- PTT Theorem 3 for GMST: a construct formed by aggregating a local
temperature field over a system with a non-constant temperature field is
neither a scientifically valid probe nor tethered. -/
theorem gmst_not_valid_not_tethered {S Ω Agg : Type*}
    (fieldOf : S → PTT.Field Ω) (contact : ∀ s : S, ThermalContact Ω (fieldOf s))
    (s₀ : S) (hne : NonEquilibrium (fieldOf s₀))
    (build : Agg → S → ℝ) (F : Set Agg)
    (hF : ∀ a ∈ F, ∀ s : S, IsTemperatureOf (contact s) (build a s)) :
    ¬ Valid (eqSetoid ℝ) (admissibleMaps (eqSetoid ℝ) build F) ∧
      ¬ Tethered (eqSetoid ℝ) (admissibleMaps (eqSetoid ℝ) build F) := by
  have hF0 := no_law_required_aggregator fieldOf contact s₀ hne build F hF
  exact ⟨not_valid_of_none_required _ build F hF0,
    not_tethered_of_none_required _ build F hF0⟩

end PttClassical

#print axioms PttClassical.admissibleMaps_eq_empty_of_none_required
#print axioms PttClassical.not_valid_of_none_required
#print axioms PttClassical.no_law_required_aggregator
#print axioms PttClassical.gmst_not_valid_not_tethered
