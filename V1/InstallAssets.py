"""Install only verified gzip witnesses from the two local release files."""
from pathlib import Path
from hashlib import file_digest, sha256
import sys
import zipfile

root = Path(__file__).resolve().parent

def inventory(name):
    lines = (root / name).read_text(encoding="ascii").splitlines()
    return {path: h for h, path in (line.split("  ", 1) for line in lines)}

if len(sys.argv) != 2:
    raise SystemExit("Usage: python -B V1/InstallAssets.py DIRECTORY_WITH_BOTH_ZIPS")
folder = Path(sys.argv[1])
assets = inventory("Assets.sha256")
expected = inventory("Certificates.sha256")
if len(assets) != 2 or len(expected) != 294:
    raise ValueError("Unexpected inventory")
seen = set()
for name, digest in assets.items():
    with (folder / name).open("rb") as src:
        if file_digest(src, "sha256").hexdigest() != digest:
            raise ValueError("Download mismatch: " + name)
        with zipfile.ZipFile(src) as archive:
            for member in archive.infolist():
                key = member.filename.removeprefix("V1/")
                out = root / key
                if (not member.filename.startswith("V1/Certificates/formal/")
                        or key not in expected or key in seen
                        or not out.resolve().is_relative_to(root / "Certificates")):
                    raise ValueError(member.filename)
                data = archive.read(member)
                if sha256(data).hexdigest() != expected[key]:
                    raise ValueError(key)
                out.parent.mkdir(parents=True, exist_ok=True)
                if out.exists():
                    if out.read_bytes() != data:
                        raise FileExistsError(out)
                else:
                    with out.open("xb") as target:
                        target.write(data)
                seen.add(key)
if seen != expected.keys():
    raise ValueError("Missing certificates")
print("Installed and checked 294 compressed witnesses. Run Prepare.py next.")
