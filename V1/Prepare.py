"""Validate the public inputs or install witnesses for an independent build."""
from pathlib import Path
from hashlib import sha256
import argparse, gzip, os, tempfile

root = Path(__file__).resolve().parent
parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("--restore", action="store_true", help="also write project/**/*.bin")
args = parser.parse_args()

def check(file, expected, dest=None):
    digest = sha256()
    while block := file.read(1024 * 1024):
        digest.update(block)
        if dest is not None:
            dest.write(block)
    if digest.hexdigest() != expected:
        raise ValueError("SHA-256 mismatch for " + file.name)

def restore(file, path, expected):
    path.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.NamedTemporaryFile(dir=path.parent, delete=False) as out:
        tmp = Path(out.name)
    try:
        with tmp.open("wb") as dst:
            check(file, expected, dst)
        if path.exists():
            raise FileExistsError(path)
        os.rename(tmp, path)
    finally:
        tmp.unlink(missing_ok=True)

inputs = {}
for line in (root / "Inputs.sha256").read_text(encoding="ascii").splitlines():
    h, name = line.split("  ", 1)
    if name in inputs or not (root / name).resolve().is_relative_to(root):
        raise ValueError(name)
    inputs[name] = h
plan = (root / "order.txt").read_text(encoding="utf-8-sig").splitlines()
sources = {"project/" + n + ".lean" for n in plan}
bins = {n for n in inputs if n.endswith(".bin")}
extras = {"order.txt", "declarations.txt", "Probe.lean", "versions/lean-toolchain", "versions/lake-manifest.json"}
if len(plan) != 2766 or len(sources) != 2766 or plan[-1] != "CompleteGrid" or len(bins) != 294 or inputs.keys() != sources | bins | extras:
    raise ValueError("Unexpected input inventory")
for name in sorted(sources | extras):
    with (root / name).open("rb") as f:
        check(f, inputs[name])
for name in sorted(bins):
    path = root / name
    packed = root / "Certificates" / (path.relative_to(root / "project").as_posix() + ".gz")
    with gzip.open(packed, "rb") as f:
        if args.restore and not path.exists():
            restore(f, path, inputs[name])
        else:
            check(f, inputs[name])
            if path.exists():
                with path.open("rb") as actual:
                    check(actual, inputs[name])
print("Verified 2766 modules, 294 decompressed witnesses and 5 support files. No Lean execution.")
