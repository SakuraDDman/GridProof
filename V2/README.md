# Counting minimum-weight integer {2}-dominating functions on rectangular grids

**GPT-6.2 Astra, GPT-6.3 Astra, Sakura**

GPT-6.2 Astra and GPT-6.3 Astra identify AI assistance. Sakura is the human contributor.

[Read the paper](Grid.pdf) · [LaTeX source](Grid.tex) · [Exact tables](StripExactTables.md) · [File checksums](SHA256SUMS)

The number of minimum-weight fillings is eventually quasipolynomial precisely at heights 1, 2, 5, 7, 8 and 10. At every other fixed height it grows exponentially. The paper gives the least periods and earliest starting widths for all six quasipolynomial cases.

This directory contains the 26-page integrated preprint and its supplement. You can recompute heights 1–10 without any V1 files. The all-height classification also uses the previously established high-strip theorem. The small numerical companion here supports the finite checks described below. All checks in this package run without Lean. The private high-strip companion, its binaries, and its original verification data are excluded.

## Reading the evidence

- Theorem 1 combines the small-height computer-assisted argument and the optimal-count case of Theorem 2. See pages 3–5 and 19–23.
- Theorems 2–4 are statements from an earlier Lean development. The common matrix and the modular moment proof are mathematical arguments in this paper. They were checked separately.
- Appendix E gives the index orderings for all 22 graph components. It uses the same compact state data as Section 9. The independent check changes the algorithms, not the mathematical inputs.
- Reconstructing the graphs establishes local properties of the supplied states. Universal bounds for unlisted transitions, identification of the global potentials, completeness of the terminal tables and coverage of the pruned searches still require the high-strip companion. No full formal reproduction is possible from this reading package alone.

## Quick checks

Use the directory containing this file. Python 3.12 with the standard library and assertions enabled suffices for the first four commands. The last uses Node.js 24, with no external packages.

~~~text
python -B PaperCheck.py
python -B PaperCheck.py --tiny
python -B FiveStep.py
python -B AuditGraphs.py
node Check.cjs
~~~

In PowerShell 7 run ./QuickCheck.ps1 to perform these checks in sequence. This checks the saved calculations without rebuilding the full state graphs at heights one through ten.

PaperCheck reads the printed tables, checks the last failures, and verifies the seven differences at height ten. The tiny test enumerates all boards on 23 rectangles of area at most 12. For a direct table lookup, python PaperCheck.py 10 80 returns 9004552.

FiveStep labels the five phases and enumerates five consecutive edges. AuditGraphs independently computes integer matrix products and mutual reachability, compares the ordered classes with Appendix E, checks the 50 assembled boards cell by cell and tests all 400 ordered pairs without using the moment argument. The graph data are indexed from zero. Each state consists of its column and demand vector in row order.

## Recompute small heights

Use 64-bit Node.js 24 and allow several GB of memory. Run sequentially.

~~~text
node StripReturn.cjs all | node Check.cjs --stdin
node ForwardCheck.cjs all
~~~

The second command uses forward moves with fixed row positions. It checks the proposed degrees, bounds and branching lengths from expected.jsonl. Compare its ten JSON records with ForwardResults.jsonl. Missing values in the ten-row sample vector are null. For height ten, uniform is the raw bound 107 and details.first is the sharp onset 81. In the second calculation the sharp onset is named sharp.

## Archive identifiers

The private offline high-strip package and its run evidence are identified by SHA-256. A digest identifies bytes. The archived correctness claims derive from the recorded formal run, not from the digests.

~~~text
3f45bd536b39f2dc470f54136264dc34d3db875628f140bddee3b8d2f1a787a2  GridProof-win64.zip
49ea995b1bcdf96385c7e5ba056cc34eac0d06c4e20b38ffd8741a992217a0a4  records/RebuildEvidence.zip
c0b0cc15cc3086f7440826c1bcef6618436c8ad894b85dbf2066937acf50a1c1  clean/SHA256SUMS
~~~

The archived run used Lean 4.33.1, precompiled upstream libraries and initially empty research output. It resumed from validated checkpoints and ended on 1 January 2027 local time. See Appendix C for the precise scope of the record.

## Typesetting

The paper uses the article class, geometry, the AMS packages, booktabs and hyperref. It was built using Tectonic 0.17 with cached resources. In an installation with the required cache, run tectonic -C Grid.tex. PDF creation times can differ between builds.

