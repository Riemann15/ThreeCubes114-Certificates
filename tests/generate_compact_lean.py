#!/usr/bin/env python3
"""Convert the inert rational compact certificate data into a Lean module.
No eval/exec, no PARI execution. --check rejects data/source discrepancies."""
from __future__ import annotations
import argparse
import ast
from fractions import Fraction
from math import lcm
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
CANDIDATES = [1349,1161323,5138999,82453933,192575161,364868929,13672836431,18416877859]
VALUES = [(431,491),(302,217),(859,396),(431,396),(859,1),(394,1),(634,368),(431,402)]


def decode(node: ast.AST):
    if isinstance(node, ast.List):
        return [decode(item) for item in node.elts]
    if isinstance(node, ast.Constant) and type(node.value) is int:
        return Fraction(node.value)
    if isinstance(node, ast.UnaryOp) and isinstance(node.op, ast.USub):
        return -decode(node.operand)
    if isinstance(node, ast.BinOp) and isinstance(node.op, ast.Div):
        return decode(node.left) / decode(node.right)
    raise ValueError(f"Unexpected data expression: {ast.dump(node)}")


def load():
    result = {}
    for line in (ROOT/"pari/compact-data.gp").read_text().splitlines():
        name, data = line.rstrip(";").split("=", 1)
        if name not in ("Udata","Fdata") or name in result:
            raise ValueError("Unexpected compact-data assignment")
        result[name] = decode(ast.parse(data, mode="eval").body)
    assert set(result) == {"Udata", "Fdata"}
    assert len(result["Fdata"]) == 8
    return result


def fmt_factor(row):
    assert len(row) == 4 and all(isinstance(x,Fraction) for x in row)
    a,b,c,e = row
    assert e.denominator == 1
    den = lcm(a.denominator,b.denominator,c.denominator)
    nums = [int(q*den) for q in (a,b,c)]
    return "    ⟨" + ", ".join(map(str, [*nums,den,int(e)])) + "⟩"


def fmt_def(name, factors):
    return f"def {name} : List Factor := [\n"+",\n".join(map(fmt_factor,factors))+"\n]\n"


def make():
    data = load()
    chunks = [
        "import ThreeCubes114.CompactResidues",
        "import ThreeCubes114.Residues",
        "",
        "/-! Generated from pari/compact-data.gp by tests/generate_compact_lean.py.",
        "Do not edit by hand. Kernel reduction independently replays the finite residues. -/",
        "namespace ThreeCubes114.Compact",
        "set_option maxRecDepth 100000",
        "set_option maxHeartbeats 4000000",
        "set_option exponentiation.threshold 1024",
        fmt_def("unitFactors",data["Udata"]),
    ]
    for d, facs in zip(CANDIDATES,data["Fdata"]):
        chunks.append(fmt_def(f"f{d}",facs))
    for ell,p,r,w in [(7,1009,354,302),(7,1051,210,801),(3,1009,354,374),(3,1021,832,368)]:
        chunks.append(f"theorem unit_{ell}_{p} : residueMatches unitFactors {ell} {p} {r} {w} = true := by decide")
    for d,(a,b) in zip(CANDIDATES,VALUES):
        ell,q,r = (3,1021,832) if d==13672836431 else (7,1051,210)
        chunks.append(
            f"theorem alpha_{d}_first : residueMatches f{d} {ell} 1009 354 {a} = true := by decide"
        )
        chunks.append(
            f"theorem alpha_{d}_second : residueMatches f{d} {ell} {q} {r} {b} = true := by decide"
        )
    chunks += ["", "#print axioms unit_7_1009", "#print axioms alpha_18416877859_second",
               "end ThreeCubes114.Compact", ""]
    return "\n".join(chunks)


if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--check",action="store_true")
    args=p.parse_args()
    target=ROOT/"ThreeCubes114/CompactData.lean"
    generated=make()
    if args.check:
        if target.read_text()!=generated:
            raise SystemExit("Compact data and Lean source differ")
    else:
        target.write_text(generated)
    print("Compact certificate data: OK")
