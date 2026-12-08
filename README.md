# ptt-classical

[![Lean build and axiom audit](https://github.com/cohler/ptt-classical/actions/workflows/lean-build.yml/badge.svg)](https://github.com/cohler/ptt-classical/actions/workflows/lean-build.yml)

Lean 4 proofs that the definitions of the Physical Tether Theorem (PTT)
are the classical principles of measurement and thermodynamics, and that
the thermodynamic hypothesis of the PTT formalization follows from the
Zeroth Law and the Clausius form of the Second Law.

Companion to the Physical Tether Theorem paper
([papers.jcohler.com/ptt](https://papers.jcohler.com/ptt)) and its
formalization [`ptt-lean`](https://github.com/cohler/ptt-lean), pinned here
at commit `235cd2e` (paper version v1.1). Neither the paper nor `ptt-lean`
is modified. This library imports `ptt-lean` and proves theorems about its
definitions.

## Objections and the theorems that answer them

| Objection | Theorem | File |
|---|---|---|
| "Definition 8 (Useful probe) is not based on standard principles." | `useful_iff_bridgman`, `useful_iff_all_meaningful` | `Bridgman.lean`, `Meaningfulness.lean` |
| "Definition 9 (valid iff useful) is a stipulation." | `valid_iff_bridgman`, `valid_iff_all_meaningful` | `Bridgman.lean`, `Meaningfulness.lean` |
| "'Physically meaningless' is rhetoric." | `PhysicallyMeaningless` is the Suppes-Zinnes-Roberts definition; `not_useful_iff`, `not_valid_iff` | `Meaningfulness.lean` |
| "Bridgman and measurement theory say different things." | `bridgman_iff_all_meaningful` | `Meaningfulness.lean` |
| "`NonEquilibrium` is a non-standard definition." | `nonEquilibrium_iff_no_temperature`, `nonEquilibrium_iff_heat_flows` | `Thermo.lean` |
| "`RequiresGlobalScalar` is assumed, not proved." | `requiresGlobalScalar_iff_reports_temperature` | `Thermo.lean` |
| "The chain to 'not valid' has a gap." | `not_valid_of_classical`, `not_tethered_of_classical`, `not_valid_of_heat_flow` | `Thermo.lean` |

All names are in the namespace `PttClassical`.

## What each file proves, in plain words

**`PttClassical/Bridgman.lean`** (Bridgman 1927). A construct is one
concept, in Bridgman's operational sense, when at least one admissible
operation exists and any two admissible operations report, for the same
physical state, readings that differ at most by a convention with no
empirical content (such as a choice of units). PTT Definition 8 holds
exactly when this criterion holds.

**`PttClassical/Meaningfulness.lean`** (Suppes 1959; Suppes & Zinnes 1963;
Roberts 1979; Krantz, Luce, Suppes & Tversky 1971). In measurement theory a
statement is meaningful when its truth value stays the same under every
admissible change of scale, and meaningless otherwise. PTT Definition 8
holds exactly when every statement about empirical content is meaningful.
It fails exactly when no admissible scale exists or some statement about
empirical content is physically meaningless.

**`PttClassical/Thermo.lean`** (Maxwell 1871; Planck 1897; Clausius 1854).
Premises: thermal equilibrium at a contact means no heat passes either way
(Maxwell); thermal equilibrium holds exactly when temperatures are equal
(Zeroth Law); heat never passes spontaneously from colder to warmer
(Clausius); a value is the temperature of a system when a reference body at
that value is in thermal equilibrium with the system wherever it touches
it (PTT paper, Section 5). From these: unequal temperatures force heat to
pass from warmer to colder; PTT's `NonEquilibrium` holds exactly when no
value is the temperature of the system; `RequiresGlobalScalar` holds
exactly when every admissible mapping reports the temperature of the
system; and a construct built on a non-equilibrium system is neither
tethered nor a scientifically valid probe.

## Axioms

Every theorem uses only Lean's three standard axioms, the same ones all of
Mathlib uses: `propext`, `Classical.choice`, `Quot.sound`. There is no
`sorry`. `useful_iff_all_meaningful` uses only `Quot.sound`, so it holds
without classical logic. The build prints these lists through
`#print axioms`; `PttClassical/Audit.lean` collects them for every main
theorem of both `ptt-lean` and this library. On every push, GitHub Actions
builds both from source and fails if any proof uses `sorry` or any axiom
beyond the three standard ones. The badge above shows the latest result, and
[`AUDIT.md`](https://github.com/cohler/ptt-classical/blob/audit/AUDIT.md),
published by `github-actions[bot]` to the `audit` branch after each passing
run, lists every main theorem with its axioms and the exact commits audited.

## Verify it yourself

Requires [elan](https://github.com/leanprover/elan).

```bash
git clone https://github.com/cohler/ptt-classical.git
cd ptt-classical
lake exe cache get
lake build
```

Toolchain `leanprover/lean4:v4.35.0`, Mathlib `v4.35.0`.

## Sources

* P. W. Bridgman, *The Logic of Modern Physics*, Macmillan, 1927.
* P. Suppes, "Measurement, empirical meaningfulness, and three-valued
  logic," in C. W. Churchman and P. Ratoosh (eds.), *Measurement:
  Definitions and Theories*, Wiley, 1959.
* P. Suppes and J. L. Zinnes, "Basic measurement theory," in R. D. Luce,
  R. R. Bush and E. Galanter (eds.), *Handbook of Mathematical Psychology*,
  Vol. 1, Wiley, 1963.
* D. H. Krantz, R. D. Luce, P. Suppes and A. Tversky, *Foundations of
  Measurement*, Vol. 1, Academic Press, 1971.
* F. S. Roberts, *Measurement Theory*, Addison-Wesley, 1979.
* J. C. Maxwell, *Theory of Heat*, Longmans, Green, 1871.
* M. Planck, *Treatise on Thermodynamics*, 1897 (English translation 1903).
* R. Clausius, *Annalen der Physik* 93, 1854; English translation,
  *Philosophical Magazine*, 1856.

## License

MIT. See `LICENSE`.
