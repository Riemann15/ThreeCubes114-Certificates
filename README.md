# Three cubes 114: a tangent-plane certificate

**Rafik Zeraoulia — AI-assisted mathematical research and formal verification**

This repository gives a reproducible, height-independent *partial result*
on the sum of three cubes problem. It records a computational proof that
the system

```text
x^3 + y^3 + z^3 = 114
5929*x + 289*y + 21904*z = 95874
```

has no simultaneous solution in integers. The plane is tangent to the cubic
surface at (-77,-17,148)/29. **This is not a solution of the unrestricted
three-cubes problem for 114.** No result about all tangent planes is claimed.

## What is verified?

| Component | Verifier |
|---|---|
| Tangent direction constants, lattice change and polynomial coefficients | Lean kernel |
| Resultant determinant and factorization, projective local tables, divisor sieve | Lean kernel |
| All eight incompatible power-residue exponents | Lean kernel |
| Compact rational certificate factor residues computed directly from data | Lean kernel |
| Composition of finite divisor and residue checks | Lean kernel |
| Exact field discriminant, ideal norms, unit and principal-power identities | PARI/GP exact arithmetic |
| Mathematical connection from the tangent-plane equations to those certificates | Conventional proof in [PROOF.md](PROOF.md); not fully formalized |

The Lean code uses the standard library only, pinned to Lean 4.19.0.
Numerical proofs use kernel-reduced `decide`, not `native_decide`.
There are no `sorry` declarations or custom axioms. The logical
proof composition uses only Lean's standard axioms (see the `#print axioms`
output). The explicitly conditional theorem `tangent_exclusion_of_bridge`
illustrates the remaining formalization boundary; its bridge is a
hypothesis, not an assertion or axiom.

The initial discovery used a tentative class group of order 126 and
the compact unit facility of PARI. **The frozen verification does not
compute a class group, a fundamental unit, a class field or a Thue
solution.** It verifies stored rational factors directly using
exact principal-ideal factorizations, and checks the finite-field
symbols. It therefore requires neither GRH nor BSD. This is a hybrid
Lean/PARI computational certificate, not a fully Lean-formalized theorem
about number fields.

## Quick start

Install [Lean/elan](https://lean-lang.org/install/) and PARI/GP. Python
3 is used only to convert certificate data and check the printed transcript.
Run the following from this repository's root:

```sh
python3 tests/generate_compact_lean.py --check
lake build
gp -q -s 536870912 pari/verify.gp > pari-verification.log 2>&1
python3 tests/check_transcript.py pari-verification.log --emit-lean ReplayedResidues.lean
lake env lean ReplayedResidues.lean
```

Windows CMD (using the installation path from the original experiment):

```bat
python tests\generate_compact_lean.py --check
lake build
"C:\Program Files (x86)\Pari64-2-19-1\gp.exe" -q -s 536870912 pari\verify.gp > pari-verification.log 2>&1
type pari-verification.log
python tests\check_transcript.py pari-verification.log --emit-lean ReplayedResidues.lean
lake env lean ReplayedResidues.lean
```

The last PARI output line must be `BSD114_VERIFY_ALL_OK`. GP can continue
after errors, so the transcript checker also requires all eight exact
ideal checks, all eight frozen residue rows, the unit check, and no errors.
The Lean replay checks that the actual output matches the formally checked
rows. `pari/compact-data.gp` is input data and `CompactData.lean` is
its deterministic conversion; do not edit the generated Lean data by hand.

## Reproducibility

* Lean 4.19.0 was used for the local compilation.
* PARI/GP 2.19.1 (Linux) independently generated and replayed the compact
  data; the transcript is in [evidence/pari-2.19.1-linux.txt](evidence/pari-2.19.1-linux.txt).
* The result also agrees with the original user's PARI/GP 2.19.1 Windows
  execution. The frozen checker was additionally tested with PARI/GP
  2.15.2 on Linux.
* The optional `pari/generate.gp` is a **discovery** script. Use a separate
  copy of the repository, remove its generated `pari/compact-data.gp`,
  run `gp -q -s 536870912 pari/generate.gp`, then regenerate the Lean data.
  The generator appends to the output file, so never run it on the
  existing frozen certificate. Different valid discovery generators may
  give different symbols; the frozen verification intentionally checks
  the exact supplied instance.
* GitHub Actions is configured to build Lean, check the data conversion,
  install PARI/GP, replay the exact identities and check the output in Lean.
  The repository must be pushed to GitHub to obtain a hosted Actions result;
  local checks do not constitute a hosted Actions run.

## Scope and research integrity

The work is AI-assisted (ChatGPT was used for mathematical exploration,
certificate design, Lean code, and reproducibility tooling). The original
computations were run by Rafik Zeraoulia, and the Linux replay was run
independently in the assistant workspace. The mathematical and formal
claims are deliberately separated. Novelty relative to the literature
has not been established, and no claim is made that this resolves the
global open problem, the Birch and Swinnerton-Dyer conjecture, or a
general absence of integral points on the surface.

See [PROOF.md](PROOF.md) for the argument and [evidence](evidence/) for
local verification output. A fully formalized number-field bridge is a
future task. No public license has been selected in this draft.
