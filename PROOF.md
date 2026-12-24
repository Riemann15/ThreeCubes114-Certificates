# Computational proof of the tangent-plane exclusion

## Statement and verification boundary

Let P0 = (-77,-17,148), P = P0/29. We claim that there is no integer
triple X = (x,y,z) satisfying

```text
x^3 + y^3 + z^3 = 114,
5929*x + 289*y + 21904*z = 95874.
```

This is a conventional proof with exact finite certificates: Lean verifies
the modular computations, compact-factor residue evaluations, and finite
logical conclusions; PARI verifies the number-field ideal identities
without a class-group assumption. The whole algebraic number theory and
geometric reduction have not been formalized in Lean. There is no height
bound, and no claim about points not on this plane.

## 1. Tangent parametrization and divisibility

Write C(X) = x^3+y^3+z^3. The equality C(P0) = 114*29^3 gives
C(P) = 114. The gradient normal is (5929,289,21904), so the displayed
plane is tangent at P.

Suppose X is an integer solution on this plane. Set W = 29X-P0.
It is nonzero and belongs to the integral kernel of the normal.
The two vectors

```text
u=(46,-110,-11), v=(187,29,-51)
```

form a saturated basis of the kernel because their cross product is
the primitive normal vector. Choose a primitive direction V=mu+nv,
with gcd(m,n)=1, and a nonzero integer r such that W=rV. Changing the
signs of r,V simultaneously does not change W.

Modulo 29, rV=-P0 is nonzero, so r is a unit and V is proportional
to P0. Comparing the first two coordinates gives m = 11n (mod 29).
The index-29 sublattice of coefficient pairs satisfying this congruence
has basis (-4,-3),(3,-5). Thus

```text
m=-4a+3b, n=-3a-5b, gcd(a,b)=1,
V=(-745a-797b, 353a-475b, 197a+222b).
```

Define the binary forms

```text
F(a,b) = -143425a^3-586122a^2b-456452ab^2-238800b^3
G2(a,b) = -46506a^2-86556ab-54046b^2
```

Direct polynomial expansion gives C(V)=3*841*F(a,b) and
sum_i P0_i V_i^2 = 841*G2(a,b).
Since C(P0+rV)=C(P0) and V is a tangent direction,
the remaining cubic terms imply

```text
rF(a,b)+G2(a,b)=0.
```

The quadratic form G2 is negative definite (its discriminant is
-2561911968); therefore F(a,b) is nonzero. Reverse the direction
if needed so that d=F(a,b)>0. Then d divides G2(a,b).

## 2. Exact finite sieve

The absolute homogeneous resultant of F,G2 is

```text
R=5052148715648964634213624
 = 2^3 * 19^2 * 29^2 * 47 * 71 * 131 * 4909 * 39229 * 24709.
```

For every prime p, at least one coordinate of the primitive pair (a,b)
is a p-adic unit. The corresponding affine chart and the integer
resultant Bezout identity imply that v_p(d) <= v_p(R).
The reciprocal chart has the same absolute homogeneous resultant.
Consequently d divides R.

Here are the local tests used in the certificate. For a given prime p
and e=v_p(d), a primitive pair modulo the required prime power is
a unit multiple of (t,1) or (1,t), with p dividing t in the second
chart. In a chart representative (u,v), require p^e to divide
F(u,v),G2(u,v) and p^(e+1) not to divide F(u,v).
The quotient F(u,v)/p^e must have the same cubic-unit class as
d/p^e. Scaling the representative by a unit multiplies the cubic
form by the cube of that unit; the quadratic form scales by its
square. The product rV is invariant under this scaling. For the
primes 3 and 29, enforce the additional necessary condition on
X=(P0+rV)/29: all three X_i = 2 modulo 3, and
P0+rV = 0 modulo 29. The former follows because the only way to
sum three cubes to 114 modulo 9 is -1-1-1.

For p=3 use unit classes modulo 9, represented by
min(t mod 9, -t mod 9); when p is 1 modulo 3 use
t^((p-1)/3) modulo p; otherwise the cubic-unit class is trivial.
The finite class supersets verified by Lean are:

| p | e | allowed classes |
|---:|---:|---|
| 2 | 0 | 1 |
| 2 | 1,2,3 | none |
| 3 | 0 | 1 |
| 7 | 0 | 4 |
| 19 | 0 | 1,7,11 |
| 19 | 1 | 7 |
| 19 | 2 | none |
| 29 | 0 | 1 |
| 29 | 1,2 | none |

For positive e, the code starts with all common roots modulo p and
lifts those roots through the required powers, then tests the next
digit to determine the valuation and quotient. The Lean computations
verify that all representatives passing the tests have one of the
listed classes. Thus these tables are necessary conditions, not
assertions of local solubility.

Starting from 2304 divisors and applying the five tables gives
the counts 576, 192, 64, 30, 8. The surviving set is

```text
D={1349,1161323,5138999,82453933,192575161,364868929,
   13672836431,18416877859}.
```

Every d in D is squarefree and coprime to 143425.

## 3. Necessary principal ideal

Let K=Q(xi), where xi satisfies the monic irreducible polynomial

```text
Q(T)=T^3+T^2+4407278594T+94884494877500.
```

The polynomial is irreducible modulo 41 (it is a cubic with no root
there), so K has degree three. Define

```text
A=143425,
theta=(-xi^2+38037xi-5854130000)/14925.
```

Exact verification establishes the field discriminant
-657115901532037413851, signature (1,1), the relation

```text
theta^3+586122theta^2+65466628100theta+4912290473250000=0,
```

and the base ideal norm N((A,theta))=A^2. In particular, theta is
an algebraic integer and generates this cubic field: its minimal
polynomial has degree dividing 3, so if it were rational the displayed
monic cubic would have a rational root; it cannot be rational, since
the quadratic expression for it in xi has nonzero quadratic coefficient.

For (a,b) with F(a,b)=d, the norm identity is

```text
N_{K/Q}(Aa-theta b) = -A^2 F(a,b).
```

For each prime p dividing d, F and G2 must both vanish modulo p.
Since p is coprime to A, b must be a unit modulo p, and the possible
slope t=a/b mod p is unique. The exact finite checks give:

| p | slope t | At mod p |
|---:|---:|---:|
| 19 | 12 | 4 |
| 47 | 38 | 30 |
| 71 | 11 | 55 |
| 131 | 45 | 17 |
| 4909 | 1494 | 4009 |
| 39229 | 37230 | 18186 |
| 24709 | 14360 | 13723 |

Put J=(A,theta) and P_p=(p,theta-(At mod p)).
The exact ideal norm calculation proves N(P_p)=p, hence P_p is prime.
The element Aa-theta b is in both J and every P_p for p dividing d.
These ideals are pairwise coprime because their norms are pairwise
coprime. Therefore their product divides the principal ideal generated
by the element. Both ideals have the same norm A^2*d, so

```text
(Aa-theta b)=H_d, where H_d=J * product_{p|d} P_p.
```

In particular H_d must be principal.

## 4. Exact compact certificates and the Kummer obstruction

The frozen data in `pari/compact-data.gp` stores algebraic elements
as products of rational polynomials in xi with signed integral
exponents. This keeps unit coefficients manageable.

The exact ideal verifier proves, by prime ideal factorizations,

* (U)=(1) for the stored compact unit U;
* (alpha_d)=H_d^42 for all eight stored elements alpha_d.

These are identities of fractional ideals in the exact maximal order,
verified independently of any computed class group. Integer
factorizations are required to be proven, rather than probable-prime
factorizations. The verifier uses nfinit and exact ideal operations;
it does not call bnfinit, bnfisprincipal or bnfcertify.

Fix one candidate, and choose ell=7 except for d=13672836431,
where ell=3. The field has signature (1,1), so Dirichlet's unit
theorem gives rank one. Its roots of unity are only +/-1, since
it has a real embedding, and both are ell-th powers for these odd
primes.

At a degree-one prime of residue field F_p, with ell dividing p-1,
the ell-th power symbol of a local unit z is z^((p-1)/ell).
The compact factors are reduced modulo ell in their exponents;
the remaining factors have nonzero residues at the witness places,
so they define the same power-residue class as the original
products. The stored unit has nontrivial symbol at the chosen primes,
and therefore is not an ell-th power. In a rank-one unit group
this implies that its class generates the entire unit group modulo
ell-th powers.

If H_d=(beta), the exact ideal equality implies
alpha_d=beta^42*epsilon for a unit epsilon. Because ell divides 42
and the unit group modulo powers is generated by U, there must
exist 0<=k<ell such that alpha_d/U^k is an ell-th power in K.
Its power-residue symbol at every witness place would then have
to be trivial.

For ell=7, use rational primes 1009 and 1051; for ell=3,
use 1009 and 1021. Each has a unique degree-one prime in K.
The corresponding residues of xi are 354, 210 and 832,
respectively. The nontrivial unit symbols are (302,801) for
degree 7 and (374,368) for degree 3. The following exponents
are forced at the two places:

| d | ell | first required k | second required k |
|---:|---:|---:|---:|
| 1349 | 7 | 6 | 2 |
| 1161323 | 7 | 1 | 3 |
| 5138999 | 7 | 4 | 5 |
| 82453933 | 7 | 6 | 5 |
| 192575161 | 7 | 4 | 0 |
| 364868929 | 7 | 2 | 0 |
| 13672836431 | 3 | 2 | 1 |
| 18416877859 | 7 | 6 | 4 |

All exponents are understood modulo ell. The Lean kernel verifies
the symbols by reducing every compact rational factor, cross
multiplying numerator and denominator, and checking the powers.
It also proves that there is no compatible exponent for any row.
Hence all eight ideals H_d are nonprincipal, a contradiction.

This proves the asserted tangent-plane exclusion, subject only to
the usual correctness of the exact arithmetic verifier and the
conventional mathematical argument. There is no GRH/BSD hypothesis.
There is no global conclusion for the three-cubes equation at 114.
