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

/-- Entropy of the surface relative to a reference state: each parcel of
constant heat capacity `c z` at temperature `T z` contributes
`c z * log (T z)` (Clausius: `dS = c dT / T`). -/
noncomputable def entropy (c : Ω → ℝ) (T : PTT.Field Ω) : ℝ :=
  ∑ z, c z * Real.log (T z)

/-- Difference of two sums over fields that differ only at `x` and `y`. -/
lemma sum_two_point [DecidableEq Ω] (f : Ω → ℝ) {x y : Ω} (hx : x ≠ y)
    (p₁ p₂ r₁ r₂ d : ℝ) :
    (∑ z, f z * (if z = x then p₁ else if z = y then r₁ else d))
      - (∑ z, f z * (if z = x then p₂ else if z = y then r₂ else d))
      = f x * (p₁ - p₂) + f y * (r₁ - r₂) := by
  rw [← Finset.sum_sub_distrib]
  have hpt : ∀ z, f z * (if z = x then p₁ else if z = y then r₁ else d)
      - f z * (if z = x then p₂ else if z = y then r₂ else d)
      = (if z = x then f z * (p₁ - p₂) else 0)
        + (if z = y then f z * (r₁ - r₂) else 0) := by
    intro z
    by_cases hzx : z = x
    · subst hzx
      simp [hx, mul_sub]
    · by_cases hzy : z = y
      · subst hzy
        simp [hzx, mul_sub]
      · simp [hzx, hzy]
  rw [Finset.sum_congr rfl (fun z _ => hpt z), Finset.sum_add_distrib]
  simp

/-- Two states of the surface with the same internal energy and the same
entropy, and different area-weighted means. -/
theorem same_energy_entropy_different_mean (a c : Ω → ℝ) {x y : Ω}
    (hc : ∀ z, 0 < c z) (hxy : c x * a y ≠ c y * a x) (hA : ∑ z, a z ≠ 0) :
    ∃ T₁ T₂ : PTT.Field Ω, (∀ z, 0 < T₁ z) ∧ (∀ z, 0 < T₂ z) ∧
      additive c T₁ = additive c T₂ ∧ entropy c T₁ = entropy c T₂ ∧
      wmean a T₁ ≠ wmean a T₂ := by
  classical
  have hx : x ≠ y := by
    rintro rfl
    exact hxy rfl
  have hcx := hc x
  have hcy := hc y
  have hcy0 : c y ≠ 0 := hcy.ne'
  have hκ : 0 < c x / c y := div_pos hcx hcy
  obtain ⟨q, hq_def⟩ : ∃ q : ℝ, q = (2 : ℝ) ^ (c x / c y) := ⟨_, rfl⟩
  have hq1 : 1 < q := by
    rw [hq_def]
    exact Real.one_lt_rpow (by norm_num) hκ
  have hq0 : 0 < q := lt_trans zero_lt_one hq1
  have hqm1 : 0 < q - 1 := sub_pos.mpr hq1
  have hlogq : Real.log q = c x / c y * Real.log 2 := by
    rw [hq_def, Real.log_rpow (by norm_num : (0 : ℝ) < 2)]
  obtain ⟨u, hu_def⟩ : ∃ u : ℝ, u = c x / (c y * (q - 1)) := ⟨_, rfl⟩
  have hu : 0 < u := by
    rw [hu_def]
    exact div_pos hcx (mul_pos hcy hqm1)
  have hqu : 0 < q * u := mul_pos hq0 hu
  have hu' : u * (c y * (q - 1)) = c x := by
    rw [hu_def]
    exact div_mul_cancel₀ _ (mul_pos hcy hqm1).ne'
  have hkey : c y * (u - q * u) = - c x := by
    linear_combination -hu'
  have hcc : c y * (c x / c y) = c x := by
    field_simp
  have hS : c x * Real.log 2 + c y * (Real.log u - Real.log (q * u)) = 0 := by
    rw [Real.log_mul hq0.ne' hu.ne', hlogq]
    linear_combination (-Real.log 2) * hcc
  refine ⟨fun z => if z = x then 2 else if z = y then u else 1,
    fun z => if z = x then 1 else if z = y then q * u else 1, ?_, ?_, ?_, ?_, ?_⟩
  · intro z
    dsimp only
    split_ifs <;> first | exact hu | norm_num
  · intro z
    dsimp only
    split_ifs <;> first | exact hqu | norm_num
  · unfold additive
    beta_reduce
    have h := sum_two_point c hx 2 1 u (q * u) 1
    linear_combination h + hkey
  · unfold entropy
    beta_reduce
    have hl₁ : ∀ z, Real.log (if z = x then (2 : ℝ) else if z = y then u else 1)
        = if z = x then Real.log 2 else if z = y then Real.log u else 0 := by
      intro z
      split_ifs <;> simp
    have hl₂ : ∀ z, Real.log (if z = x then (1 : ℝ) else if z = y then q * u else 1)
        = if z = x then 0 else if z = y then Real.log (q * u) else 0 := by
      intro z
      split_ifs <;> simp
    simp only [hl₁, hl₂]
    have h := sum_two_point c hx (Real.log 2) 0 (Real.log u) (Real.log (q * u)) 0
    linear_combination h + hS
  · unfold wmean
    beta_reduce
    intro h
    apply hxy
    have h3 := (div_left_inj' hA).mp h
    have h2 := sum_two_point a hx 2 1 u (q * u) 1
    have hd : a x * (2 - 1) + a y * (u - q * u) = 0 := by
      linear_combination -h2 + h3
    linear_combination (-c y) * hd + a y * hkey

/-- GMST is not a function of the surface's internal energy and entropy
together. The surface's volume and amount of matter are the same in every
state, so GMST is not a function of any of its thermodynamic extensive
variables. -/
theorem mean_not_function_of_energy_entropy (a c : Ω → ℝ) {x y : Ω}
    (hc : ∀ z, 0 < c z) (hxy : c x * a y ≠ c y * a x) (hA : ∑ z, a z ≠ 0) :
    ¬ ∃ g : ℝ → ℝ → ℝ, ∀ T : PTT.Field Ω, (∀ z, 0 < T z) →
      wmean a T = g (additive c T) (entropy c T) := by
  rintro ⟨g, hg⟩
  obtain ⟨T₁, T₂, h1, h2, hU, hS, hne⟩ := same_energy_entropy_different_mean a c hc hxy hA
  apply hne
  rw [hg T₁ h1, hg T₂ h2, hU, hS]

end PttClassical

#print axioms PttClassical.mean_does_not_determine_additive
#print axioms PttClassical.additive_does_not_determine_mean
#print axioms PttClassical.additive_not_function_of_mean
#print axioms PttClassical.mean_not_function_of_additive
#print axioms PttClassical.mean_not_local_value
#print axioms PttClassical.same_energy_entropy_different_mean
#print axioms PttClassical.mean_not_function_of_energy_entropy
