#!/usr/bin/env python3
"""
Normalize USDA SR-Legacy ASCII .txt files to clean UTF-8 CSVs.

SR-Legacy ASCII format characteristics:
- Fields delimited by caret (^)
- Many text fields enclosed in tildes (~...~)
- Files are typically ISO-8859-1 (latin-1)

This script:
- Reads all *.txt in input folder
- Splits rows on ^
- Strips surrounding ~ from fields
- Treats empty / placeholder values as empty string
- Writes UTF-8 CSVs to output folder

Usage:
  python normalize_sr_legacy_to_csv.py \
    --input nutrition_data_prep/raw \
    --output nutrition_data_prep/clean_csv

Optional:
  --glob "*.txt"          (default)
  --encoding "latin-1"    (default)
"""

from __future__ import annotations

import argparse
import csv
import glob
import os
from pathlib import Path
from typing import List


def clean_field(s: str) -> str:
    """
    Clean a single SR-Legacy field.

    Rules:
    - Trim whitespace
    - Convert typical null-like placeholders to empty
    - Strip one pair of surrounding ~ ~ if present
    """
    if s is None:
        return ""

    s = s.strip()

    # Common "empty" representations we may see.
    # (SR-Legacy often indicates blanks by consecutive delimiters, but
    # some exports may have ~ ~ or similar.)
    if s == "" or s == "~~" or s == "~ ~":
        return ""

    # Strip a *single* surrounding tilde pair if present
    # e.g., "~Butter, salted~" -> "Butter, salted"
    if len(s) >= 2 and s[0] == "~" and s[-1] == "~":
        s = s[1:-1]

    # Final trim after removing wrappers
    return s.strip()


def parse_line_to_fields(line: str) -> List[str]:
    """
    Split a raw line on caret delimiters and clean each field.
    """
    # Remove newline characters only; do not strip other whitespace yet
    line = line.rstrip("\r\n")
    parts = line.split("^")
    return [clean_field(p) for p in parts]


def normalize_file(input_path: Path, output_path: Path, encoding: str) -> None:
    """
    Normalize one SR-Legacy raw .txt file into a CSV.
    """
    output_path.parent.mkdir(parents=True, exist_ok=True)

    # newline="" is important for csv module on Windows
    with input_path.open("r", encoding=encoding, errors="replace", newline="") as fin, \
         output_path.open("w", encoding="utf-8", newline="") as fout:

        writer = csv.writer(fout, quoting=csv.QUOTE_MINIMAL)

        for line_num, line in enumerate(fin, start=1):
            # Skip completely empty lines
            if not line.strip():
                continue

            fields = parse_line_to_fields(line)

            # Optional: guard against weird trailing delimiter artifacts
            # (If a row ends with '^', split() produces a trailing empty field,
            # which is fine and should be kept.)

            writer.writerow(fields)

    print(f"✓ {input_path.name} -> {output_path.name}")


def main() -> None:
    parser = argparse.ArgumentParser(description="Normalize SR-Legacy raw .txt to clean UTF-8 CSVs")
    parser.add_argument("--input", required=True, help="Input folder containing SR-Legacy *.txt files")
    parser.add_argument("--output", required=True, help="Output folder for normalized CSV files")
    parser.add_argument("--glob", default="*.txt", help="Glob pattern for input files (default: *.txt)")
    parser.add_argument("--encoding", default="latin-1", help="Input encoding (default: latin-1)")
    args = parser.parse_args()

    in_dir = Path(args.input).resolve()
    out_dir = Path(args.output).resolve()

    if not in_dir.exists() or not in_dir.is_dir():
        raise SystemExit(f"Input folder not found or not a directory: {in_dir}")

    pattern = str(in_dir / args.glob)
    files = [Path(p) for p in glob.glob(pattern)]
    files = sorted([f for f in files if f.is_file()])

    if not files:
        raise SystemExit(f"No files matched {args.glob} in {in_dir}")

    out_dir.mkdir(parents=True, exist_ok=True)

    for f in files:
        out_name = f.stem + ".csv"
        normalize_file(f, out_dir / out_name, encoding=args.encoding)

    print(f"\nDone. Wrote {len(files)} CSV file(s) to: {out_dir}")


if __name__ == "__main__":
    main()