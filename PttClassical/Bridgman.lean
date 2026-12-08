import Ptt

set_option linter.style.header false

/-!
# Bridgman (1927): the operational criterion

Source: P. W. Bridgman, *The Logic of Modern Physics*, Macmillan, New York,
1927, p. 5:

> "In general, we mean by any concept nothing more than a set of operations;
> the concept is synonymous with the corresponding set of operations."

Bridgman draws the consequence in the same chapter: more than one set of
operations means more than one concept. Operations that report different
empirical content for the same physical state do not define one concept.

## Vocabulary (Bridgman's, not PTT's)

* `S` : the physical states the concept is applied to.
* `R` : the readings an operation reports.
* `M : Set (S → R)` : the admissible operations. Each one takes a state and
  returns the reading the operation reports for it.
* `symA : Setoid R` : two readings are related when they differ only by a
  convention that carries no empirical content (for example, one length
  reported in centimetres and the same length reported in inches).

## The criterion

`BridgmanCriterion symA M` holds exactly when
* (B1) at least one admissible operation exists, and
* (B2) any two admissible operations, applied to the same state, report
  readings that differ at most by such a convention.

That is Bridgman's requirement that the admissible operations define ONE
concept and not several.

## Result

`useful_iff_bridgman` : PTT Definition 8 holds if and only if the Bridgman
criterion holds. `valid_iff_bridgman` : the same for PTT Definition 9.
-/

namespace PttClassical

open PTT

/-- Bridgman (1927) operational criterion. (B1) some admissible operation
exists; (B2) any two admissible operations agree on every state up to a
convention with no empirical content. -/
def BridgmanCriterion {S R : Type*} (symA : Setoid R) (M : Set (S → R)) :
    Prop :=
  M.Nonempty ∧
    ∀ ⦃φ ψ : S → R⦄, φ ∈ M → ψ ∈ M → ∀ s : S, symA.r (φ s) (ψ s)

/-- Two readings have the same image in PTT's quotient space exactly when
they differ only by a convention with no empirical content. -/
theorem ind_eq_iff {S R : Type*} (symA : Setoid R) (φ ψ : S → R) (s : S) :
    ind symA φ s = ind symA ψ s ↔ symA.r (φ s) (ψ s) := by
  constructor
  · intro h
    have h' : Quotient.mk symA (φ s) = Quotient.mk symA (ψ s) := h
    exact Quotient.exact h'
  · intro h
    change Quotient.mk symA (φ s) = Quotient.mk symA (ψ s)
    exact Quotient.sound h

/-- PTT Definition 8 (Useful probe) is equivalent to the Bridgman (1927)
operational criterion. -/
theorem useful_iff_bridgman {S R : Type*} (symA : Setoid R)
    (M : Set (S → R)) :
    Useful symA M ↔ BridgmanCriterion symA M := by
  constructor
  · rintro ⟨hne, hinv⟩
    refine ⟨hne, ?_⟩
    intro φ ψ hφ hψ s
    apply (ind_eq_iff symA φ ψ s).mp
    by_contra hne'
    obtain ⟨P, hP⟩ := separation symA _ _ hne'
    exact hP (hinv s P hφ hψ)
  · rintro ⟨hne, hagree⟩
    refine ⟨hne, ?_⟩
    intro s P φ ψ hφ hψ
    exact congrArg P ((ind_eq_iff symA φ ψ s).mpr (hagree hφ hψ s))

/-- PTT Definition 9 (Scientifically valid probe) is equivalent to the
Bridgman (1927) operational criterion. -/
theorem valid_iff_bridgman {S R : Type*} (symA : Setoid R)
    (M : Set (S → R)) :
    Valid symA M ↔ BridgmanCriterion symA M :=
  useful_iff_bridgman symA M

end PttClassical

#print axioms PttClassical.useful_iff_bridgman
#print axioms PttClassical.valid_iff_bridgman
