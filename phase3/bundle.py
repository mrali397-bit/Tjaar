"""Expand this repository's mysql SOURCE directives for MySQL Workbench."""
from pathlib import Path
import argparse
import re

ROOT = Path(__file__).resolve().parents[1]


def expand(path):
    for line in path.read_text(encoding="utf-8-sig").splitlines():
        if line.startswith("SOURCE "):
            yield from expand(ROOT / line[7:].strip())
        else:
            yield line


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("destination", type=Path, help="new directory for Workbench scripts")
    parser.add_argument("--database", default="tjaar_phase3")
    args = parser.parse_args()
    if not re.fullmatch("[A-Za-z][A-Za-z0-9_]{0,63}", args.database):
        parser.error("Use a simple database name starting with a letter.")
    args.destination.mkdir(parents=True, exist_ok=False)
    for number, name in enumerate(("load", "demo", "queries", "plans", "transactions", "verify"), 1):
        output = args.destination / f"{number:02}_{name}.sql"
        with output.open("x", encoding="utf-8") as script:
            if name == "load":
                print("-- Stop on the first error. Use a new name if this schema already exists.", file=script)
                print(f"CREATE DATABASE `{args.database}` CHARACTER SET utf8mb4;", file=script)
            print(f"USE `{args.database}`;", file=script)
            for line in expand(ROOT / "phase3" / f"{name}.sql"):
                if not line.startswith("-- Fresh schema") and not line.startswith("-- Run once after Phase 2"):
                    print(line, file=script)
