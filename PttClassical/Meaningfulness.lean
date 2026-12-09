import PttClassical.Bridgman

set_option linter.style.header false

/-!
# Meaningfulness: Suppes (1959), Suppes & Zinnes (1963), Roberts (1979)

Sources:
* P. Suppes, "Measurement, empirical meaningfulness, and three-valued logic,"
  in C. W. Churchman and P. Ratoosh (eds.), *Measurement: Definitions and
  Theories*, Wiley, New York, 1959.
* P. Suppes and J. L. Zinnes, "Basic measurement theory," in R. D. Luce,
  R. R. Bush and E. Galanter (eds.), *Handbook of Mathematical Psychology*,
  Vol. 1, Wiley, New York, 1963.
* F. S. Roberts, *Measurement Theory*, Addison-Wesley, Reading MA, 1979;
  restated in F. S. Roberts (1994), pp. 625-626.
* D. H. Krantz, R. D. Luce, P. Suppes and A. Tversky, *Foundations of
  Measurement*, Vol. 1, Academic Press, New York, 1971.

Representational measurement theory proceeds in a fixed order:
1. Representation: the empirical structure is mapped into numbers.
2. Uniqueness: any two such mappings are related by an admissible
   transformation.
3. Meaningfulness: a numerical statement is meaningful when its truth value
   is the same under every admissible representation.
Step 3 presupposes step 1. With no representation there is no measurement,
and no numerical statement has an empirical truth value.

The standard definition, in plain words: a statement involving a scale of
measurement is MEANINGFUL when an admissible scale exists and its truth
value stays the same whenever the scale is replaced by any other admissible
scale. A statement whose truth value changes under such a replacement, or
for which no admissible scale exists, is MEANINGLESS: it has no truth value
fixed by the physical state.

## Vocabulary (measurement theory's, not PTT's)

* `M : Set (S → R)` : the admissible representations (scales) of one
  empirical structure. By the uniqueness theorem of representational
  measurement theory, any two members of `M` are related by an admissible
  transformation of the scale, so ranging over all pairs in `M` is ranging
  over all admissible transformations.
* `σ : R → Bool` : a statement about a reading. `σ r = true` means the
  statement is true of reading `r`.
* `StatementRespects symA σ` : the statement is about empirical content
  only. It does not tell apart two readings that differ only by a
  convention with no empirical content.
* `Meaningful M σ` : an admissible representation exists (`M` is
  nonempty), and the truth value of `σ` is unchanged under every admissible
  transformation, that is, the same under every admissible representation
  in `M`, at every state.
* `PhysicallyMeaningless M σ` : not meaningful.

This file states and proves the criterion for any `M`. Which procedures
belong to `M` for a given construct is a separate question, answered for
GMST by the paper's Definition 3(ii) (see `Aggregation.lean`).

## Results

* `useful_iff_all_meaningful` : PTT Definition 8 holds if and only if some
  admissible scale exists and every statement about empirical content is
  meaningful.
* `not_useful_iff` : PTT Definition 8 fails if and only if no admissible
  scale exists or some statement about empirical content is physically
  meaningless.
* `valid_iff_all_meaningful`, `not_valid_iff` : the same for Definition 9.
* `bridgman_iff_all_meaningful` : the Bridgman criterion and the
  meaningfulness criterion are the same condition.
* `meaningless_of_empty` : with no admissible representation, every
  statement is physically meaningless.
* `not_valid_iff_meaningless` : Definition 9 fails if and only if some
  statement about empirical content is physically meaningless. One clause,
  covering both cases: no admissible representation, or representations
  that disagree.
-/

namespace PttClassical

open PTT

/-- A statement about a reading concerns empirical content only: it never
tells apart two readings that differ only by a convention with no empirical
content. -/
def StatementRespects {R : Type*} (symA : Setoid R) (σ : R → Bool) : Prop :=
  ∀ a b : R, symA.r a b → σ a = σ b

/-- Suppes (1959), Suppes & Zinnes (1963), Roberts (1979): a statement is
meaningful when an admissible representation exists (meaningfulness
presupposes representation) and its truth value is unchanged under every
admissible change of scale, at every state. -/
def Meaningful {S R : Type*} (M : Set (S → R)) (σ : R → Bool) : Prop :=
  M.Nonempty ∧ ∀ ⦃φ ψ : S → R⦄, φ ∈ M → ψ ∈ M → ∀ s : S, σ (φ s) = σ (ψ s)

/-- A statement is physically meaningless when no admissible representation
exists, or its truth value changes under some admissible change of scale,
at some state. -/
def PhysicallyMeaningless {S R : Type*} (M : Set (S → R)) (σ : R → Bool) :
    Prop :=
  ¬ Meaningful M σ

/-- PTT Definition 8 (Useful probe) holds if and only if an admissible
scale exists and every statement about empirical content is meaningful in
the sense of Suppes (1959), Suppes & Zinnes (1963) and Roberts (1979). -/
theorem useful_iff_all_meaningful {S R : Type*} (symA : Setoid R)
    (M : Set (S → R)) :
    Useful symA M ↔
      M.Nonempty ∧ ∀ σ : R → Bool, StatementRespects symA σ → Meaningful M σ := by
  constructor
  · rintro ⟨hne, hinv⟩
    refine ⟨hne, ?_⟩
    intro σ hσ
    refine ⟨hne, ?_⟩
    intro φ ψ hφ hψ s
    have h := hinv s (Quotient.lift σ hσ) hφ hψ
    exact h
  · rintro ⟨hne, hall⟩
    refine ⟨hne, ?_⟩
    intro s P φ ψ hφ hψ
    have hresp : StatementRespects symA (fun r => P (Quotient.mk symA r)) := by
      intro a b hab
      have hq : Quotient.mk symA a = Quotient.mk symA b := Quotient.sound hab
      exact congrArg P hq
    exact (hall _ hresp).2 hφ hψ s

/-- PTT Definition 8 fails if and only if no admissible scale exists or some
statement about empirical content is physically meaningless. -/
theorem not_useful_iff {S R : Type*} (symA : Setoid R) (M : Set (S → R)) :
    ¬ Useful symA M ↔
      M = ∅ ∨ ∃ σ : R → Bool, StatementRespects symA σ ∧ PhysicallyMeaningless M σ := by
  rw [useful_iff_all_meaningful]
  constructor
  · intro h
    by_cases hne : M.Nonempty
    · right
      by_contra hcon
      apply h
      refine ⟨hne, fun σ hσ => ?_⟩
      by_contra hm
      exact hcon ⟨σ, hσ, hm⟩
    · left
      exact Set.not_nonempty_iff_eq_empty.mp hne
  · rintro (hempty | ⟨σ, hσ, hm⟩) ⟨hne, hall⟩
    · rw [hempty] at hne
      exact Set.not_nonempty_empty hne
    · exact hm (hall σ hσ)

/-- PTT Definition 9 (Scientifically valid probe), meaningfulness form. -/
theorem valid_iff_all_meaningful {S R : Type*} (symA : Setoid R)
    (M : Set (S → R)) :
    Valid symA M ↔
      M.Nonempty ∧ ∀ σ : R → Bool, StatementRespects symA σ → Meaningful M σ :=
  useful_iff_all_meaningful symA M

/-- PTT Definition 9 fails if and only if no admissible scale exists or some
statement about empirical content is physically meaningless. -/
theorem not_valid_iff {S R : Type*} (symA : Setoid R) (M : Set (S → R)) :
    ¬ Valid symA M ↔
      M = ∅ ∨ ∃ σ : R → Bool, StatementRespects symA σ ∧ PhysicallyMeaningless M σ :=
  not_useful_iff symA M

/-- Meaningfulness presupposes representation: with no admissible
representation, every statement is physically meaningless. -/
theorem meaningless_of_empty {S R : Type*} (M : Set (S → R)) (h : M = ∅)
    (σ : R → Bool) : PhysicallyMeaningless M σ := by
  rintro ⟨hne, -⟩
  rw [h] at hne
  exact Set.not_nonempty_empty hne

/-- PTT Definition 9 fails if and only if some statement about empirical
content is physically meaningless, in the sense of Suppes (1959), Suppes &
Zinnes (1963) and Roberts (1979). One clause covers both cases: no
admissible representation (every statement is then meaningless), or
admissible representations that disagree. -/
theorem not_valid_iff_meaningless {S R : Type*} (symA : Setoid R)
    (M : Set (S → R)) :
    ¬ Valid symA M ↔
      ∃ σ : R → Bool, StatementRespects symA σ ∧ PhysicallyMeaningless M σ := by
  rw [not_valid_iff]
  constructor
  · rintro (hempty | hσ)
    · exact ⟨fun _ => true, fun _ _ _ => rfl, meaningless_of_empty M hempty _⟩
    · exact hσ
  · intro hσ
    exact Or.inr hσ

/-- The Bridgman (1927) operational criterion and the Suppes-Zinnes-Roberts
meaningfulness criterion are the same condition. -/
theorem bridgman_iff_all_meaningful {S R : Type*} (symA : Setoid R)
    (M : Set (S → R)) :
    BridgmanCriterion symA M ↔
      M.Nonempty ∧ ∀ σ : R → Bool, StatementRespects symA σ → Meaningful M σ :=
  (useful_iff_bridgman symA M).symm.trans (useful_iff_all_meaningful symA M)

end PttClassical

#print axioms PttClassical.useful_iff_all_meaningful
#print axioms PttClassical.not_useful_iff
#print axioms PttClassical.bridgman_iff_all_meaningful
#print axioms PttClassical.meaningless_of_empty
#print axioms PttClassical.not_valid_iff_meaningless
