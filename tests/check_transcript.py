#!/usr/bin/env python3
"""Fail closed on a missing, incomplete or inconsistent PARI transcript."""
from __future__ import annotations
import argparse
import re
from pathlib import Path

EXPECTED = [
    (1349,7,1009,1051,302,801,431,491),
    (1161323,7,1009,1051,302,801,302,217),
    (5138999,7,1009,1051,302,801,859,396),
    (82453933,7,1009,1051,302,801,431,396),
    (192575161,7,1009,1051,302,801,859,1),
    (364868929,7,1009,1051,302,801,394,1),
    (13672836431,3,1009,1021,374,368,634,368),
    (18416877859,7,1009,1051,302,801,431,402),
]
def check(text: str):
    lines = [line.strip() for line in text.splitlines() if line.strip()]
    if lines.count("UNIT_OK") != 1 or lines.count("BSD114_VERIFY_ALL_OK") != 1:
        raise ValueError("Missing unique success markers")
    if any("***" in line or "error(" in line or "skipping file" in line for line in lines):
        raise ValueError("PARI reported an error")
    if lines[-1] != "BSD114_VERIFY_ALL_OK":
        raise ValueError("Unexpected output after success marker")
    ideals = [int(line.split()[1]) for line in lines if line.startswith("IDEAL_OK ")]
    if ideals != [r[0] for r in EXPECTED]:
        raise ValueError("Incomplete or unexpected ideal checks")
    rows = []
    for line in lines:
        if line.startswith("ROW "):
            parts = line.split()[1:]
            if len(parts) != 8 or any(not re.fullmatch(r"[0-9]+", x) for x in parts):
                raise ValueError("Malformed residue row")
            rows.append(tuple(map(int, parts)))
    if rows != EXPECTED:
        raise ValueError("PARI residue rows do not match the frozen certificate")
    for d,l,p,q,u,v,a,b in rows:
        if u == 1 or v == 1:
            raise ValueError("Unit has trivial symbol")
        if any(pow(n,l,m) != 1 for n,m in ((u,p),(v,q),(a,p),(b,q))):
            raise ValueError("Unexpected symbol order")
        if any(pow(u,k,p)==a and pow(v,k,q)==b for k in range(l)):
            raise ValueError(f"Compatible unit exponent for {d}")
    return rows

def emit_lean(rows, path):
    lines = [
        "import ThreeCubes114.Residues",
        "open ThreeCubes114.Residues",
        "def replayedRows : List Row := [",
        ",\n".join("  ⟨"+", ".join(map(str,r))+"⟩" for r in rows),
        "]",
        "theorem replayed_rows_match : replayedRows = rows := by decide",
        "theorem replayed_no_compatible : replayedRows.map compatible = [[], [], [], [], [], [], [], []] := by decide",
        "#print axioms replayed_rows_match",
        "#print axioms replayed_no_compatible",
        "",
    ]
    path.write_text("\n".join(lines))

if __name__ == "__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("log",type=Path)
    parser.add_argument("--emit-lean",type=Path)
    args=parser.parse_args()
    rows=check(args.log.read_text())
    if args.emit_lean: emit_lean(rows,args.emit_lean)
    print("Transcript: all eight exact ideal and residue checks matched.")
