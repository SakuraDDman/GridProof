# Counting integer {2}-dominating functions on rectangular grids

[Integrated paper · 26 pages](V2/Grid.pdf) · [High-strip proof · 17 pages](V1/Paper/GridGrowth.pdf) · [繁體中文導讀](Guide-zh-TW.md)

Assign 0, 1 or 2 to each vertex. Each vertex and its orthogonal neighbours must sum to at least two. How many labelled assignments attain minimum weight? At fixed height the count is eventually quasipolynomial precisely for heights 1, 2, 5, 7, 8 and 10. All other heights exhibit exponential growth.

| Where to start | Main result | Evidence |
| --- | --- | --- |
| [V2 · all heights](V2/README.md) | Classification, six least periods and earliest onsets | Mathematical proof, finite computations for heights 1–10 and the high-strip theorem from V1 |
| [V1 · high strips](V1/README.md) | Fixed excess root limit for heights ≥ 11, weight formula and bounds for heights ≥ 14 | [2,766 research modules](V1/project), [294 compressed certificates](V1/Certificates.sha256), [archived verification](V1/Evidence/PASS.txt) and [reproduction guide](V1/REPRODUCE.md) |
| [FiveRows · original case](FiveRows/README.md) | Exact optimum count from width 49, least period 10 | Independent transfer calculation and a separate Lean development |

V2 is the main paper. Its all-height argument uses V1 at excess zero. V1 also addresses positive fixed excess. The archived Lean run covers V1. The five-row proof was developed separately. No complete Lean formalization of the combined V2 classification is claimed.

## Checks without Lean

Run these commands from the repository root with Python 3.12, Node.js 24 and PowerShell 7.2 or later. The checks below need only the repository.

~~~powershell
node FiveRows/replay.js
./V2/QuickCheck.ps1
python -B V1/CheckEvidence.py
~~~

## Downloading the V1 witnesses

Only the full high-strip checks need the two ZIP assets. The source checkout and the automatically generated source archives do not contain them. From **Releases**, download both files for this exact revision into one folder. Keep the ZIPs intact. The [asset hashes](V1/Assets.sha256) identify the matching pair.

~~~text
GridProof-V1-Certificates-1.zip
GridProof-V1-Certificates-2.zip
~~~

From the repository root, replace the example directory below with your download directory.

~~~powershell
python -B V1/InstallAssets.py "C:/Downloads/GridProof"
python -B V1/Prepare.py
~~~

The installer checks both assets and the individual gzip files. Prepare streams 12.82 GB of uncompressed data without retaining it. For formal replay, continue with [the build instructions](V1/REPRODUCE.md). References in the papers to the private companion describe the historical verification. This edition supplies its research inputs separately from its original runtime.

[SHA256SUMS](SHA256SUMS) covers the distributed files. Keep byte-preserving checkout settings. The new source distribution excludes compiled research objects, private logs, executables and the original offline bundle. The public build procedure has not been run end to end. See the [verification boundaries](V1/REPRODUCE.md) before citing a replay.

GPT-6.2 Astra and GPT-6.3 Astra identify AI assistance. Sakura is the human contributor. The historical five-row texts retain their original credits.
