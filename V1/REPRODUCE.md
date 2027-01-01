# Independent reproduction of the high-strip proof

## What was verified

The archived run used Lean 4.33.1 on Windows x64. Starting with an empty research output directory, it compiled all 2,766 modules with pinned, precompiled upstream libraries. It resumed after interruptions, rechecking completed prefixes. The final checker replayed CompleteGrid. See [the recorded pass](Evidence/PASS.txt) and [the printed statements and assumptions](Evidence/CompleteGrid.txt).

This edition distributes every research source and external witness. It replaces the bundled Windows runtime with a Lake environment and stores each witness as gzip. The archived PASS identifies the original 27,481-input manifest, including its runtime. [Inputs.sha256](Inputs.sha256) is the subset for the 2,766 sources, 294 uncompressed witnesses, probe, order, declarations and two dependency files. Its digest differs from the old one. The public wrapper and dependency installation have not undergone a new full Lean run.

## Integrity checks without Lean

Use a byte-preserving checkout and Python 3.12 with the standard library. In the matching GitHub Release, download both ZIP files named in [Assets.sha256](Assets.sha256). Keep the files together outside the checkout. The automatic source archives omit these files. The first command works without the assets. For the second command substitute the directory holding both ZIP files. Run from V1.

~~~powershell
python -B CheckEvidence.py
python -B InstallAssets.py "C:/Downloads/GridProof"
python -B Prepare.py
~~~

The first command checks the module index, source digests, selected imports, order and recorded axiom reports. The second verifies the two ZIP digests and installs only the [listed gzip files](Certificates.sha256). The third reads every compressed witness, decompresses it in memory in blocks, and checks the original SHA-256. The file Certificates/formal/example.bin.gz would correspond to project/formal/example.bin. The input manifest supplies the actual names. Hashes establish consistency with this distribution. They do not prove the statements.

## Build from sources

Use a short local path, PowerShell 7.2+ on Windows x64, Python 3.12, Git, elan and a trusted installation of the pinned Lean 4.33.1 toolchain including leanchecker.exe. Allow substantial memory, paging space and time. Reserve at least 50 GB for the research build plus additional storage for dependencies. Avoid simultaneous runs. Use a fresh shell without custom LEAN_PATH settings. Review the scripts and upstream packages before execution.

The following commands are for a future full verification. Start in V1. Restoring writes about 12.82 GB. Existing files are checked and mismatches stop the process. Check each command for success before continuing.

~~~powershell
python -B Prepare.py --restore
pwsh -NoProfile -File ./Verify.ps1 -CheckOnly
Set-Location versions
lake exe cache get
lake env pwsh -NoProfile -File ../Verify.ps1
~~~

The first two commands require no Lean. The last two need a working toolchain. Lake materializes the dependencies listed in [the lockfile](versions/lake-manifest.json). Fetching missing packages or caches requires network access. Mathlib is pinned to commit 0df444a360eaa60ab8c11dca51a86af692955474. Keep the lockfile unchanged. If upstream cache files are unavailable, prepare the pinned dependency with `lake build Mathlib` in versions. Check the lockfile against Inputs.sha256 before compiling. The wrapper expects the Lake environment, compiles a probe and then processes [order.txt](order.txt) sequentially from project so witness paths resolve correctly. It places the new objects in build/objects, separate from the sources.

After an interruption, wait for the previous process to end. From versions, with the same checkout and environment, run

~~~powershell
lake env pwsh -NoProfile -File ../Verify.ps1 -Resume
~~~

The wrapper checks the input manifest and hashes of the completed prefix. For an independent clean run use a new checkout. An out-of-memory exit is not a successful verification.

## Acceptance criteria

Require exit status zero, a fresh build/PASS.txt naming the public input manifest, and the CompleteGrid replay in build/replay.log. In build/logs/CompleteGrid.log require the ten names from [declarations.txt](declarations.txt), each reporting only propext, Classical.choice and Quot.sound. Compare with the archived record by statement and assumptions. Elapsed times, logs and compiled bytes can vary. The main entry is [CompleteGrid.lean](project/CompleteGrid.lean). See [PackReader](project/PackReader.lean) and [MatrixReader](project/MatrixReader.lean) for how data enter the development.

## Paper

The [PDF](Paper/GridGrowth.pdf) was built from [GridGrowth.tex](Paper/GridGrowth.tex) using Tectonic with a local resource cache. From Paper, use `tectonic -C GridGrowth.tex` with a populated cache. The source edition updates the byline and reproduction appendix while retaining the original mathematical sections.
