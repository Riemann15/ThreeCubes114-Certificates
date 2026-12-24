# Two additional certified tangent-plane exclusions for 114

**Rafik Zeraoulia — AI-assisted research, draft for independent review**

## Precise result

Neither of the following systems has an integer solution:

1. x^3+y^3+z^3=114 and 5929x+10201y+84100z=424194.
2. x^3+y^3+z^3=114 and 6400x+14161y+218089z=1072626.

Together with the earlier certificate at (-77,-17,148)/29
(https://github.com/Riemann15/ThreeCubes114-Certificates), this gives three
height-independent tangent-plane exclusions. It does NOT decide the
unrestricted sum-of-three-cubes problem. The proof is conventional
mathematics with exact computational certificates.

## 1. Tangent directions

For either rational point P=p/q on the surface, write p=(A0,B0,C0).
The plane is p_1^2 x+p_2^2 y+p_3^2 z=114q^2.
If X is an integral point on the plane, then W=qX-p is nonzero
(since P is not integral) and belongs to the saturated kernel L of the
normal vector p^2=(p_1^2,p_2^2,p_3^2).
Write W=rV with nonzero integer r and primitive V in L. Since W=-p
modulo q and p is nonzero modulo q, r is a unit modulo q and V is
proportional to p modulo q. The lattice L reduces surjectively to the
kernel of p^2 modulo q because its integral normal is primitive; p
belongs to that kernel since sum p_i^3=114 q^3. The corresponding
index-q sublattice has the following bases:

| q | p | u | v |
|---|---|---|---|
| 61 | (77,101,290) | (1713,-1177,22) | (-643,-2553,355) |
| 97 | (80,119,467) | (-3859,435,85) | (134,-5497,353) |

Directly check u,v are in L and proportional to p modulo q;
their cross product is plus or minus q times the primitive normal.
Thus they span exactly the required lattice. Set V=a u+b v;
gcd(a,b)=1 because V is primitive in the ambient integer lattice.

Let f(a,b)=sum V_i^3/(3q^2), g(a,b)=sum p_i V_i^2/q^2.
Expansion of the cubic at p shows r f+g=0. The explicit forms are:

    q=61:
    f=304224a^3-1457504a^2b-1870586ab^2-1510443b^3
    g=98362a^2+118756ab+195292b^2

    q=97:
    f=-2032977a^3+101806a^2b+1390764ab^2-5882896b^3
    g=129370a^2-66300ab+388506b^2

The resultant is nonzero in both cases, so f cannot vanish when r f+g=0
and (a,b) is primitive. Changing signs of r,a,b together lets d=f(a,b)>0.
Then d divides g(a,b).

## 2. Finite divisor sieve

A homogeneous resultant Bezout identity in either affine chart (at least
one of a,b is a p-adic unit for every prime p) shows d divides |Res(f,g)|.
The factors are specified in the Lean configuration and in the pilot.
The general normalized formula for prime q different from 3 is

    |Res(f,g)| = 38^2 q^2 |(A0^3+B0^3)(A0^3+C0^3)(B0^3+C0^3)|.

See the earlier expansion pilot research note for its determinant proof.
For each tested prime l and e=v_l(d), it suffices to enumerate projective
chart representatives (t,1) or (1,t), with l|t in the second chart.
For e>0 start with common roots modulo l, lift to l^e and then test the
following digit. For l=3, e=0, enumerate modulo 9. Retain only
l^e|f,g and l^(e+1) not dividing f. Compare the cubic-unit class of
f/l^e with that of d/l^e; multiplication of a primitive direction by
a unit changes f by the cube of that unit. For l=3 and l=q impose the
extra necessary congruence on p+rV: its coordinates are -q mod 3 and 0
mod q, respectively. The former follows from cubes modulo 9.

The tables of allowed cubic-unit classes needed for the sieve are:

| l | e | q=61 | q=97 |
|---|---|---|---|
| 2 | 0 | 1 | 1 |
| 2 | 1,2,3 | none | none |
| 3 | 0 | 1 | 1 |
| 7 | 0 | 2 | 4 |
| 19 | 0 | 1,7,11 | 1,7,11 |
| 19 | 1 | 7 | 1 |
| 19 | 2 | none | none |
| q | 1,2 | none | none |

The cube class at 3 uses min(u mod 9, -u mod 9), at l=1 mod 3 uses
u^((l-1)/3) mod l, and otherwise is trivial. These tables give necessary
conditions only. The counts are:
q=61: 4608 -> 1152 -> 384 -> 128 -> 55 -> 21.
q=97: 4608 -> 1152 -> 384 -> 128 -> 58 -> 18.
The exact candidate lists are in data61.gp, data97.gp and the pilot.
Every candidate is squarefree and coprime to the leading coefficient of f.

## 3. Principal ideal reduction

Write f(a,b)=c a^3+B a^2 b+C a b^2+D b^3 (c may be negative).
In a cubic field K use an algebraic integer theta satisfying
T^3+B T^2+c C T+c^2 D=0. The norm identity is

    Norm(c a-theta b)=c^2 f(a,b)=c^2 d.

The fields, reduced generators xi, and theta expressions are:

| q | minimal polynomial of xi | theta | field discriminant |
|---|---|---|---|
| 61 | x^3-x^2-19955986332x-1260971046505512 | 8xi+485832 | -30820351701955780352612 |
| 97 | x^3-77728475713x-1091895339252347700 | (xi^2+115897xi-64296361104)/367681 | -59524818122484573612102923 |

Both fields have signature (1,1). The checker verifies the theta polynomial,
its irreducibility, and the norm of the ideal J=(c,theta), namely c^2.
For every prime l dividing any candidate d, exactly one common slope
t=a/b mod l satisfies f(t,1)=g(t,1)=0; b must be a unit because l is
coprime to c. The checker verifies the slope by enumerating residues.
The ideal P_l=(l,theta-c t) has norm l and is prime, and contains
c a-theta b. Since J and the P_l are pairwise coprime (their norms are),
their product divides the principal ideal of that element. Equality of
norms yields the necessary identity

    (c a-theta b)=H_d=J * product_{l|d} P_l.

The discovery computation reported that all 39 H_d are principal;
the frozen compact factors give generators alpha_d. The exact PARI
verifier checks (alpha_d)=H_d by comparing every prime ideal valuation.
It checks additionally (U)=O_K for a supplied compact algebraic unit U.
The verifier never asks for a class group, regulator, or a system of
fundamental units. No GRH or BSD assumption is used.

## 4. Unit-orbit obstruction (central new step)

If beta=c a-theta b generates H_d, equality of ideals gives beta=alpha_d
times an algebraic-integer unit. By Dirichlet's unit theorem the
norm-one units in a cubic field of signature (1,1) form an infinite cyclic
group <epsilon>. Every unit is plus or minus a norm-one unit (the norm
of -1 is -1 in degree 3). The supplied U is a unit, but we do NOT
need to know that U is fundamental.

Let p be a witness prime at which the monic defining polynomial of xi
has three distinct roots r1,r2,r3 modulo p. Its discriminant is then
prime to p, so p does not divide the index of Z[xi] in O_K. The three
evaluation maps thus extend to O_K and its localization at p, with
residue fields F_p. All compact factors have nonzero residues at the
three roots, with denominators prime to p, and these residues are
evaluated exactly. Set theta_i=theta(r_i), alpha_i=alpha_d(r_i).
Replace U by U_+=Norm(U) U, so its norm is 1. Its residues u_i satisfy
u1*u2*u3=1 mod p. The product of the three raw residues determines
the sign Norm(U) exactly because the norm is plus or minus 1 and p is odd.

**Lemma.** If the order of (u1,u2,u3) in (F_p^*)^3 is p-1, then every
unit of O_K reduces to plus or minus (u1^m,u2^m,u3^m) for some
0 <= m < p-1.

Proof. Write U_+=epsilon^n. The residue group of the ambient product has
exponent p-1. Since the order of epsilon^n is p-1, the order of the
residue of epsilon is p-1 and gcd(n,p-1)=1. Therefore the residues of
epsilon generate the same cyclic subgroup as the residues of U_+.
Global signs do not matter for the homogeneous linear condition below.

If beta=c a-theta b, its residue triple must belong to the span of
(1,1,1) and (theta_1,theta_2,theta_3). As the three theta_i are distinct,
this implies

    (theta_2-theta_3)*alpha_1*u_1^m
    + (theta_3-theta_1)*alpha_2*u_2^m
    + (theta_1-theta_2)*alpha_3*u_3^m = 0 mod p.

For every one of the 39 candidates the compact certificate contains
a prime p for which the combined unit residue order is p-1 and the
displayed linear expression is nonzero for every m in [0,p-2].
This rules out beta and hence the original integer point.

The witness prime counts are

| q | prime | number of candidates excluded |
|---|---|---|
| 61 | 571 | 5 |
| 61 | 827 | 5 |
| 61 | 947 | 5 |
| 61 | 971 | 3 |
| 61 | 983 | 1 |
| 61 | 1013 | 1 |
| 61 | 1093 | 1 |
| 97 | 1699 | 13 |
| 97 | 1709 | 2 |
| 97 | 1973 | 2 |
| 97 | 2239 | 1 |

The exact PARI replay completed with all 39 ideal identities and all 39
orbit exclusions. This is an unconditional computational proof within
the stated scope, not a mathematical theorem entirely formalized in Lean.
The method is related to classical unit equations and integral-point
algorithms; originality relative to the literature has not been established.
AI generated the code, this proof outline, and the certificate design;
independent human review is recommended before posting a preprint.

## References and context

- Andrew R. Booker and Andrew V. Sutherland, "On a question of Mordell",
  PNAS 118 (2021), e2022377118, DOI 10.1073/pnas.2022377118.
- Paraskevas Alvanos, "Computing Integral Points on Rational Curves",
  2014, DOI 10.2478/9783110426120.8.
- Original certificate: https://github.com/Riemann15/ThreeCubes114-Certificates
