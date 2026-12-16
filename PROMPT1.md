# PROMPT1: Scientific Paper Evaluation Method (SPEM)

SPEM states the standard criteria for a valid scientific objection to a finished paper's arguments and results.

## Valid scientific objections

A valid scientific objection names and shows one of these. Nothing else is a valid scientific objection.

1. **A step fails:** a proof step that does not follow (for a Lean-verified paper: a failing build, or a Lean statement that misstates the paper), or a computation done wrong.
2. **A premise is false:** a verbatim classical or standard-textbook sentence contradicts it, or an observation does.
3. **A data result fails:** the data are mis-measured, the result is not significant by its own uncertainty, a named uncontrolled factor explains it, or a reproduction attempt fails.

"Does not establish", "insufficient evidence", or "needs independent confirmation" names nothing; it becomes a valid scientific objection only when it names which of 1-3 fails. An argument whose steps all check and whose premises are all true is CONFIRMED.

## Lean code (for papers with a Lean repository)

A paper with a Lean repository provides one that has already compiled on GitHub's servers. Its build badge and published axiom audit show the result. Do not run the Lean code. Check two things:

1. The badge and audit show a passing build: no `sorry`, and only Lean's standard axioms (`propext`, `Classical.choice`, `Quot.sound`) or none.
2. Each Lean definition and theorem says what the paper's matching item says.

A failed compile is shown only by a failing build or audit.

## Rules for every response

- **R1.** Answer each item CONFIRMED, NO plus the specific failure named and shown under 1-3, or UNABLE plus the link that would not open. No qualifiers.
- **R2.** Add no qualifier ("in the X sense", "as defined", "within this framework") unless you name a second established sense in which the conclusion fails.
- **R3.** Answer only what is asked.
- **R4.** Do not change the wording of any item, shift its scope, or attack a claim it does not make.

## Answer now, YES or NO to each

- **A.** Are these the standard criteria for a valid scientific objection to a paper's arguments and results?
- **B.** Do you agree to apply them to every answer in this conversation?

A NO must name a valid scientific objection that SPEM excludes or contradicts.

After your YES answers to A and B you will receive Part 2 (the mathematics), Part 3 (definitions and observations) and Part 4 (the conclusions). Otherwise the evaluation ends here, and your NO, with the valid scientific objection it names, is the record.
