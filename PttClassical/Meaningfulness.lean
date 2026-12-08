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

The standard definition, in plain words: a statement involving a scale of
measurement is MEANINGFUL when its truth value stays the same whenever the
scale is replaced by any other admissible scale. A statement whose truth
value changes under such a replacement is MEANINGLESS: its truth depends on
an arbitrary choice of representation, not on the physical state.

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
* `Meaningful M σ` : the truth value of `σ` is unchanged under every
  admissible transformation, that is, the same under every admissible
  representation in `M`, at every state.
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
-/

namespace PttClassical

open PTT

/-- A statement about a reading concerns empirical content only: it never
tells apart two readings that differ only by a convention with no empirical
content. -/
def StatementRespects {R : Type*} (symA : Setoid R) (σ : R → Bool) : Prop :=
  ∀ a b : R, symA.r a b → σ a = σ b

/-- Suppes (1959), Suppes & Zinnes (1963), Roberts (1979): a statement is
meaningful when its truth value is unchanged under every admissible change
of scale, at every state. -/
def Meaningful {S R : Type*} (M : Set (S → R)) (σ : R → Bool) : Prop :=
  ∀ ⦃φ ψ : S → R⦄, φ ∈ M → ψ ∈ M → ∀ s : S, σ (φ s) = σ (ψ s)

/-- A statement is physically meaningless when its truth value changes
under some admissible change of scale, at some state. -/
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
    unfold Meaningful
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
    exact hall _ hresp hφ hψ s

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
