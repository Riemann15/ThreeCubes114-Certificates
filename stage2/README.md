# Three Cubes 114 — Stage 2 Certificates

Rafik Zeraoulia — AI-assisted computational number theory

This supplementary research package concerns the two additional tangent
planes at (77,101,290)/61 and (80,119,467)/97. The exact proof is described
in PROOF.md. All 39 outstanding candidate divisors are excluded.
Combined with the original repository, this establishes three separate
tangent-plane exclusions without a bound on the integer coordinates.

**Not a solution of the unrestricted sum-of-three-cubes problem.**
No claim is made about all tangent planes, BSD, or general insolubility.

## Verification scope

- Lean 4.19.0 kernel checks the geometric numerical identities, resultant
  determinants, arithmetic local tables, finite divisor lists, witness
  field evaluations, full order of the residue-unit triples, and all 39
  finite orbit exclusions. The standard library suffices. No sorry,
  custom axioms, or native_decide are used in the verified modules.
- PARI/GP verifies both algebraic unit ideals and all 39 exact principal
  ideal identities by prime-ideal valuations, and replays all residue
  calculations from compact factors. The frozen verifier does not call
  bnfinit, bnfisprincipal, bnfunits, or bnfcertify. Both PARI 2.19.1
  and 2.15.2 Linux replays completed.
- Python independently evaluates every compact-factor residue and checks
  each unit orbit, and links the precise PARI replay to the frozen Lean
  witness rows. The pilot script (SymPy 1.14.0) verifies the symbolic
  resultant formula and independently redoes the divisor sieve.
- The mathematical bridge and prime-ideal calculations are not fully
  formalized in Lean. Direct kernel reduction of the entire compact
  factor data was not completed; the finite residue inputs in Lean
  are checked directly by exact PARI and an independent Python program.

## Reproduce

From this directory:

    lake build
    gp -q -s 536870912 verify.gp > replay.log 2>&1
    python3 check_transcript.py replay.log
    python3 check_compact.py

On Windows CMD with the user's existing PARI installation:

    lake build
    "C:\Program Files (x86)\Pari64-2-19-1\gp.exe" -q -s 536870912 verify.gp > replay.log 2>&1
    python check_transcript.py replay.log
    python check_compact.py

Use the exact transcript checker, not merely the GP exit status: GP
can continue after errors. Each q must have UNIT_OK and STAGE2_ALL_OK,
and all 39 candidate rows must have IDEAL_OK and ORBIT_OK in order.

Optional independent pilot (requires SymPy):

    python3 -m pip install -r pilot/requirements.txt
    python3 pilot/pilot.py

The Lean build sets a larger thread stack; ordinary desktop builds can
take several minutes. The GitHub workflow is provided for reproducibility
and is invoked from the repository root. Check the hosted workflow result before citing CI verification.
The original certificate and hosted verification remain at
https://github.com/Riemann15/ThreeCubes114-Certificates.

## Discovery

The discovery directory retains the exploratory GP scripts and their
compact-factor transcripts, plus the Python unit-orbit search. These are
not required for verification. They may compute tentative class groups
and regulators. The frozen data61.gp and data97.gp are verified
independently and should not be overwritten by discovery output.

## Research integrity

AI assistance was substantial: mathematical exploration, proof drafting,
code, certificate construction, and the Lean/PARI/Python implementations
were performed with ChatGPT. Independent human review, a literature
comparison, and a clear AI disclosure should precede public preprint
submission. The specialized formula and unit-orbit criterion are not
claimed to be novel relative to classical integral-point algorithms.

No public license or publishing decision has been selected by this package.
