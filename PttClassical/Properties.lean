import Mathlib
import PttClassical.Thermo

set_option linter.style.header false

/-!
# GMST is none of the kinds of property a thermodynamic system has

In classical thermodynamics a physical property of a system that is not in
equilibrium is one of three kinds:

1. a local value of a field (the temperature at a point);
2. an extensive quantity, additive over the parts of the system (internal
   energy, mass): its total is the sum over parts weighted by physical
   amounts such as mass times specific heat;
3. an intensive parameter of the whole system, defined only at equilibrium
   (temperature in Maxwell's sense).

Sources: H. B. Callen, *Thermodynamics and an Introduction to
Thermostatistics*, 2nd ed., Wiley, 1985, Chapters 1-2 (extensive parameters
additive over subsystems; intensive parameters defined at equilibrium);
S. R. de Groot and P. Mazur, *Non-Equilibrium Thermodynamics*,
North-Holland, 1962 (a system out of equilibrium is described by local
fields).

Every published GMST is an area-weighted mean of a surface temperature
field over a finite grid (anomalies differ from this by a fixed baseline,
which changes none of the results below). This file proves:

* `mean_not_local_value` : the area-weighted mean is not the value of the
  field at any fixed point (kind 1).
* `mean_does_not_determine_additive`, `additive_not_function_of_mean` : two
  states with the same area-weighted mean can have different internal
  energy, so internal energy is not a function of GMST (kind 2).
* `additive_does_not_determine_mean`, `mean_not_function_of_additive` : two
  states with the same internal energy can have different area-weighted
  means, so GMST is not a function of internal energy (kind 2).
* Kind 3 is `nonEquilibrium_iff_no_temperature` in `Thermo.lean`: a surface
  with a non-constant temperature field has no temperature at all.

The kind-2 results need only that area and heat capacity are not
proportional across the surface: at some two locations `x`, `y`, the heat
capacity per unit area differs, `w x * a y ≠ w y * a x` (for example, an
ocean grid box and a dry-land grid box).
-/

namespace PttClassical

open PTT

variable {Ω : Type*} [Fintype Ω]

/-- Area-weighted mean of a field over a finite grid with areas `a`. -/
noncomputable def wmean (a : Ω → ℝ) (T : PTT.Field Ω) : ℝ :=
  (∑ z, a z * T z) / (∑ z, a z)

/-- An extensive quantity, additive over parts with physical weights `w`.
With `w z` the heat capacity of parcel `z`, this is internal energy
relative to a reference state. -/
noncomputable def additive (w : Ω → ℝ) (T : PTT.Field Ω) : ℝ :=
  ∑ z, w z * T z

/-- The field equal to `a y` at `x`, to `-a x` at `y`, and to zero
elsewhere. -/
noncomputable def dipole [DecidableEq Ω] (a : Ω → ℝ) (x y : Ω) : PTT.Field Ω :=
  fun z => (if z = x then a y else 0) - (if z = y then a x else 0)

lemma sum_mul_dipole [DecidableEq Ω] (w a : Ω → ℝ) (x y : Ω) :
    ∑ z, w z * dipole a x y z = w x * a y - w y * a x := by
  simp [dipole, mul_sub, mul_ite, Finset.sum_sub_distrib]

/-- Two states with the same area-weighted mean and different values of an
extensive quantity. -/
theorem mean_does_not_determine_additive (a w : Ω → ℝ)
    {x y : Ω} (hxy : w x * a y ≠ w y * a x) :
    ∃ T₁ T₂ : PTT.Field Ω, wmean a T₁ = wmean a T₂ ∧ additive w T₁ ≠ additive w T₂ := by
  classical
  refine ⟨fun _ => 0, dipole a x y, ?_, ?_⟩
  · unfold wmean
    rw [sum_mul_dipole a a x y, mul_comm (a x) (a y), sub_self]
    simp
  · unfold additive
    rw [sum_mul_dipole w a x y]
    intro h
    apply hxy
    have h2 : w x * a y - w y * a x = 0 := by
      rw [← h]
      simp
    linear_combination h2

/-- Two states with the same value of an extensive quantity and different
area-weighted means. -/
theorem additive_does_not_determine_mean (a w : Ω → ℝ)
    {x y : Ω} (hxy : w x * a y ≠ w y * a x) (hA : ∑ z, a z ≠ 0) :
    ∃ T₁ T₂ : PTT.Field Ω, additive w T₁ = additive w T₂ ∧ wmean a T₁ ≠ wmean a T₂ := by
  classical
  refine ⟨fun _ => 0, dipole w x y, ?_, ?_⟩
  · unfold additive
    rw [sum_mul_dipole w w x y, mul_comm (w x) (w y), sub_self]
    simp
  · unfold wmean
    rw [sum_mul_dipole a w x y]
    intro h
    apply hxy
    have h2 : (a x * w y - a y * w x) / (∑ z, a z) = 0 := by
      rw [← h]
      simp
    have h3 := (div_eq_zero_iff.mp h2).resolve_right hA
    linear_combination -h3

/-- Internal energy (any extensive quantity with weights not proportional
to area) is not a function of GMST. -/
theorem additive_not_function_of_mean (a w : Ω → ℝ)
    {x y : Ω} (hxy : w x * a y ≠ w y * a x) :
    ¬ ∃ f : ℝ → ℝ, ∀ T : PTT.Field Ω, additive w T = f (wmean a T) := by
  classical
  rintro ⟨f, hf⟩
  obtain ⟨T₁, T₂, heq, hne⟩ := mean_does_not_determine_additive a w hxy
  exact hne ((hf T₁).trans ((congrArg f heq).trans (hf T₂).symm))

/-- GMST is not a function of internal energy (or of any extensive quantity
with weights not proportional to area). -/
theorem mean_not_function_of_additive (a w : Ω → ℝ)
    {x y : Ω} (hxy : w x * a y ≠ w y * a x) (hA : ∑ z, a z ≠ 0) :
    ¬ ∃ g : ℝ → ℝ, ∀ T : PTT.Field Ω, wmean a T = g (additive w T) := by
  classical
  rintro ⟨g, hg⟩
  obtain ⟨T₁, T₂, heq, hne⟩ := additive_does_not_determine_mean a w hxy hA
  exact hne ((hg T₁).trans ((congrArg g heq).trans (hg T₂).symm))

/-- GMST is not the value of the field at any fixed point. -/
theorem mean_not_local_value (a : Ω → ℝ) {x₀ x₁ : Ω}
    (hne : x₁ ≠ x₀) (h1 : a x₁ ≠ 0) (hA : ∑ z, a z ≠ 0) :
    ¬ ∀ T : PTT.Field Ω, wmean a T = T x₀ := by
  classical
  intro h
  have hs : ∑ z, a z * (if z = x₁ then (1 : ℝ) else 0) = a x₁ := by simp
  have h0 : (if x₀ = x₁ then (1 : ℝ) else 0) = 0 := by simp [hne.symm]
  have hT := h (fun z => if z = x₁ then 1 else 0)
  simp only [wmean] at hT
  rw [hs, h0] at hT
  exact h1 ((div_eq_zero_iff.mp hT).resolve_right hA)

end PttClassical

#print axioms PttClassical.mean_does_not_determine_additive
#print axioms PttClassical.additive_does_not_determine_mean
#print axioms PttClassical.additive_not_function_of_mean
#print axioms PttClassical.mean_not_function_of_additive
#print axioms PttClassical.mean_not_local_value
