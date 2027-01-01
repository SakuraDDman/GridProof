from pathlib import Path
import csv
import hashlib
import re

root = Path(__file__).resolve().parent
evidence = root / "Evidence"

def require(condition, message):
    if not condition:
        raise SystemExit(message)

with (evidence / "Modules.csv").open(encoding="utf-8", newline="") as stream:
    rows = list(csv.DictReader(stream))
modules = {row["Module"]: row for row in rows}
require(len(modules) == len(rows) == 2766, "Module count mismatch")
seen = set()
for row in rows:
    imports = set(row["DirectImports"].split(","))
    require((imports & modules.keys()) <= seen, "Out of order at " + row["Module"])
    seen.add(row["Module"])

require((root / "order.txt").read_text(encoding="utf-8-sig").splitlines() == list(modules), "Build order mismatch")
for name in modules:
    data = (root / "project" / (name + ".lean")).read_bytes()
    require(hashlib.sha256(data).hexdigest() == modules[name]["SourceSHA256"], name)
for name in ("MemoGridDefinition", "AllHeights", "CompleteGrid"):
    data = (root / "project" / (name + ".lean")).read_bytes()
    require(hashlib.sha256(data).hexdigest() == modules[name]["SourceSHA256"], name)
    imports = re.findall(r"^import +(\w+)", data.decode("utf-8"), re.M)
    require(imports == modules[name]["DirectImports"].split(","), "Imports differ for " + name)

names = (evidence / "declarations.txt").read_text(encoding="utf-8-sig").split()
report = (evidence / "CompleteGrid.txt").read_text(encoding="utf-8-sig")
expected = ["'RectangleAudit." + n + "' depends on axioms: [propext, Classical.choice, Quot.sound]" for n in names]
require(len(set(names)) == len(names) == 10, "Declaration count mismatch")
require([s for s in report.splitlines() if "depends on axioms" in s] == expected, "Axiom reports differ")
record = (evidence / "PASS.txt").read_text(encoding="utf-8-sig").strip()
require(record == "PASS 2766 modules, 10 standard-only axiom checks, CompleteGrid replay. Manifest c0b0cc15cc3086f7440826c1bcef6618436c8ad894b85dbf2066937acf50a1c1", "PASS record differs")
print("Consistent index, 2766 source files and ten archived axiom reports. No Lean replay.")
