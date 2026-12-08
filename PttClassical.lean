import PttClassical.Bridgman
import PttClassical.Meaningfulness
import PttClassical.Thermo
import PttClassical.Aggregation
import PttClassical.Properties
import PttClassical.Required
import PttClassical.Audit

/-!
# PTT Classical Equivalences

Kernel-verified equivalences between PTT definitions and the
composition of classical foundations:

  * Bridgman (1927), operational criterion
  * Suppes (1959), Suppes & Zinnes (1963), Roberts (1979):
    meaningfulness of measurement statements; Krantz, Luce, Suppes &
    Tversky (1971), Foundations of Measurement
  * Zeroth Law of Thermodynamics
  * Clausius form of the Second Law of Thermodynamics

Companion to the Physical Tether Theorem paper
(papers.jcohler.com/ptt). The PTT paper and its `ptt-lean`
formalization are unchanged; this library imports `ptt-lean`
and proves equivalences against classical sources.
-/
