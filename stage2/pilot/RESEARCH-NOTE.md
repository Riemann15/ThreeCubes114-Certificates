# Uniform tangent-plane resultant identities and two additional experiments

Private research checkpoint — Rafik Zeraoulia's AI-assisted three-cubes project, Dec 2026

**Status:** this is not a final preprint or an extension of the published Lean theorem.
The general polynomial identities below have been checked by exact symbolic
arithmetic in SymPy, and the pilot sieve reproduces the original eight divisors.
The two new planes have not been excluded. The new computations are not yet
formalized in Lean, and novelty of the general identities relative to existing
literature has not been established.

## 1. A formula for all rational tangent points

Let k be a nonzero integer which is neither a rational cube nor twice a rational
cube. Write P=(A,B,C)/q, q>0, for a rational point of
x^3+y^3+z^3=k, and put S=A^3+B^3+C^3=kq^3.
Let h=gcd(A^2,B^2,C^2), and choose a Z-basis u,v of the saturated lattice

    L = { V in Z^3 : A^2 V1 + B^2 V2 + C^2 V3 = 0 }.

For V=a u+b v write homogeneous forms

    F(a,b) = V1^3+V2^3+V3^3,
    Q(a,b) = A V1^2+B V2^2+C V3^2.

Then the absolute homogeneous resultant and homogeneous cubic discriminant are

    |Res(F,Q)| = |(A^3+B^3)(A^3+C^3)(B^3+C^3) S^2| / h^6,

    Disc(F) = -27 S (A^3-B^3-C^3)(A^3-B^3+C^3)(A^3+B^3-C^3) / h^6.

Both are nonzero: a vanishing pair sum would make k a rational cube; a
vanishing signed sum would make k twice a rational cube. By assumption S!=0.

Proof: permute the coordinates so A!=0. Use the basis vectors (not generally
saturated) (B^2,-A^2,0), (C^2,0,-A^2). The forms in this basis become

    F0 = (B^2 a+C^2 b)^3 - A^6(a^3+b^3),
    Q0 = A(B^2 a+C^2 b)^2 + B A^4 a^2 + C A^4 b^2.

Expansion of the 5 by 5 Sylvester determinant gives

    Res(F0,Q0)=A^12 (A^3+B^3)(A^3+C^3)(B^3+C^3) S^2.

Expansion of the usual binary-cubic discriminant gives A^12 times the
numerator of the claimed discriminant. These polynomial identities are
independently checked by the script. The cross product of the two vectors is
A^2(A^2,B^2,C^2), while that of a saturated basis is, up to sign,
(A^2,B^2,C^2)/h. The change-of-basis determinant therefore has absolute
value A^2 h. A resultant of degrees 3 and 2 changes by the sixth power of
that determinant, as does the discriminant of a binary cubic. Division
by (A^2 h)^6 proves the identities.

## 2. Finite reduction for tangent sections

Suppose an integer solution X lies on the tangent plane

    A^2 x+B^2 y+C^2 z=kq^2.

If X=P, it is an integral seed and can be included separately. Otherwise
qX-(A,B,C)=rV with r a nonzero integer and V primitive in L, so gcd(a,b)=1.
The cubic expansion gives rF+3Q=0. Nonvanishing of the resultant implies
F!=0. Reversing V permits F>0. Then

    F(a,b) | |Res(F,3Q)| = 27 |Res(F,Q)|,

by the homogeneous resultant Bezout identities in the two projective
charts. Every such X therefore arises from one of finitely many equations
F(a,b)=d, where d is a positive divisor of this explicit integer, plus the
conditions r=-3Q/d in Z and (A,B,C)+rV=0 modulo q.

Because the discriminant is nonzero, the cubic is squarefree. If irreducible
over Q, each equation is a Thue equation with finitely many effectively
computable solutions. If reducible, write F as a product of primitive
integer factors and a constant; the nonzero values of the factors must
divide d up to that constant. One factor is linear. Fixing its value reduces
the remaining quadratic or linear factors to univariate polynomials; the
squarefree hypothesis rules out a quadratic factor proportional to the
square of that linear factor. This again gives a finite effective procedure.
Thus integral points on each such tangent section can in principle be
determined without a height cutoff on X; this is not a bound or algorithm
for all integral points on the surface.

## 3. Specialization to 114 and a prime denominator

Suppose k=114, q is prime and q!=3, and the rational representation is
primitive. Since 114 is cubefree, gcd(A,B,C)=1 and h=1. Denote p=(A,B,C).
For an integer solution in this plane, rV=-p modulo q implies r is a unit
modulo q and V is proportional to p modulo q. The preimage of this line
in L is a lattice of index q, because p is nonzero modulo q, p belongs to
the kernel modulo q, and L reduces surjectively onto this kernel. Use any
Z-basis of that index-q lattice. The directions of interest are still
primitive in those coordinates (although primitiveness there is only a
necessary condition for primitiveness in L).

If V=lambda p+qZ and p^2 dot V=0, then expansion gives q^2 | F(V), Q(V).
Also the cubes modulo 9 imply each p_i=-q modulo 3, hence 3|F(V).
Consequently the forms

    f=F/(3q^2), g=Q/q^2

have integer coefficients (by expansion, or directly from the lattice
basis coefficients). For the divisibility by 3, the mixed coefficients of
the cubic are multiples of 3, and the pure cubes vanish modulo 3.
The equation is r f+g=0; the exact resultant formula now simplifies to

    |Res(f,g)| = 38^2 q^2 |(A^3+B^3)(A^3+C^3)(B^3+C^3)|.

Indeed, a basis change of index q multiplies the resultant by q^6;
the scaling of F by 1/(3q^2) and Q by 1/q^2 multiplies it by
1/(9q^10). Substitution of S=114q^3 proves the formula.

The script then uses projective residue classes to bound v_l(d) for d=f(a,b)
and checks cubic-unit classes, plus the necessary residue of rV at q and
modulo 3. It uses the exact same logic as the earlier certificate, but
makes no assertion of local solubility (it retains necessary candidates).

## 4. Reproducible results

| Seed P | Initial positive divisors | After sieve | Status |
|---|---:|---:|---|
| (-77,-17,148)/29 | 2304 | 8 | all 8 excluded in existing hybrid Lean/PARI proof |
| (77,101,290)/61 | 4608 | 21 | open for this pilot |
| (80,119,467)/97 | 4608 | 18 | open for this pilot |

Run `python pilot.py` with SymPy installed. The file evidence.txt is the
actual output. The original eight candidate divisors are independently
recovered using a different lattice basis. The script verifies the
symbolic formulas, rational seeds, lattice cross products, the normalized
resultants, all prime factorizations by trial division, and candidate counts.
The 39 remaining cases need rigorous Thue or exact ideal/power-residue
certificates. No BSD or GRH assumption is made for the divisibility sieve.

## 5. Publication and prior art

Recommendation: prepare a Hexagon preprint after independently checking
the general proof, completing more nontrivial tangent-plane exclusions,
formalizing the new finite checks, and comparing carefully with existing
algorithms for integral points on rational curves. Do not wait for a solution
of the full three-cubes problem, but do not advertise a global breakthrough.
The general theorem is an explicit specialized reduction, not a claim
of novelty in effective integral point algorithms.

Existing repository: https://github.com/Riemann15/ThreeCubes114-Certificates
Existing proof: one tangent plane only, hybrid Lean/PARI exact verification.
Booker & Sutherland, "On a question of Mordell," PNAS 118 (2021),
e2022377118, https://doi.org/10.1073/pnas.2022377118.
Alvanos, "Computing Integral Points on Rational Curves," 2014,
https://doi.org/10.2478/9783110426120.8.
Hexagon submission policies: https://hexagonmath.org/about.

AI assistance: the new symbolic identities, code, proof sketch, and
research note were generated with ChatGPT and have not received
independent human mathematical review. The existing published certificate
was replayed previously using Lean and PARI; this extension uses SymPy
only. These are deliberately distinguished.
