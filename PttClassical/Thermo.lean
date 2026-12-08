import Ptt

set_option linter.style.header false

/-!
# Zeroth Law and Clausius Second Law: deriving `RequiresGlobalScalar`

The PTT paper's Lean formalization (Appendix A.2) does not derive the
thermodynamics. It takes the physics as the hypothesis
`PTT.RequiresGlobalScalar`. This file derives that hypothesis from the
classical laws and chains it into `PTT.corollary_one`.

## Classical sources

* J. C. Maxwell, *Theory of Heat*, Longmans, Green, London, 1871:

  > "If when two bodies are placed in thermal communication, one of the two
  > bodies loses heat, and the other gains heat, that body which gives out
  > heat is said to have a higher temperature than that which receives heat
  > from it."

  > "If when two bodies are placed in thermal communication neither of them
  > loses or gains heat, the two bodies are said to have equal temperature or
  > the same temperature. The two bodies are then said to be in thermal
  > equilibrium."

  > "Bodies whose temperatures are equal to that of the same body have
  > themselves equal temperatures."

* M. Planck, *Treatise on Thermodynamics*, 1897 (English translation 1903):

  > "If a body, A, be in thermal equilibrium with two other bodies, B and C,
  > then B and C are in thermal equilibrium with one another."

* R. Clausius, *Annalen der Physik* 93 (1854); English translation,
  *Philosophical Magazine* (1856):

  > "Heat can never pass from a colder to a warmer body without some other
  > change, connected therewith, occurring at the same time."

## Premises, each in its classical form

A reference body at temperature `θ` is placed in thermal contact with the
system S at point `x`, where the local temperature is `T x`.

* `heatOut x θ` : heat passes spontaneously from S at `x` into the
  reference body.
* `heatIn x θ` : heat passes spontaneously from the reference body into S
  at `x`.

1. Thermal equilibrium (Maxwell's definition): S at `x` and the reference
   body are in thermal equilibrium when neither loses or gains heat,
   that is, `¬ heatOut x θ ∧ ¬ heatIn x θ`.
2. Zeroth Law (Maxwell, Planck): at equal temperatures, `T x = θ`, they
   are in thermal equilibrium.
3. Clausius (as in the PTT paper's proof of Theorem 2(a)): the absence of
   spontaneous transfer of energy as heat across a point of contact
   requires equal temperatures; and energy never passes spontaneously as
   heat from the colder side to the warmer side.
4. Operational meaning of "θ is the temperature of S" (PTT paper, Section 5):
   a reference body at `θ` is in thermal equilibrium with S wherever it
   touches S.

## Results

* `heat_flows_hot_to_cold` : unequal temperatures at a contact force heat
  to pass, from the warmer side to the colder side.
* `nonEquilibrium_iff_no_temperature` : PTT's `NonEquilibrium` holds exactly
  when no value `θ` is the temperature of S.
* `nonEquilibrium_iff_heat_flows` : equivalently, for every `θ`, a reference
  body at `θ` exchanges heat with S at some point.
* `requiresGlobalScalar_iff_reports_temperature` : `PTT.RequiresGlobalScalar`
  holds exactly when every admissible mapping reports, in every state, the
  temperature of S in the sense of premise 4. DERIVED, not assumed.
* `not_valid_of_classical`, `not_tethered_of_classical` : the full chain
  from the classical laws to PTT's conclusion.
-/

namespace PttClassical

open PTT

/-- Maxwell (1871): S at point `x` and a reference body at `θ` are in
thermal equilibrium when neither loses or gains heat. -/
abbrev ThermalEquilibriumAt {Ω : Type*} (heatOut heatIn : Ω → ℝ → Prop)
    (x : Ω) (θ : ℝ) : Prop :=
  ¬ heatOut x θ ∧ ¬ heatIn x θ

/-- Thermal contact between a system with local temperature field `T` on
points `Ω` and a reference body at any temperature `θ`, obeying the Zeroth
Law and the Clausius form of the Second Law. -/
structure ThermalContact (Ω : Type*) (T : PTT.Field Ω) where
  /-- Heat passes spontaneously from S at `x` into the reference body at `θ`. -/
  heatOut : Ω → ℝ → Prop
  /-- Heat passes spontaneously from the reference body at `θ` into S at `x`. -/
  heatIn : Ω → ℝ → Prop
  /-- Zeroth Law (Maxwell 1871, Planck 1897): bodies at equal temperature in
  thermal contact are in thermal equilibrium. -/
  zeroth : ∀ (x : Ω) (θ : ℝ), T x = θ → ThermalEquilibriumAt heatOut heatIn x θ
  /-- Clausius form of the Second Law, as used in the PTT paper's proof of
  Theorem 2(a): the absence of spontaneous transfer of energy as heat across
  a point of thermal contact requires equal temperatures on the two sides. -/
  clausius_equal : ∀ (x : Ω) (θ : ℝ),
    ThermalEquilibriumAt heatOut heatIn x θ → T x = θ
  /-- Clausius (1854): heat never passes spontaneously from S at `x` into a
  warmer reference body. -/
  clausius_out : ∀ (x : Ω) (θ : ℝ), heatOut x θ → ¬ T x < θ
  /-- Clausius (1854): heat never passes spontaneously from the reference
  body into a warmer point of S. -/
  clausius_in : ∀ (x : Ω) (θ : ℝ), heatIn x θ → ¬ θ < T x

variable {Ω : Type*} {T : PTT.Field Ω}

/-- Zeroth Law and Clausius together: thermal equilibrium at a contact holds
exactly when the temperatures are equal. -/
theorem ThermalContact.equilibrium_iff (C : ThermalContact Ω T) (x : Ω) (θ : ℝ) :
    ThermalEquilibriumAt C.heatOut C.heatIn x θ ↔ T x = θ :=
  ⟨C.clausius_equal x θ, C.zeroth x θ⟩

/-- Unequal temperatures at a contact: heat passes one way or the other. -/
theorem heat_flows_of_ne (C : ThermalContact Ω T) {x : Ω} {θ : ℝ}
    (h : T x ≠ θ) : C.heatOut x θ ∨ C.heatIn x θ := by
  by_contra hno
  apply h
  apply (C.equilibrium_iff x θ).mp
  exact And.intro (fun ho => hno (Or.inl ho)) (fun hi => hno (Or.inr hi))

/-- Unequal temperatures at a contact force heat to pass, and it passes
from the warmer side to the colder side, never the reverse. -/
theorem heat_flows_hot_to_cold (C : ThermalContact Ω T) {x : Ω} {θ : ℝ}
    (h : T x ≠ θ) :
    (θ < T x ∧ C.heatOut x θ ∧ ¬ C.heatIn x θ) ∨
      (T x < θ ∧ C.heatIn x θ ∧ ¬ C.heatOut x θ) := by
  have hflow := heat_flows_of_ne C h
  rcases lt_or_gt_of_ne h with hlt | hgt
  · right
    have hno : ¬ C.heatOut x θ := fun ho => C.clausius_out x θ ho hlt
    refine ⟨hlt, ?_, hno⟩
    rcases hflow with ho | hi
    · exact absurd ho hno
    · exact hi
  · left
    have hni : ¬ C.heatIn x θ := fun hi => C.clausius_in x θ hi hgt
    refine ⟨hgt, ?_, hni⟩
    rcases hflow with ho | hi
    · exact ho
    · exact absurd hi hni

/-- Premise 4 (PTT paper, Section 5): `θ` is the temperature of S when a
reference body at `θ` is in thermal equilibrium with S wherever it touches
S. -/
def IsTemperatureOf (C : ThermalContact Ω T) (θ : ℝ) : Prop :=
  ∀ x : Ω, ThermalEquilibriumAt C.heatOut C.heatIn x θ

/-- By the Zeroth Law, `θ` is the temperature of S exactly when the local
temperature equals `θ` at every point. -/
theorem isTemperatureOf_iff (C : ThermalContact Ω T) (θ : ℝ) :
    IsTemperatureOf C θ ↔ ∀ x : Ω, T x = θ := by
  constructor
  · intro h x
    exact (C.equilibrium_iff x θ).mp (h x)
  · intro h x
    exact (C.equilibrium_iff x θ).mpr (h x)

/-- PTT's `NonEquilibrium` (the field takes different values at two points)
holds exactly when no value is the temperature of S. -/
theorem nonEquilibrium_iff_no_temperature (C : ThermalContact Ω T) :
    NonEquilibrium T ↔ ∀ θ : ℝ, ¬ IsTemperatureOf C θ := by
  constructor
  · rintro ⟨x, y, hxy⟩ θ hθ
    have hall := (isTemperatureOf_iff C θ).mp hθ
    exact hxy ((hall x).trans (hall y).symm)
  · intro h
    by_contra hcon
    unfold NonEquilibrium at hcon
    push Not at hcon
    rcases isEmpty_or_nonempty Ω with hΩ | hΩ'
    · apply h 0
      rw [isTemperatureOf_iff]
      intro x
      exact (@IsEmpty.false Ω hΩ x).elim
    · have x₀ : Ω := Classical.choice hΩ'
      apply h (T x₀)
      rw [isTemperatureOf_iff]
      intro x
      exact hcon x x₀

/-- PTT's `NonEquilibrium` holds exactly when, for every value `θ`, a
reference body at `θ` exchanges heat with S at some point. -/
theorem nonEquilibrium_iff_heat_flows (C : ThermalContact Ω T) :
    NonEquilibrium T ↔ ∀ θ : ℝ, ∃ x : Ω, C.heatOut x θ ∨ C.heatIn x θ := by
  rw [nonEquilibrium_iff_no_temperature C]
  refine forall_congr' fun θ => ?_
  constructor
  · intro h
    by_contra hcon
    push Not at hcon
    exact h hcon
  · rintro ⟨x, hx⟩ hT
    obtain ⟨ho, hi⟩ := hT x
    rcases hx with h1 | h1
    · exact ho h1
    · exact hi h1

/-- `PTT.RequiresGlobalScalar` holds exactly when every admissible mapping
reports, in every state, the temperature of S in the operational sense of
premise 4. The hypothesis of PTT Appendix A.2 is DERIVED here. -/
theorem requiresGlobalScalar_iff_reports_temperature {S : Type*}
    (fieldOf : S → PTT.Field Ω) (contact : ∀ s : S, ThermalContact Ω (fieldOf s))
    (M : Set (S → ℝ)) :
    RequiresGlobalScalar fieldOf M ↔
      ∀ φ ∈ M, ∀ s : S, IsTemperatureOf (contact s) (φ s) := by
  constructor
  · intro hreq φ hφ s
    obtain ⟨T_star, heq, hall⟩ := hreq φ hφ s
    rw [isTemperatureOf_iff, heq]
    exact hall
  · intro hrep φ hφ s
    exact ⟨φ s, rfl, (isTemperatureOf_iff (contact s) (φ s)).mp (hrep φ hφ s)⟩

/-- Full chain. Zeroth Law and Clausius Second Law, a non-equilibrium state,
and admissible mappings that report the temperature of S: the construct is
not a scientifically valid probe (PTT Definition 9). -/
theorem not_valid_of_classical {S : Type*}
    (fieldOf : S → PTT.Field Ω) (contact : ∀ s : S, ThermalContact Ω (fieldOf s))
    (s₀ : S) (hne : NonEquilibrium (fieldOf s₀)) (M : Set (S → ℝ))
    (hrep : ∀ φ ∈ M, ∀ s : S, IsTemperatureOf (contact s) (φ s)) :
    ¬ Valid (eqSetoid ℝ) M :=
  corollary_one fieldOf s₀ hne M
    ((requiresGlobalScalar_iff_reports_temperature fieldOf contact M).mpr hrep)

/-- Full chain, tether form: the construct is not tethered (PTT
Definition 10). -/
theorem not_tethered_of_classical {S : Type*}
    (fieldOf : S → PTT.Field Ω) (contact : ∀ s : S, ThermalContact Ω (fieldOf s))
    (s₀ : S) (hne : NonEquilibrium (fieldOf s₀)) (M : Set (S → ℝ))
    (hrep : ∀ φ ∈ M, ∀ s : S, IsTemperatureOf (contact s) (φ s)) :
    ¬ Tethered (eqSetoid ℝ) M :=
  (thermodynamic_application fieldOf s₀ hne M
    ((requiresGlobalScalar_iff_reports_temperature fieldOf contact M).mpr hrep)).1

/-- Full chain stated with heat flow instead of `NonEquilibrium`: if in some
state every candidate reference temperature exchanges heat with S
somewhere, the construct is not a scientifically valid probe. -/
theorem not_valid_of_heat_flow {S : Type*}
    (fieldOf : S → PTT.Field Ω) (contact : ∀ s : S, ThermalContact Ω (fieldOf s))
    (s₀ : S)
    (hflow : ∀ θ : ℝ, ∃ x : Ω, (contact s₀).heatOut x θ ∨ (contact s₀).heatIn x θ)
    (M : Set (S → ℝ))
    (hrep : ∀ φ ∈ M, ∀ s : S, IsTemperatureOf (contact s) (φ s)) :
    ¬ Valid (eqSetoid ℝ) M :=
  not_valid_of_classical fieldOf contact s₀
    ((nonEquilibrium_iff_heat_flows (contact s₀)).mpr hflow) M hrep

end PttClassical

#print axioms PttClassical.heat_flows_hot_to_cold
#print axioms PttClassical.nonEquilibrium_iff_heat_flows
#print axioms PttClassical.requiresGlobalScalar_iff_reports_temperature
#print axioms PttClassical.not_valid_of_classical
#print axioms PttClassical.not_valid_of_heat_flow
