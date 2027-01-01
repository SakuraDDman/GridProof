# Five rows · the original problem

Run `node replay.js` in this folder and compare with [the historical output](replay-output.txt). The [original transfer calculation](replay.js) compares two representations, checks the shift in optimal costs and tests the fifth differences. At width 48 there are 154570 optimal boards, while extending the eventual expression backwards gives 153416.

## The exact result

For the minimum-weight count, the difference of positive step p and order d vanishes at all widths from N onwards exactly when 10 divides p, N ≥ 49 and d ≥ 5. See [Unconditional.lean](Unconditional.lean), especially `unconditional_count` and `exact_difference_criterion`. The [archived axiom reports](clean-v6-axioms.txt) come from the separate five-row run. This predates V1.

[Layer7.lean](Layer7.lean) also treats the onset of modular periodicity for the optimal layer. The general positive-excess arguments in [Modular7.lean](Modular7.lean) and [Reflection7.lean](Reflection7.lean) have extra hypotheses. The [later axiom reports](extra7-axioms.txt) do not discharge those hypotheses.

## Historical materials

The [paper source](paper.tex), [recurrence notes](Recurrence.tex) and [onset notes](Onset7.tex) retain their historical notation. Use the [V2 tables](../V2/StripExactTables.md) with the base widths printed there. Changing a base width changes the Newton coefficients.

The 41 Lean files and associated data come from the seventh five-row archive. The public [driver](reproduce.py) omits a local cross-project comparison and discovers Lean via PATH. In a working copy (the numerical driver rewrites results.json), use `python -B reproduce.py --skip-lean --levels 7` with Python 3.12. For a separate formal run use a disposable working copy and `python -B reproduce.py --levels 7 --lean PATH_TO_LEAN` with Lean 4.33.1. The latter regenerates source tables and produces objects. The driver is separate from the V1 verifier. Its full formal path has not been rerun for this edition.
