# Roadmap: elliptic curve torsor points, part V: one Galois field for all requests, and the reduction of finite Tate–Shafarevich groups over ℚ to seeds

**Summary.** The end goal this part serves is the finiteness of the Tate–Shafarevich group of every abelian variety over a number field, the statement that TateShafarevichFiniteness formulates and reduces to a period bound. This part reaches its case of elliptic curves over ℚ given one named hypothesis, (H2) below: composed with the approximation theorem of EllipticCurveTorsorPointsPartIV and with the reduction to unbounded periods of EllipticCurveTorsorPoints, its headline derives the finiteness of Ш(W/ℚ) for every elliptic curve W over ℚ from (H2), and nothing here proves (H2).

The objects live on a metrized theta model E of an elliptic curve over ℚ, a large parameter u with scales P = X^100, D, d, W and the group Γ = (ℤ/D)², and number fields K inside ℂ, Galois over ℚ. An *arena* over K fixes a working prime p of good reduction, unramified in K, a unit θ of K, an exceptional set of primes of small total ramification, the inclusion E[D] ⊆ E(K) with Γ ≅ E[D], and an action of Gal(K/ℚ) on Γ constant along inertia. A *switch* attaches to each σ ∈ Gal(K/ℚ) points of E(K) of small height, with a torsion pole. *SeedOutput(E, u)* says that some K carries an arena and offsets at p for which every request is realised by a switch on a large share of the embeddings of K into ℂ_p and of the σ.

Headline theorems:

- *One field for all requests.* Let S be a finite set of primes containing 5, outside which E has good reduction and ℚ(E[15], i) is unramified. For all large u, every prime p ∉ S with P ≤ log p ≤ 2P, every nonempty finite family of number fields that contain E[D], are unramified at p and have bounded degree, discriminant and local differents over S, and every finite set Z of algebraic points, some Galois number field K containing the family carries an arena with prime p and the canonical action on Γ, a torsion point b ∈ E(K) such that b and every b + z (z ∈ Z) stay off the reduction kernels at p and at the ramified primes outside S, and, at every prime q ∉ S where a field of the family ramifies, a unit opening K and diffLog(K, q) ≤ 2·(log q + P^110).
- *The reduction to seeds.* If SeedOutput(E, u) fails for all large u, then for some N no twist of E of period m ≥ N is killed by m; hence E has finitely many classes of twists, and Ш_loc(W/ℚ), the classes of H¹(ℚ, W) trivial at ℝ and at every ℚ_p, is finite for every elliptic curve W over ℚ framed on E. If this hypothesis (H2) holds for every E, then Ш_loc(W/ℚ) and Tau Ceti's Ш(W/ℚ) are finite for every elliptic curve W over ℚ.

EllipticCurveTorsorPoints gives the parameters with their edges and tags, heights, twists, division fields, the approximation property and the passage from twists to Ш; EllipticCurveTorsorPointsPartIV proves the approximation property; LocalDifferentsThroughEmbeddings with its Part II gives the arithmetic of number fields read inside ℂ and ℂ_p, on which this part builds the places above a prime, the unit trinomial, unramified enlargements with an opening unit and the normal closure of finitely many fields; EllipticCurveEnvironments with its Part II gives theta models, their coordinates and chord law, their local metrics and good primes.

## How to read the build

Below, Layer 1 defines arenas, switches, the places of a number field above a prime, realisation, prepared offsets and seed outputs. Layer 2 fixes a starter field and a suitable set of primes, the requests of the cube of multiples with the bounds on their scales, the timing of the period, and binary encodings. Layer 3 builds one Galois field for all request fields: a unit from a trinomial with a simultaneous uniformiser, unramified enlargements, the normal closure with its ramification budget, fresh primes, the reduction subgroup at a pad, a torsion pole from two fresh primes, lifts from inertia and the Galois action on Γ, and the stage Wide (3.15). Layer 4 attaches to each request its terms, with their payments, lightness and interpolation, tables and stamps, the catalog of requests and the events at the working prime, with the counting of fractions of embeddings they need. Layer 5 realises seed outputs and deduces the finiteness of Ш_loc(W/ℚ). A closing section compares with the manuscript. Inside the roadmap, 1.2 uses 1.1 and 1.3 uses both; Layer 2 uses 1.1 only through the scales; 3.9 uses 3.8, 3.13 uses 3.9, 3.11 and 3.12, 3.14 uses 1.1, and 3.15 uses 2.4 and 3.9–3.14; Layer 4 uses Layers 1–3; 5.20 uses everything before it.

## Conventions

- **Numbering.** The family cites this part by its filed section numbers §1–§20 with clause letters. Section §n is the section k.n of Layer k:

  | Cited as | Here | Subject |
  | --- | --- | --- |
  | §§1–3 | 1.1–1.3 | scales and arenas; switches; vertical places, realisation, prepared offsets and seed outputs |
  | §§4–7 | 2.4–2.7 | the starter field; requests; timing; encodings and keys |
  | §§8–15 | 3.8–3.15 | the unit trinomial; unramified enlargements; the batch; fresh primes; the reduction subgroup; the torsion pole; lifts and the action; one field |
  | §§16–19 | 4.16–4.19 | terms; tables and stamps; the catalog; events |
  | §20 | 5.20 | realisation and the reduction to seeds |
  | §21 | Relation to the manuscript | the comparison with the manuscript, after Layer 5 |

  "§n(x)" is clause (x) of the section whose minor id is n. 5.20(c) and 5.20(d) are cited by these labels only. The names arena, switch, hit, shift, realise, prepared, SeedOutput, starter, suitable, job, request, scale, timing, encoding, key, root, calm, opens, batch, fee, near, red, pole, source field, centered, ready, Wide, term, table, stamp, catalog, rated, Supplied, success and flash are the collection's, kept so that its formal library can be read against this text.
- **Citations of other roadmaps.** The roadmaps of this family keep their filed section numbers as minor ids, and are cited at those ids with their clause letters:

  | Roadmap | Sections used here |
  | --- | --- |
  | EllipticCurveTorsorPoints (Part I) | 1.1 parameters, horizontal sums, edges and tags; 2.2 points over subfields; 2.3(e) transport of ρ; 2.4 the canonical height; 3.6 twists; 3.7 fields of definition and orbits; 3.9 division fields; 3.10 inertia at good primes; 3.11 ramification of division fields; 3.13 Input, Fine, fractions of embeddings (Often) and the approximation property; 4.14 classes and periods; 4.15 frames; 4.16 Ш_loc and (LE), with 4.16(g) for Tau Ceti's Ш; 4.17 bounded periods |
  | EllipticCurveTorsorPointsPartIV | 1.8(a) monotonicity of fractions of embeddings; 5.21 the approximation property holds |
  | LocalDifferentsThroughEmbeddings | Conventions, inertial elements; 1.1–1.2 fields inside ℂ, restriction, normal closure; 2.3 pads and transport; 2.4 local differents, ur, inertia; 3.5(d)–(e) integrality, embeddings above a prime; 3.8 cofiniteness of Unram, R_K as a sum of diffLog, the class of place data; 3.9 the centre of an embedding |
  | LocalDifferentsThroughEmbeddingsPartII | 1.1 the laws of local differents and their consequences (c); 1.2 inertia orbits ((a), (b), (b′), (f), (h), (i), (k)); 1.3 the laws hold |
  | EllipticCurveEnvironments | §1.1 grids; §§3.8–3.10 the coordinates and the chord law on T², theta models; §4.11 worlds, good primes, metrized theta models |
  | EllipticCurveEnvironmentsPartII | 2.7 the disc function ρ and its laws at a place over a prime; 4.14 δ = ρ at good primes |
  | PressureLawsAndTaggedPackets | Conventions (R_K, Arch K, finite places); §§5.4 and 5.8 in the remark on (H2) |
  | PressureLawsAndTaggedPacketsPartIII | Conventions (Unram, diffLog); §3.6 |

  In prose a section of another roadmap is cited with the section sign. On the lines of needs and in the Dependencies, the roadmaps EllipticCurveTorsorPoints, EllipticCurveTorsorPointsPartIV, LocalDifferentsThroughEmbeddings, LocalDifferentsThroughEmbeddingsPartII and EllipticCurveEnvironmentsPartII are cited by the roadmap's name before each id, without the section sign, and the other roadmaps with it.
- **Parameters.** u is a parameter, the base parameter of EllipticCurveTorsorPoints §1.1(a): a natural number t = t(u) ≥ exp(10^100), with r = 2^t, X = r as a real number, L = 100·log X, A = 2000 and B = 2·10^8; a property holds *for all large u* if it holds for every u with t(u) beyond some bound. Derived: P = X^100, so log P = L; D = 2^(100Bt) = X^(2·10^10) = P^B; d = 2^(10000t) = X^10000 = P^100; W = 2^(6000100t) = X^6000100; Γ = (ℤ/D)²; Box is the set of maps {0, …, d − 1} → {0, …, W − 1}. For o : {0, …, d − 1} → Γ, x ∈ Box, y ∈ Γ and b ∈ {0, …, r − 1}: horiz(o, x) = Σ_i x_i·o_i and tag(o, ε, x, y, b) = Σ_i (x_i + b·ε_i)·o_i + y; an *edge* is a map ε : {0, …, d − 1} → ℤ, not zero, with values in {−1, 0, 1} (EllipticCurveTorsorPoints §1.1(c)). Witness: P^101 = 2^(10100t) and P^103 = 2^(10300t), so the window P^101 ≤ log m ≤ P^103 of 2.6 holds for log m = 2^(10200t).
- **Curves and points.** E is a metrized theta model (EllipticCurveEnvironments §4.11(c)) of y² = x³ + ax + b, with a, b integers; its points form the torus T², written additively. g·P is the action of g ∈ AutC, which applies g to the coordinates x(P), y(P). E(K) is the subgroup of the points fixed by every g fixing K ∈ Amb, and the *algebraic* points are those of E(alg) (EllipticCurveTorsorPoints §2.2). E[n] is the grid G_n, the kernel of multiplication by n (EllipticCurveEnvironments §1.1(b)). A prime p is *good* for E if p ≥ 5 and p ∤ 4a³ + 27b² (EllipticCurveEnvironments §4.11(b)). height(P) is the canonical height (EllipticCurveTorsorPoints §2.4). A *twist* T of E (EllipticCurveTorsorPoints §3.6) has a cocycle c_T, the twisted action g∗P = g·P + c_T(g), centres ctr_T(e) at the pads e, and the points T(K) defined over K for ∗; it is *killed* by m if m·c_T(g) = 0 for every g, and *r-hard* as there. n·T is its scaling, with cocycle n·c_T and centres n·ctr_T, and period(T) the additive order of its class (EllipticCurveTorsorPoints §4.14).
- **The marking of Γ.** mark : Γ → E[D] sends (i, j) to the image of (i/D, j/D) under ℝ² → T²; it is an isomorphism of groups onto E[D] (EllipticCurveEnvironments §1.1(b)). Witness: mark((1, 0)) has order exactly D (EllipticCurveEnvironments §1.1(c)) and mark((D − 1, 0)) = −mark((1, 0)).
- **Fields and pads.** Amb, AutC, alg, "g fixes K", Aut(ℂ/K), the restriction g|_K and the normal closure hull K are those of LocalDifferentsThroughEmbeddings §§1.1–1.2. A *pad* e at p is a field isomorphism ℂ → ℂ_p, with e|_K its restriction to K and padQ e the copy of ℚ_p (LocalDifferentsThroughEmbeddings §2.3); localDiff(K, e), ur e and inertia e are those of LocalDifferentsThroughEmbeddings §2.4; loc(K, e) = K ⊔ ur e and rad(K, e) are those of LocalDifferentsThroughEmbeddingsPartII §1.2(i) and §1.2. At a pad e, ρ_e and δ_e are the disc function and the metric function of E at the world of e (EllipticCurveEnvironmentsPartII §2.7, EllipticCurveEnvironments §4.11(c)). For a number field K, Arch K is the set of ring maps K → ℂ and FinEmb(K, q) that of ring maps K → ℂ_q (PressureLawsAndTaggedPackets, Conventions); R_K = log|disc K|/[K : ℚ]; Unram(K, q) means q ∤ disc K and diffLog(K, q) = −log|disc K|_q/[K : ℚ] (PressureLawsAndTaggedPacketsPartIII, Conventions). Gal(K/ℚ) is the group of field automorphisms of K; for K Galois over ℚ its elements are also called *branches*. σ is *inertial* at v ∈ FinEmb(K, q) if |v(σx) − v(x)| < 1 for every x ∈ K with |v(x)| ≤ 1 (LocalDifferentsThroughEmbeddings, Conventions). For a real a and a property f of pads at p, Often(K, a, f) means that some finite set s of ring maps K → ℂ_p with a·[K : ℚ] ≤ #s has f(e) at every pad e at p with e|_K ∈ s (the fractions of embeddings of EllipticCurveTorsorPoints §3.13(c)). VPlace(K, p), mk and the weights are defined in 1.3(a). For K ∈ Amb and σ ∈ Gal(K/ℚ), g ∈ AutC *covers* σ if g(x) = σ(x) for every x ∈ K, that is g|_K = σ followed by the inclusion of K in ℂ; 1 covers 1, and if g covers σ and h covers τ, then gh covers στ and g⁻¹ covers σ⁻¹, as both sides agree on K.
- **Lifts.** For each number field K ∈ Amb and σ ∈ Gal(K/ℚ), above(σ) ∈ AutC is an automorphism covering σ, fixed once; one exists because the ring map x ↦ σ(x) from K to ℂ is g|_K for some g ∈ AutC (LocalDifferentsThroughEmbeddings §1.2(b)). The action of 3.14(b), centered arenas (3.15(b)), the branch points of terms (4.16), the transport of stamps (4.17) and the events (4.19) are defined with this family; every theorem here holds for each such family, since the routes use of above(σ) only that it covers σ, and SeedOutput (1.3(d)) does not involve it. Witness for the order of composition: e∘above(σ) applies above(σ) first, and (e∘above(σ))|_K = e|_K∘σ; for K = ℚ(i), p = 5 and σ the conjugation, if e(i) is the root of X² + 1 in ℂ_5 congruent to 2 modulo the maximal ideal, then (e∘above(σ))(i) = e(−i) is the root congruent to 3.
- **Junk values and brackets.** ord(z) is the additive order of z in its group and is 0 when z has infinite order (Mathlib `addOrderOf`). [ℓ] is 1 for ℓ = true and 0 for ℓ = false. log 0 = 0 (Mathlib `Real.log`).
- **Letters.** Edges are written ε (pads are e), arenas 𝒜, switches 𝒮, offsets o, the Γ-valued markers y, the element of Γ of a job γ, a request in general κ (ρ_e is the disc function), the fields of requests F_i; exp(1) is Euler's number. L is the scale 100·log X wherever it appears in a bound (L², L·√L); a field is called L only in 1.1(c) and 3.13. P is the scale X^100, and points are written P_i or with other letters.
- **Statuses.** *T1*: the route written is complete from Mathlib, Tau Ceti, the cited sections of other roadmaps and earlier sections, every inequality written out. *Definitions*: the section defines and proves nothing beyond what it marks T1. A theorem marked T1 restates a declaration of the collection's formal library proved there, at the locators given, except 5.20(c), 5.20(d), the clauses of 1.3(a) on the primes of O_K above p and the size of a class, and 2.5 for a d and a Γ other than those of a parameter (the library states it for the d and Γ of a parameter only); these are argued here from the sections their routes cite. Where the route written here is not the collection's (3.8(e)), the section says so.
- **Sources.** OAI26lib is the collection's formal library at commit 25d68c0, cited by path and declaration name in plain type, with SF = lean/OAI/NumberTheory/ShaFiniteness and Sp = SF/Spec; these are the library's names, not Lean names of this roadmap. OAI26TSF is the manuscript, cited by printed number and page in the closing section only. Both texts are machine-written and unrefereed. Backticked names are Mathlib or Tau Ceti declarations.
- **Words with other meanings.**

  | Here | Not to be confused with |
  | --- | --- |
  | an arena (1.1(b)) | the arenas of ActivationOfProjectedProductsPartIV and the tests and arenas of PressureLawsAndTaggedPacketsPartIII §1.2 |
  | a switch (1.2) | the switches of ObstructionToMixingPartII |
  | a seed output (1.3(d)) | the seed points of EllipticCurveEnvironments and the seed gates of PressureLawsAndTaggedPackets |
  | a job (2.5) | the jobs of EllipticCurveEnvironments §4.13 |
  | a request (2.5) | the rebate of a request of PressureLawsAndTaggedPackets |
  | the batch (3.10) | the batches of PressureLawsAndTaggedPackets |
  | a pole (3.13, 3.15(b)), a torsion point | the pole of a zeta function |
  | the catalog (4.18) | the catalogues of SimultaneousFeasibilityOfPrices |
  | the coarse term ∗ (1.1(a)) | the collection's name for it, the Fekete term |
  | the unit trinomial (3.8), X^n − wX − 1, whose roots are units at a pad where w is integral (3.8(d)) | Mathlib's `Polynomial.IsUnitTrinomial`, a trinomial over ℤ whose three coefficients are units |
  | the local parameter t = x/y (3.12(e)) | the parameter u (Conventions) |

## Layer 1: arenas, switches and prepared offsets

This layer defines the data that the reduction to seeds produces: the scales of the terms of a switch, an arena over a Galois number field with its working prime, unit, exceptional set, D-torsion and action on Γ, the gauge, the hot primes, avoidance of the pole places, following and lightness; switches with hitting and shifting; the vertical places at the working prime, realisation, prepared offsets and the predicate SeedOutput.

### 1.1 Scales of terms and arenas

(a) *Scales.* cap = 2^(100A·t) = X^(100A) = X^200000. The index set of terms is Ind = {∗} ⊔ {0, …, cap − 1}, ∗ being the *coarse term*. d_F = r^5. The *level* of ∗ is d_F and that of every other index is D; the *allowance* of ∗ is X^22 and that of every other index is X^(−50B).

(b) *Arenas.* Let K ∈ Amb be a number field, Galois over ℚ. An *arena* 𝒜 for E, u and K consists of:
- a prime p, good for E, with P ≤ log p ≤ 2P and Unram(K, p);
- an element of K whose square is −1;
- an element θ ∈ K with |v(θ)| = 1 for every prime q and every v ∈ FinEmb(K, q), and |v(θ)| ≤ exp(1) for every v ∈ Arch K;
- a finite set exc of primes, every prime outside it good for E, with Σ_(q ∈ exc) diffLog(K, q) ≤ L²;
- the inclusion E[D] ⊆ E(K), and an isomorphism of groups ι : Γ → E[D];
- a point b₁₅ ∈ E(K) of order 15;
- a map action from Gal(K/ℚ) to the group of additive automorphisms of Γ such that action(σ) = action(τ) whenever q ∉ exc, v ∈ FinEmb(K, q) and στ⁻¹ is inertial at v.

(c) *Gauge, hot primes, avoidance, following and lightness.* For an arena 𝒜 over K:
- the *gauge* of σ ∈ Gal(K/ℚ) is h(σ) = σ⁻¹(θ) ∈ K;
- a prime q is *hot* if q ∉ exc and Unram(K, q) fails;
- a point z ∈ T² *avoids the pole places* if δ_e(2^k·z) = 1 for every prime q that is p or hot, every pad e at q and every k ∈ ℕ;
- for v ∈ FinEmb(K, q), τ ∈ Gal(K/ℚ) and z : Gal(K/ℚ) → T², z *follows* at (v, τ) if there are a pad e at q with e|_K = v∘τ, a field L ∈ Amb containing K, a point A ∈ E(L) and a family g : Gal(K/ℚ) → AutC such that g(τ) fixes L; z(σ) − z(τ) = g(σ)·A − A for every σ with στ⁻¹ inertial at v; and for every x ∈ L with |e(x)| ≤ 1 some f ∈ ℂ[X] whose coefficients c all satisfy |e(c)| ≤ 1 has f(h(σ)) = g(σ)(x) for every σ with στ⁻¹ inertial at v;
- a family of maps z_i : Gal(K/ℚ) → T² (i ∈ Ind) is *light* if Σ_(q ∈ s) diffLog(K, q)·μ_q ≤ P^A for every finite set s of hot primes, where μ_q is the fraction of the v ∈ FinEmb(K, q) for which some i, σ and τ have στ⁻¹ inertial at v and z_i(σ) ≠ z_i(τ).

Locators: OAI26lib SF/Jets/Arena.lean (Param.cap, Param.Index, Param.dF, Param.lvl, Param.allowance; Arena; Arena.h, Arena.Hot, Arena.Avoid, Arena.Follows, Arena.Light), where the index ∗ is the empty option and is called the Fekete term.

*Needs:* EllipticCurveTorsorPoints 1.1; EllipticCurveTorsorPoints 2.2; EllipticCurveEnvironments §§1.1 and 4.11; LocalDifferentsThroughEmbeddings 1.1; LocalDifferentsThroughEmbeddings 1.2; LocalDifferentsThroughEmbeddings 2.3; LocalDifferentsThroughEmbeddings 3.8; PressureLawsAndTaggedPackets (Conventions); PressureLawsAndTaggedPacketsPartIII (Conventions); Mathlib `IsGalois`, `NumberField`, `Polynomial`, `Nat.Primes`.

*Status:* definitions.

**Checks.**

- *No arena over a small field.* An arena over K has a square root of −1 in K and E[D] ⊆ E(K), so ℚ(i) ⊆ K and ℚ(E[D]) ⊆ K (EllipticCurveTorsorPoints §3.9(a)); in particular there is no arena over ℚ.
- *Avoidance is asked at every power of 2.* If 2^k·z = 0 for some k, then δ_e(2^k·z) = δ_e(0) = 0 ≠ 1 (EllipticCurveEnvironments §4.11(d)), so no point killed by a power of 2, 0 included, avoids the pole places; a point of order 6 is killed by no power of 2, its multiples 2^k·z having order 6 or 3. A variant asking δ_e(z) = 1 alone would accept a point of order 2 off the reduction kernel.
- *The arena does not ask θ to open.* θ = 1 satisfies the two conditions on θ in (b); that θ opens K at a prime is asked by readiness (3.15(b)), not by the arena.
- *Lightness without hot primes.* If Unram(K, q) holds for every q ∉ exc, the only s is the empty set, every family is light, and the clause of 1.2 on hot primes is empty.

### 1.2 Switches

Let 𝒜 be an arena over K with prime p, and M a type, the *markers*. A *switch* 𝒮 with markers M consists of:
- integers β_i(m) with |β_i(m)| ≤ r, for i ∈ Ind and m ∈ M;
- points z_i(σ) ∈ E(K), for i ∈ Ind and σ ∈ Gal(K/ℚ), with height(z_i(σ)) at most the allowance of i;
- a point b ∈ E(K) of finite order such that b and b + level(i)·z_i(σ), for every i and σ, avoid the pole places;
- lightness of the family (z_i);
- for every hot prime q, every v ∈ FinEmb(K, q), every τ and every i: either z_i(σ) = z_i(τ) for every σ with στ⁻¹ inertial at v, or z_i follows at (v, τ).

For v ∈ FinEmb(K, p), a branch σ and t : Ind → Γ, 𝒮 *hits* t at (v, σ) if some pad e at p with e|_K = v∘σ has δ_e(z_i(σ) − ι(t_i)) < 1 for every i ∈ Ind. For a set Y, tags a : M → Y and targets sh : M → Γ, 𝒮 *can shift* at (v, σ) with tags a and targets sh if it hits some t at (v, σ) and some map χ : Y → Γ has sh(m) = action(σ)(−Σ_i β_i(m)·t_i) + χ(a(m)) for every m ∈ M.

Locators: OAI26lib SF/Jets/Arena.lean (Switch, Switch.Hit, Switch.CanShift).

*Needs:* 1.1; EllipticCurveTorsorPoints 2.2; EllipticCurveTorsorPoints 2.4; EllipticCurveEnvironments §4.11; LocalDifferentsThroughEmbeddings 2.3.

*Status:* definitions.

**Checks.**

- *One marker.* If M has one element, 𝒮 can shift at (v, σ) exactly when it hits some t there: χ may be the constant map with the required value. A variant asking χ to be additive, with Y = Γ, fails here when the only marker has tag 0 and sh(m) + action(σ)(Σ_i β_i(m)·t_i) ≠ 0.
- *Equal tags force equal shifts.* If a(m) = a(m′), shifting asks sh(m) + action(σ)(Σ_i β_i(m)·t_i) = sh(m′) + action(σ)(Σ_i β_i(m′)·t_i); with injective tags it asks nothing beyond hitting.

### 1.3 Vertical places, realisation, prepared offsets and seed outputs

(a) *Vertical places.* For a number field K ∈ Amb and a prime p, call two ring maps v, w : K → ℂ_p equivalent if |v(x)| = |w(x)| for every x ∈ K. VPlace(K, p) is the set of classes, mk(v) is the class of v, and the weight of a class c is weight(c) = #c/[K : ℚ], the fraction of the ring maps K → ℂ_p that lie in c. Then VPlace(K, p) is finite and nonempty; v ↦ 𝔭_v, the centre of v (LocalDifferentsThroughEmbeddings §3.9(a)), induces a bijection from VPlace(K, p) onto the primes of O_K above p, which is why the classes are called the places of K above p; the class of v has e_𝔭·f_𝔭 = [K_𝔭 : ℚ_p] elements, 𝔭 = 𝔭_v, so that weight(c) = [K_c : ℚ_p]/[K : ℚ]; the weights are positive with sum 1; and for every real function f on VPlace(K, p), Σ_c weight(c)·f(c) is the mean of f(mk(v)) over v ∈ FinEmb(K, p). These statements belong with the fractions of embeddings and the places above a prime that the family plans for LocalDifferentsThroughEmbeddingsPartIII; they are stated and proved here.

In (b) and (c), 𝒜 is an arena over K with prime p.

(b) *Realisation.* Let M be a type, Y a set, ev ⊆ FinEmb(K, p) finite, sh : FinEmb(K, p) → (M → Γ) targets and a : VPlace(K, p) → (M → Y) tags. A switch 𝒮 with markers M *realises* ev with targets sh and tags a if [K : ℚ] ≤ #ev·2X^40, and for every v ∈ ev some set A ⊆ Gal(K/ℚ) with #A ≥ (1 − 1/X)·#Gal(K/ℚ) has: 𝒮 can shift at (v, σ) with tags a(mk(v∘σ)) and targets sh(v), for every σ ∈ A. *Passage to finer tags:* if 𝒮 realises ev with targets sh and tags a, and tags a′ : VPlace(K, p) → (M → Y′) and maps f_c : Y′ → Y have a(c)(m) = f_c(a′(c)(m)) for all c and m, then 𝒮 realises ev with targets sh and tags a′.

(c) *Prepared offsets.* An *offset* is a map o : VPlace(K, p) → ({0, …, d − 1} → Γ). For o, x : M → Box, b : M → {0, …, r − 1}, γ ∈ Γ and ℓ ∈ {true, false}, the *target* is v ↦ (m ↦ horiz(o(mk v), x(m)) + [ℓ]·b(m)·γ). Offsets o are *prepared* if for every edge ε, every γ ∈ Γ, every type M and all maps x : M → Box, y : M → Γ and b : M → {0, …, r − 1}, there is a switch 𝒮 with markers M such that, for each ℓ ∈ {true, false}, 𝒮 realises some ev with that target and the tags c ↦ (m ↦ tag(o(c), ε, x(m), y(m), b(m))).

(d) *Seed outputs.* SeedOutput(E, u) holds if there are a number field K ∈ Amb Galois over ℚ, an arena for E, u and K, and prepared offsets for it.

Route.
- (a) (T1). FinEmb(K, p) has [K : ℚ] elements, ℂ_p being algebraically closed of characteristic 0 (Mathlib `NumberField.Embeddings.card`), so it is finite and nonempty, and the classes partition it: VPlace(K, p) is finite and nonempty, each weight #c/[K : ℚ] is positive, the weights sum to 1, and Σ_c weight(c)·f(c) = (Σ_c #c·f(c))/[K : ℚ] = (Σ_v f(mk(v)))/[K : ℚ]. By LocalDifferentsThroughEmbeddings §3.9(b), v and w are equivalent exactly when 𝔭_v = 𝔭_w, so the class of v determines 𝔭_v and conversely; by LocalDifferentsThroughEmbeddings §3.5(e), the ring maps inducing a prime 𝔭 of O_K above p number e_𝔭·f_𝔭 = [K_𝔭 : ℚ_p] ≥ 1, which gives the surjectivity onto the primes above p and the size of each class.
- (b) The passage (T1): keep the same set A and the same t for each σ ∈ A, and replace χ by χ∘f_c with c = mk(v∘σ); the equations hold because a(c)(m) = f_c(a′(c)(m)).

Locators: OAI26lib SF/Op/VPlace.lean (VPlace, VPlace.mk, VPlace.weight, VPlace.weight_pos, VPlace.sum_weight_mul, VPlace.sum_weight) for (a), where the weight is the fraction of the ring maps in the class; SF/Switches.lean (Switch.Realizes, Switch.Realizes.mono, Arena.Offsets, Arena.target, Arena.Prepared, SeedOutput) for (b)–(d).

*Needs:* 1.1, 1.2; EllipticCurveTorsorPoints 1.1; LocalDifferentsThroughEmbeddings 3.5; LocalDifferentsThroughEmbeddings 3.9; PressureLawsAndTaggedPackets (Conventions); Mathlib `NumberField.Embeddings.card`.

*Status:* (a) definitions, with the properties it states T1; (b) definition, its passage to finer tags T1; (c), (d) definitions.

**Checks.**

- *Mass.* The empty set never realises: [K : ℚ] ≥ 1 > 0 = #∅·2X^40.
- *The passage goes one way.* The tags a′(c)(m) = m, with Y′ = M and f_c = a(c), are finer than every a; with them shifting is hitting, since χ(m) may be chosen as sh(m) − action(σ)(−Σ_i β_i(m)·t_i). So realisation with any tags gives realisation with these, and not conversely.
- *Vertical places of ℚ(i).* At 5, which splits, VPlace has two places of weight 1/2; at 2, which ramifies, and at 3, which is inert, one place of weight 1.
- *No markers.* For M empty, targets and tags are empty maps, and shifting at (v, σ) is hitting some t there.

### Examples

There is no arena over ℚ(i) unless ℚ(E[D]) ⊆ ℚ(i). For the vertical places of ℚ(i) at 2, 3 and 5 the weights are 1, 1 and 1/2, 1/2. A point z of order 3 avoids the pole places as soon as δ_e(z) = 1 at the pads concerned, since 2^k·z = ±z and δ_e is even (EllipticCurveEnvironmentsPartII §4.14(a)).

### Dependencies

1.1 needs EllipticCurveTorsorPoints 1.1 and EllipticCurveTorsorPoints 2.2 (the parameter with its scales, edges and tags; points over subfields), EllipticCurveEnvironments §§1.1 and 4.11, LocalDifferentsThroughEmbeddings 1.1, LocalDifferentsThroughEmbeddings 1.2, LocalDifferentsThroughEmbeddings 2.3 and LocalDifferentsThroughEmbeddings 3.8, and the Conventions of PressureLawsAndTaggedPackets and PressureLawsAndTaggedPacketsPartIII. 1.2 needs 1.1, EllipticCurveTorsorPoints 2.2, EllipticCurveTorsorPoints 2.4, EllipticCurveEnvironments §4.11 and LocalDifferentsThroughEmbeddings 2.3. 1.3 needs 1.1, 1.2, EllipticCurveTorsorPoints 1.1 (horizontal sums, edges and tags), LocalDifferentsThroughEmbeddings 3.5 and LocalDifferentsThroughEmbeddings 3.9 (for (a)), and Mathlib's count of the embeddings of a number field. The first Check of 1.1 also uses EllipticCurveTorsorPoints 3.9, and the Examples use EllipticCurveEnvironmentsPartII 4.14.

## Layer 2: the starter field, requests, timing and encodings

This layer fixes the data that every request shares: a starter field over which the 15-torsion is rational and a suitable finite set of primes; the requests of the cube of multiples with their scales; the timing that ties a parameter u and a working prime to the period of a twist; and binary encodings of the horizontal sums with the keys that write every tag as an integral combination.

### 2.4 The starter field and suitable sets

starter(E) = ℚ(E[15]) ⊔ ℚ(i), the compositum in Amb of the division field of EllipticCurveTorsorPoints §3.9 and ℚ(i); it is a number field containing i, with E[15] ⊆ E(starter(E)). A finite set S of primes is *suitable* for E if 5 ∈ S, and every prime q ∉ S is good for E and has Unram(starter(E), q). Statement: some finite set of primes is suitable for E.

Route (T1). All but finitely many primes are good (EllipticCurveTorsorPoints §2.4(a)), and Unram(starter(E), q) holds for all but finitely many q (LocalDifferentsThroughEmbeddings §3.8(c)); the two finite exceptional sets together with 5 form a suitable set. E[15] ⊆ E(starter(E)) because ℚ(E[15]) ⊆ starter(E) (EllipticCurveTorsorPoints §3.9(a)).

Locators: OAI26lib Sp/Starter.lean (starter, starter_grid, starter_I, Suitable, exists_suitable).

*Needs:* EllipticCurveTorsorPoints 2.4; EllipticCurveTorsorPoints 3.9; EllipticCurveEnvironments §4.11; LocalDifferentsThroughEmbeddings 1.2; LocalDifferentsThroughEmbeddings 3.8.

*Status:* T1.

**Checks.**

- *A curve with complex multiplication.* For a metrized theta model of y² = x³ − x (a = −1, b = 0, 4a³ + 27b² = −4) the good primes are the primes p ≥ 5. For p ≥ 7, ℚ(E[15]) is unramified at p (EllipticCurveTorsorPoints §3.10(c)) and so is ℚ(i); so {2, 3, 5} is suitable, and every suitable set contains 2 and 3, which are not good, and 5.

### 2.5 Requests and their scales

Let d ≥ 1 be an integer and Γ a finite abelian group; from 2.6 on, d and Γ are those of u. A *job* is j = (ε, γ) with ε : {0, …, d − 1} → ℤ an edge (a nonzero map with values in {−1, 0, 1}, EllipticCurveTorsorPoints §1.1(c)) and γ ∈ Γ. The *requests* are the ordinary requests i ∈ {0, …, d − 1}, with scale(i) = 2^i, and the jobs, with scale(ε, γ) = Σ_i ε_i·2^i. Statement: the requests are finitely many, and every request κ has scale(κ) ≠ 0 and |scale(κ)| < 2^d.

Route (T1). There are d ordinary requests and (3^d − 1)·#Γ jobs. For i < d, 1 ≤ 2^i ≤ 2^(d−1) < 2^d. For an edge ε, |Σ_i ε_i·2^i| ≤ Σ_(i<d) 2^i = 2^d − 1; and if i₀ is the least index with ε_(i₀) ≠ 0, then Σ_i ε_i·2^i = 2^(i₀)·(ε_(i₀) + 2m) for an integer m, an odd multiple of 2^(i₀), so it is not 0.

This section belongs with the jobs and requests that the family plans for AbelianTorsorPointsPartVI (a section on jobs, requests and the cube of multiples), which would treat them over the parameters of the abelian case; it is stated and proved here for every d and every finite abelian group Γ.

Locators: OAI26lib Sp/Cube.lean (Job, Requests, bitWeight, Job.weight, scale, scale_bounds).

*Needs:* EllipticCurveTorsorPoints 1.1.

*Status:* T1.

**Checks.**

- *The bound is attained up to one.* The edge with every ε_i = 1 has scale 2^d − 1. For d = 3 the 26 edges have scales ±1, …, ±7, each nonzero.
- *Why edges are nonzero.* The zero map has scale 0; a request of scale 0 would concern 0·T, whose period is 1, and 2.6(b) would fail for it.

### 2.6 Timing

(a) For a finite set S of primes, a parameter u, a prime p and m ∈ ℕ, *timing*(S, u, p, m) means: p ∉ S; P ≤ log p ≤ 2P; p ≤ m; P^101 ≤ log m ≤ P^103.

(b) If timing(S, u, p, m) holds, T is a twist of E with period(T) = m that is killed by m, and κ is a request, then Input(E, S, u, p, m, scale(κ)·T) holds (EllipticCurveTorsorPoints §3.13(a)).

(c) For every finite set S of primes and every property Q of parameters that holds for all large u: for all large m ∈ ℕ there are a parameter u with Q(u) and a prime p with timing(S, u, p, m).

Route (T1).
- (b) The clauses on p and log m are those of timing. scale(κ)·T is killed by m because T is (EllipticCurveTorsorPoints §4.14(e)). Hardness: by EllipticCurveTorsorPoints §4.14(b) it suffices that P^(10B) ≤ period(scale(κ)·T). By EllipticCurveTorsorPoints §4.14(e), m ≤ |scale(κ)|·period(scale(κ)·T) < 2^d·period(scale(κ)·T) (2.5). And 2^d·P^(10B) ≤ m, since log(2^d·P^(10B)) = X^10000·log 2 + 2·10^11·log X ≤ X^10100 = P^101 ≤ log m.
- (c) Put t(m) = ⌊log log m/(10200·log 2)⌋. For large m, t(m) ≥ exp(10^100), the parameter u with t(u) = t(m) satisfies Q and log q < P for every q ∈ S (P tends to infinity along large u, EllipticCurveTorsorPoints §1.1(b)). Then log m ≥ 2^(10200t) ≥ 2^(10100t) = P^101, and log m < 2^(10200(t+1)) ≤ 2^(10300t) = P^103, as t ≥ 102. Bertrand's postulate at n = ⌈e^P⌉ ≥ 512 (P ≥ 7) gives a prime p with n < p ≤ 2n: P ≤ log p, and log p ≤ log(2e^P + 2) ≤ 2P since e^P ≥ 3. So p ∉ S, and p ≤ m because log p ≤ 2P ≤ P^101 ≤ log m.

Locators: OAI26lib Sp/Timing.lean (Timing, Timing.input, timing; the private dyadic and pick_prime).

*Needs:* 2.5; EllipticCurveTorsorPoints 1.1; EllipticCurveTorsorPoints 3.6; EllipticCurveTorsorPoints 3.13; EllipticCurveTorsorPoints 4.14; Mathlib `Nat.exists_prime_lt_and_le_two_mul_eventually`, `Nat.floor`, `Filter.atTop`.

*Status:* T1.

**Checks.**

- *Why t ≥ 102.* The upper bound of (c) uses 10200·(t + 1) ≤ 10300·t, which holds at t = 102 and fails at t = 101; parameters have t ≥ exp(10^100).
- *Bertrand's range.* ⌈e^7⌉ = 1097 ≥ 512, and P = X^100 ≥ 7 for every parameter.
- *The exponent of (b).* log(2^d·P^(10B)) has the leading term X^10000·log 2, while P^101 = X^10100; a request scale up to 2^d costs a factor 2^d in the period, which the window absorbs.

### 2.7 Encodings and keys

(a) *Rows and encodings.* For the d, W, r and Γ of u, a *row* is (i, c, t) with i ∈ {0, …, d − 1}, c ∈ ℤ, |c| ≤ W and t ∈ Γ. A finite family of rows (i_k, c_k, t_k) *encodes* if for every x ∈ Box and y ∈ Γ there are integers β_k with |β_k| ≤ r, Σ_k β_k·c_k·o(i_k) = horiz(o, x) for every o : {0, …, d − 1} → Γ, and Σ_k β_k·t_k = y. An *encoding* for u is a family of rows indexed by {0, …, cap − 1} that encodes. Statement: an encoding for u exists.

(b) *Keys.* For an encoding R and a job j = (ε, γ), put, for o : {0, …, d − 1} → Γ and ℓ ∈ {true, false}: hor_j(o, ℓ)(∗) = [ℓ]·γ and hor_j(o, ℓ)(k) = c_k·o(i_k); ver_j(o)(∗) = Σ_i ε_i·o_i and ver_j(o)(k) = c_k·o(i_k) + t_k. For every type M and all maps x : M → Box, y : M → Γ and b : M → {0, …, r − 1} there are integers β_i(m) (i ∈ Ind, m ∈ M) with |β_i(m)| ≤ r such that, for all o, ℓ and m, horiz(o, x(m)) + [ℓ]·b(m)·γ = Σ_i β_i(m)·hor_j(o, ℓ)(i) and tag(o, ε, x(m), y(m), b(m)) = Σ_i β_i(m)·ver_j(o)(i).

Route (T1).
- (a) Take the rows (i, 2^s, 0) for i < d and s < n = 6000100·t, and the rows (0, 0, 2^s·(1, 0)) and (0, 0, 2^s·(0, 1)) for s < 100·B·t; then pad with rows (0, 0, 0). The count is d·n + 200·B·t ≤ X^10000·6000100·X + 4·10^10·X ≤ X^200000 = cap, as t ≤ X. Every |2^s| ≤ W = 2^n. Binary digits, in {0, 1} and so of absolute value at most r, of each x_i < W = 2^n and of the two coordinates of y, each less than D = 2^(100Bt), give the β_k, with β = 0 on the padding.
- (b) β_∗(m) = b(m) < r, and β_k(m) the coefficients of (a) for x(m) and y(m); then expand tag(o, ε, x, y, b) = horiz(o, x) + b·Σ_i ε_i·o_i + y.

Compare: the family plans encodings and keys of the same shape, over the parameters of the abelian case, for AbelianTorsorPointsPartVI.

Locators: OAI26lib Sp/Encoding.lean (Row, Encodes, Encoding, encoding; the private pad_encoding and binary); Sp/Keys.lean (Job.shift, Encoding.hor, Encoding.ver, Encoding.keys).

*Needs:* 1.1; 2.5; EllipticCurveTorsorPoints 1.1.

*Status:* T1.

**Checks.**

- *The count.* For every parameter, d·n + 200·B·t ≤ X^10001·6000100 + 4·10^10·X, far below cap = X^200000; the exponent 200000 = 100A is the one of 1.1(a).
- *Zero markers.* For x = 0 and y = 0, the coefficients β_k = 0 work in (a), and in (b) only β_∗(m) = b(m) survives.

### Examples

For the curve y² = x³ − x the set {2, 3, 5} is suitable. For d = 3 the scales of the 26 edges are ±1, …, ±7. A parameter with t = t(m) meets the window of 2.6 for log m = 2^(10200t).

### Dependencies

2.4 needs EllipticCurveTorsorPoints 2.4 and EllipticCurveTorsorPoints 3.9, LocalDifferentsThroughEmbeddings 1.2 and LocalDifferentsThroughEmbeddings 3.8, and EllipticCurveEnvironments §4.11. The Check of 2.4 also uses EllipticCurveTorsorPoints 3.10. 2.5 needs EllipticCurveTorsorPoints 1.1 (edges). 2.6 needs 2.5, EllipticCurveTorsorPoints 1.1, EllipticCurveTorsorPoints 3.6, EllipticCurveTorsorPoints 3.13 and EllipticCurveTorsorPoints 4.14, and Bertrand's postulate in Mathlib. 2.7 needs 1.1, 2.5 and EllipticCurveTorsorPoints 1.1 (horizontal sums, edges and tags).

## Layer 3: one Galois field for all requests

This layer builds, for finitely many request fields at once, one Galois number field with a centered arena: the unit trinomial and the simultaneous uniformiser behind the unit θ, unramified enlargements with an opening unit, the normal closure of the request fields with its ramification budget, fresh primes whose division fields are cheap at a given finite set, the reduction subgroup at a pad and the avoidance it gives, a torsion pole from two fresh primes, lifts from inertia and the Galois action on Γ, and the stage Wide (3.15(d)), the headline of the layer.

### 3.8 The unit trinomial and the simultaneous uniformiser

An element x of a commutative ring is a *root* for (n, w), with n ∈ ℕ and w in the ring, if x^n = w·x + 1.

(a) A ring map f carries a root x for (n, w) to a root f(x) for (n, f(w)).

(b) If w ∈ alg and n > 1, some root for (n, w) lies in alg.

(c) If x ∈ ℂ is a root for (n, w), n > 1 and |w| + 1 ≤ exp(n − 1), then |x| ≤ exp(1).

(d) Let x ∈ ℂ_p be a root for (n, w) with n > 1 and |w| ≤ 1. Then |x| = 1. If moreover |w| < 1, p ∤ n and y ∈ ℂ_p is a second root for (n, w) with |x − y| < 1, then x = y.

(e) (*Simultaneous uniformiser.*) For every number field K ∈ Amb, Galois over ℚ, and every finite set S of primes there are w ∈ K and a real number C with |e(w)| ≤ 1 at every pad e at every prime, |e(w)| = rad(K, e) at every pad e at every prime of S, and |g(w)| ≤ C for every g ∈ AutC.

These statements belong with the auxiliary Galois fields that the family plans for LocalDifferentsThroughEmbeddingsPartIII; they are stated and proved here. 3.9(b) uses all five.

Route (T1).
- (a) Apply f to x^n = w·x + 1.
- (b) alg is algebraically closed (Mathlib `algebraicClosure`, `IsAlgClosed`), and X^n − w·X − 1 has degree n ≥ 2 over it, so it has a root in alg (Mathlib `IsAlgClosed.exists_root`).
- (c) If |x| > exp(1) > 1, then |x|^n = |w·x + 1| ≤ |w|·|x| + 1 < (|w| + 1)·|x| ≤ exp(n − 1)·|x| < |x|^(n−1)·|x| = |x|^n, which is absurd.
- (d) If |x| > 1, then |x^n| > |x| ≥ max(|w·x|, 1) ≥ |w·x + 1|, against x^n = w·x + 1. If |x| < 1, then |x^n − 1| = |w·x| < 1, so |x^n| = 1, against |x^n| < 1. So |x| = 1, and likewise |y| = 1. Now x^n − y^n = (x − y)·Σ_(k<n) x^(n−1−k)·y^k, and each term of the sum is congruent to y^(n−1) modulo {z : |z| < 1}, as |x − y| < 1; so the sum has the absolute value |n·y^(n−1)| = 1, p not dividing n. Hence |x − y| = |x^n − y^n| = |w·(x − y)| = |w|·|x − y|, and |w| < 1 forces x = y.
- (e) For each prime 𝔭 of O_K above a prime of S choose a pad e_𝔭 whose restriction to K has centre 𝔭 (every prime above p is the centre of some ring map K → ℂ_p, LocalDifferentsThroughEmbeddings §3.5(e), and every such map is the restriction of a pad, LocalDifferentsThroughEmbeddings §1.2(b)), and a uniformiser x_𝔭 ∈ O_K of K at e_𝔭, so that |e_𝔭(x_𝔭)| = rad(K, e_𝔭) (LocalDifferentsThroughEmbeddingsPartII §1.2(a)). Every z ∈ 𝔭 has |e_𝔭(z)| < 1, hence |e_𝔭(z)| ≤ rad(K, e_𝔭) (§1.2(a) there); so every element of 𝔭², a sum of products of two elements of 𝔭, has |e_𝔭(·)| ≤ rad(K, e_𝔭)² < rad(K, e_𝔭). The Chinese remainder theorem in the Dedekind domain O_K, for the finitely many distinct maximal ideals 𝔭 (Mathlib `IsDedekindDomain.exists_forall_sub_mem_ideal` with exponent 2), gives w ∈ O_K with w − x_𝔭 ∈ 𝔭² for every 𝔭. Then |e(w)| ≤ 1 at every pad e (LocalDifferentsThroughEmbeddings §3.5(d)). Let e be a pad at p ∈ S and 𝔭 the centre of e|_K. Then |e(·)| = |e_𝔭(·)| on K (LocalDifferentsThroughEmbeddings §3.9(b)), so |e(w − x_𝔭)| < |e(x_𝔭)| = rad(K, e_𝔭), and |e(w)| = rad(K, e_𝔭) by the ultrametric inequality; and rad(K, e) = rad(K, e_𝔭), as idx(K, e) and idx(K, e_𝔭) are both the ramification index of 𝔭 (LocalDifferentsThroughEmbeddingsPartII §1.2(b′)(i)). Finally g(w) depends only on g|_K, one of the [K : ℚ] ring maps K → ℂ (LocalDifferentsThroughEmbeddings §1.2(b)–(c)), and C is the largest of the values |σ(w)| over them. The route does not use that K is Galois over ℚ.

Compare: for S = {p}, (e) is PressureLawsAndTaggedPacketsPartIII §3.6(d′), an element of O_K of valuation 1 at every prime above p, with rad(K, e) = p^(−1/e_𝔭) by LocalDifferentsThroughEmbeddingsPartII §1.2(b′)(i); (e) runs the same Chinese remainder argument over all the primes of S at once. The route of (c) uses only the triangle inequality, so (c) holds over every normed field; that of (d) uses only the ultrametric inequality and |n| = 1, so (d) holds over every field with an ultrametric absolute value, with |n| = 1 in place of p ∤ n.

Locators: OAI26lib Sp/Trinomial.lean (Root, Root.eq, Root.map, exists_root, Root.arch, Root.unit, cp_pow_diff, Root.unique) and Sp/Uniform.lean (rad_eq, simultaneous).

*Needs:* LocalDifferentsThroughEmbeddings 1.2; LocalDifferentsThroughEmbeddings 3.5; LocalDifferentsThroughEmbeddings 3.9; LocalDifferentsThroughEmbeddingsPartII 1.2; Mathlib `algebraicClosure`, `IsAlgClosed.exists_root`, `IsDedekindDomain.exists_forall_sub_mem_ideal`, `PadicComplex`.

*Status:* (a)–(e) T1. The collection proves (e) through the approximation at finitely many places, whose route passes through the instance of the class of place data (LocalDifferentsThroughEmbeddings §3.8(b)), which LocalDifferentsThroughEmbeddings §3.8(g) proves; the route of (e) written here, by the Chinese remainder theorem, uses no class.

**Checks.**

- *(d) needs p ∤ n.* In ℂ_2, with w = 0 and n = 2, the roots 1 and −1 of X² − 1 are distinct with |1 − (−1)| = |2| = 1/2 < 1; here |w| < 1, and only the hypothesis p ∤ n fails.
- *(d) needs |w| < 1 for uniqueness.* In ℂ_5, with w = 1 and n = 2, the roots (1 ± √5)/2 of X² − X − 1 are units, distinct, with |x − y| = |√5| = 5^(−1/2) < 1; here 5 ∤ 2, and only |w| < 1 fails.
- *The hypothesis of (c) matters.* For n = 2 and w = 10, |w| + 1 = 11 > exp(1), and the root (10 + √104)/2 ≈ 10.099 of X² − 10X − 1 exceeds exp(1). At w = exp(1) − 1, where |w| + 1 = exp(1) = exp(n − 1), the larger root is (w + √(w² + 4))/2 ≈ 2.1775 ≤ exp(1).
- *(e) asks every place above each prime of S.* For K = ℚ(i) and S = {2, 5}, rad(K, e) is 2^(−1/2) at the pads at 2 (ramified) and 1/5 at the pads at 5 (split). w = 5·(1 + i) works: |5| = 1 and |1 + i| = 2^(−1/2) at 2, |5| = 1/5 and |1 + i| = 1 at both places above 5. The element 2 + i, a uniformiser at one place above 5, has |e(2 + i)| = 1 at the pads of the other, since (2 + i)(2 − i) = 5 and 2 − i is a uniformiser there.

### 3.9 Calm extensions and the unit

For number fields K ⊆ L in Amb and a prime p, L is *calm* over K at p (unramified over K at p) if every g ∈ inertia e that fixes K fixes L, for every pad e at p; an element θ ∈ ℂ *opens* K at p if some n ∈ ℕ makes g(θ)^n − 1, for every pad e at p and every g ∈ AutC, an element of loc(K, e) with |e(g(θ)^n − 1)| = rad(K, e).

(a) If L is calm over K at p, then rad(L, e) = rad(K, e) at every pad e at p, θ opens L at p whenever it opens K at p, Unram(L, p) holds whenever Unram(K, p) does, and diffLog(L, p) ≤ diffLog(K, p).

(b) For every number field K₀ ∈ Amb Galois over ℚ and every finite set T of primes there are a number field K₁ ⊇ K₀ in Amb, Galois over ℚ, calm over K₀ at every q ∈ T, and θ ∈ K₁ opening K₁ at every q ∈ T, with |e(θ)| = 1 at every pad e at every prime and |g(θ)| ≤ exp(1) for every g ∈ AutC. 3.15 applies it to the batch K₀ of the request fields and the set T of its route.

These statements belong with the auxiliary Galois fields that the family plans for LocalDifferentsThroughEmbeddingsPartIII; they are stated and proved here.

Route (T1).
- (a) K ⊆ L gives stab(L, e) ≤ stab(K, e) (LocalDifferentsThroughEmbeddingsPartII §1.2), and calmness gives the reverse inclusion; so idx(L, e) = idx(K, e) and rad(L, e) = rad(K, e). If n witnesses that θ opens K at p, each g(θ)^n − 1 lies in loc(K, e) ⊆ loc(L, e) and has |e(g(θ)^n − 1)| = rad(K, e) = rad(L, e), so n witnesses that θ opens L at p. Calmness is the hypothesis of law 4 of LocalDifferentsThroughEmbeddingsPartII §1.1(a), which gives localDiff(L, e) ≤ localDiff(K, e) at every pad e at p; so Unram(L, p) follows from Unram(K, p) by §1.1(c) there, and diffLog(L, p) ≤ diffLog(K, p) by §1.2(f) there with c = 0.
- (b) *The radius at a Galois field.* For a number field K Galois over ℚ, rad(K, ·) takes one value at all pads at a prime q. Fix a pad e at q; every pad at q is e∘z with z = e⁻¹∘e′ ∈ AutC. ur(e∘z) = z⁻¹(ur e), as padQ(e∘z) = z⁻¹(padQ e) and z⁻¹ permutes the roots of unity of order prime to q (LocalDifferentsThroughEmbeddings §§2.3(a) and 2.4(b)); so inertia(e∘z) = z⁻¹·inertia(e)·z, and z(K) = K (LocalDifferentsThroughEmbeddings §1.2(e)) gives stab(K, e∘z) = z⁻¹·stab(K, e)·z, of the same index.
- *The construction.* Take w and C of 3.8(e) for K₀ and T; a prime n larger than every prime of T with C + 1 ≤ exp(n − 1) (Mathlib `Nat.exists_infinite_primes`); a root θ ∈ alg for (n, w) (3.8(b), w ∈ K₀ ⊆ alg by LocalDifferentsThroughEmbeddings §1.2(a)); and K₁ = hull(K₀ ⊔ ℚ(θ)), a number field Galois over ℚ containing K₀ and θ (LocalDifferentsThroughEmbeddings §1.2(a), (e)).
- *Sizes.* For every pad e, e(θ) is a root for (n, e(w)) with |e(w)| ≤ 1, so |e(θ)| = 1 (3.8(a), (d)); for g ∈ AutC, g(θ) is a root for (n, g(w)) with |g(w)| + 1 ≤ C + 1 ≤ exp(n − 1), so |g(θ)| ≤ exp(1) (3.8(c)).
- *Calm.* Let q ∈ T, e a pad at q and g ∈ inertia e fixing K₀. K₁ is the compositum of the fields z(K₀ ⊔ ℚ(θ)) = K₀ ⊔ ℚ(z(θ)), z ∈ AutC (LocalDifferentsThroughEmbeddings §1.2(e)), so it suffices that g fixes every z(θ). Both z(θ) and g(z(θ)) are roots for (n, z(w)), as g fixes z(w) ∈ K₀ (3.8(a)); |e(g(z(θ))) − e(z(θ))| < 1 by law 2 of LocalDifferentsThroughEmbeddingsPartII §1.1(a), since z(θ) ∈ alg ⊆ padAlg e and |e(z(θ))| = 1; and |e(z(w))| = rad(K₀, e∘z) = rad(K₀, e) < 1 (3.8(e) at the pad e∘z, and the radius at a Galois field), with q ∤ n. So 3.8(d), applied in ℂ_q to the roots e(z(θ)) and e(g(z(θ))) for (n, e(z(w))), gives e(g(z(θ))) = e(z(θ)), and g(z(θ)) = z(θ) as e is injective.
- *Opening.* For a pad e at q ∈ T and g ∈ AutC, g(θ)^n − 1 = g(w)·g(θ) lies in K₁ ⊆ loc(K₁, e), and |e(g(w))|·|e(g(θ))| = rad(K₀, e∘g)·1 = rad(K₀, e) = rad(K₁, e), by 3.8(e) at the pad e∘g, the radius at a Galois field, and (a) for K₁ calm over K₀ at q.

Locators: OAI26lib Sp/Theta.lean (Calm, Opens, Calm.rad_eq, Calm.opens, Calm.unram, Calm.cost, fixes_conj, fixes_hull_iff, theta; the private exponent).

*Needs:* 3.8; LocalDifferentsThroughEmbeddings 1.2; LocalDifferentsThroughEmbeddings 2.3; LocalDifferentsThroughEmbeddings 2.4; LocalDifferentsThroughEmbeddingsPartII 1.1; LocalDifferentsThroughEmbeddingsPartII 1.2; LocalDifferentsThroughEmbeddingsPartII 1.3; Mathlib `Nat.exists_infinite_primes`.

*Status:* (a), (b) T1. The collection's route of (b) passes through its route of 3.8(e), and so through the instance of the class of place data, which LocalDifferentsThroughEmbeddings §3.8(g) proves; the routes written here use no class.

**Checks.**

- *Calm and not calm.* ℚ(i) is not calm over ℚ at 2: ℚ₂(i) is ramified over ℚ₂, so i ∉ ur e and some element of inertia e moves i, while every element fixes ℚ; consistently, diffLog(ℚ(i), 2) = log 2 > 0 = diffLog(ℚ, 2). At 5, e(i) ∈ ℚ₅ as 5 ≡ 1 modulo 4, so i ∈ padQ e ⊆ ur e is fixed by inertia e: ℚ(i) is calm over ℚ at 5, and diffLog(ℚ(i), 5) = 0.
- *Opening asks the radius at every pad.* Over K = ℚ(i) at 5, an element θ with θ^n − 1 = 2 + i fails the condition already at g = 1: |e(2 + i)| is 1/5 = rad(K, e) at the pads above one place over 5 and 1 at the pads above the other. A variant asking the radius at one pad only would accept it.

### 3.10 The batch and its budget

For a number field F ∈ Amb and a finite family of number fields F_i in Amb, batch(F, (F_i)) = hull(F ⊔ ⨆_i F_i) is the normal closure in ℂ of their compositum (LocalDifferentsThroughEmbeddings §1.2(e)), a number field Galois over ℚ containing F and every F_i. 3.15 takes F = starter(E) (2.4).

(a) If a real number c bounds localDiff(F, e) and every localDiff(F_i, e) at every pad e at a prime q, then diffLog(batch(F, (F_i)), q) ≤ 2c.

(b) If Unram(F, q) and every Unram(F_i, q) hold, so does Unram(batch(F, (F_i)), q).

These statements belong with the auxiliary Galois fields that the family plans for LocalDifferentsThroughEmbeddingsPartIII; they are stated and proved here.

Route (T1). Write M = F ⊔ ⨆_i F_i, a number field, and B = hull M, the compositum of the finitely many fields z(M) = z(F) ⊔ ⨆_i z(F_i), z ∈ AutC, a number field Galois over ℚ (LocalDifferentsThroughEmbeddings §1.2(a), (e)).
- (a) c ≥ localDiff(F, e) ≥ 0 by law 3 of LocalDifferentsThroughEmbeddingsPartII §1.1(a). Fix a pad e at q; as B is Galois, diffLog(B, q) = localDiff(B, e) (law 9 there). If localDiff(B, e) = 0 there is nothing to prove. Otherwise LocalDifferentsThroughEmbeddingsPartII §1.2(h) gives g ∈ inertia e not fixing B with localDiff(B, e) ≤ 2·localDiff(K′, e) for every number field K′ ⊆ B that g does not fix. As g does not fix B, it does not fix some z(F) or some z(F_i) (LocalDifferentsThroughEmbeddings §1.1(e)); for that field K′, localDiff(K′, e) is localDiff(F, e∘z) or localDiff(F_i, e∘z) (law 8 there), at most c, e∘z being a pad at q. So diffLog(B, q) ≤ 2c.
- (b) By law 10 of LocalDifferentsThroughEmbeddingsPartII §1.1(a), Unram(F, q) and the Unram(F_i, q) make c = 0 a bound in (a), so diffLog(B, q) ≤ 0. Then localDiff(B, e′) = diffLog(B, q) ≤ 0 at every pad e′ at q (law 9), so localDiff(B, e′) = 0 (law 3), and law 10 gives Unram(B, q).

Locators: OAI26lib Sp/Closure.lean (batch, base_le, batch_le, batch_bound, batch_unram).

*Needs:* LocalDifferentsThroughEmbeddings 1.1; LocalDifferentsThroughEmbeddings 1.2; LocalDifferentsThroughEmbeddingsPartII 1.1; LocalDifferentsThroughEmbeddingsPartII 1.2; LocalDifferentsThroughEmbeddingsPartII 1.3.

*Status:* (a), (b) T1.

**Checks.**

- *More than c, at most 2c.* Let F = ℚ(2^(1/3)), no further field, and q = 3. The polynomial (x − 1)³ − 2 = x³ − 3x² + 3x − 3 is Eisenstein at 3, so 3 is totally ramified in F, ℤ[2^(1/3)] is maximal at 3, the different exponent at 3 is v₃(disc(X³ − 2)) = v₃(−108) = 3, and localDiff(F, e) = (3/3)·log 3 = log 3 = c at every pad at 3. The batch is hull F = ℚ(2^(1/3), ζ₃), in which 3 is totally ramified of index 6, the quadratic step ℚ₃(2^(1/3), ζ₃)/ℚ₃(2^(1/3)) being tame; its different exponent is 1 + 2·3 = 7, so diffLog(batch, 3) = (7/6)·log 3, more than c and at most 2c. A variant with c in place of 2c fails here.

### 3.11 Fresh primes

For a finite set S of primes put b_S = Π_(q ∈ S) q (so b_∅ = 1), a_S = b_S·(b_S + 2) and, for a prime q, fee(S, q) = log q + log(a_S²). Statement: for finite sets S ⊆ T of primes there is a prime l ∉ T with l > 2 such that diffLog(ℚ(E[l^k]), q) ≤ fee(S, q) for every k ∈ ℕ and every q ∈ S.

Route (T1). Write b = b_S and a = a_S. b + 1 is prime to a² (it is prime to b and to b + 2). Dirichlet's theorem gives a prime l > max T + b + 2 with l ≡ b + 1 modulo a², so l ∉ T, l > 2 and v = l − 1 = b + a²·s for some s ∈ ℕ. Then #GL₂(ℤ/l) = (l² − 1)(l² − l) = v²·(v + 2)·l divides (v(v + 2))²·l, and v(v + 2) = a·δ with δ = 1 + a·s·(v + b + 2), which is ≡ 1 modulo every q dividing b. Let q ∈ S; then q ≠ l, as l ∉ T ⊇ S. By EllipticCurveTorsorPoints §3.11(b), diffLog(ℚ(E[l^k]), q) ≤ log q − log‖[ℚ(E[l]) : ℚ]‖_q, and [ℚ(E[l]) : ℚ] divides #GL₂(ℤ/l) (EllipticCurveTorsorPoints §3.9(b)), so ‖[ℚ(E[l]) : ℚ]‖_q ≥ ‖a²·δ²·l‖_q = ‖a²‖_q ≥ 1/a²; hence the bound log q + log(a²) = fee(S, q).

Locators: OAI26lib Sp/Fresh.lean (prime_not_dvd, fee, fresh; the private gl₂ and cost); SF/Twist/GridBounds.lean (diffLog_gridField_pow), for the bound of EllipticCurveTorsorPoints §3.11(b).

*Needs:* EllipticCurveTorsorPoints 3.9; EllipticCurveTorsorPoints 3.11; Mathlib `Nat.forall_exists_prime_gt_and_modEq`, `Matrix.card_GL_field`, `ZMod`.

*Status:* T1.

**Checks.**

- *S = {2, 3}.* b = 6, a = 48, a² = 2304, and the residue is 7, itself a prime, which the route's bound l > max T + b + 2 = 11 (for T = S) excludes. The prime 7 satisfies the statement nonetheless, by the argument of the route at s = 0: v = 6, v(v + 2) = 48 = a, and #GL₂(ℤ/7) = 2016 divides 48²·7 with quotient v + 2 = 8; the bound belongs to the route, not to the statement. The first prime of the progression beyond the bound is l = 7 + 2304 = 2311, with s = 1, v = 2310, v(v + 2) = 5340720 = 48·111265 and δ = 111265, prime to 6. #GL₂(ℤ/2311) = 28510953055200 divides (v(v + 2))²·2311 with quotient v + 2 = 2312. At q = 2, −log‖a²‖_2 = 8·log 2 ≈ 5.545 ≤ log 2304 ≈ 7.742, and fee(S, 2) ≈ 8.436.
- *S empty.* b = 1, a = 3 and the residue 2 modulo 9; the statement only asks l ∉ T and l > 2.
- *k = 0.* ℚ(E[1]) = ℚ has diffLog 0 ≤ fee(S, q).

### 3.12 The reduction subgroup and avoidance

For a pad e at p, near(e) = {P ∈ T² : ρ_e(P) < 1}. It is a subgroup of T², since ρ_e(0) = 0 and ρ_e is even and ultrametric (EllipticCurveEnvironmentsPartII §2.7(a)–(b)); red_e : T² → T²/near(e) is the quotient map. By EllipticCurveEnvironmentsPartII §2.7(a), near(e) consists of 0 and the points P ≠ 0 with |e(x(P))| > 1.

(a) red_e(x) = red_e(y) if and only if ρ_e(x − y) < 1.

(b) If p ∤ n and x ∈ E[n], then ord(red_e(x)) = ord(x).

(c) For a finite set Z of algebraic points and a finite set S of primes there is n₀ ∈ ℕ with ord(red_e(z)) ≤ n₀ for every z ∈ Z and every pad e at every prime of S.

(d) Let l ≠ l′ be primes greater than 2, n₀ ∈ ℕ, x and y points of orders l^(n₀) and l′^(n₀), q a prime, e a pad at q and z a point with ord(red_e(z)) ≤ n₀. Then ρ_e(2^k·(x + y + z)) = 1 for every k ∈ ℕ.

(e) (*Separation of torsion of order prime to p.*) Let e be a pad at a prime p and n ∈ ℕ with p ∤ n. If P ∈ T² has ρ_e(P) < 1, then ρ_e(n·P) = ρ_e(P). Hence every nonzero point of E[n] has ρ_e = 1.

(e) is a statement on theta models at a pad at any prime, with no hypothesis of good reduction; it belongs with the local parameter and the separation of torsion that the family plans for EllipticCurveEnvironmentsPartIII, and it is stated and proved here. (b) uses it.

Route (T1).
- (a) red_e(x) − red_e(y) = red_e(x − y), which is 0 exactly when x − y ∈ near(e).
- (b) For k ∈ ℕ, k·red_e(x) = red_e(k·x), and k·x ∈ E[n]; by (e), a nonzero point of E[n] has ρ_e = 1, so it is not in near(e). Hence k·red_e(x) = 0 if and only if k·x = 0.
- (c) Each z ∈ Z lies in E(K) for a number field K (EllipticCurveTorsorPoints §2.2(a)). For k ∈ ℕ, whether ρ_e(k·z) < 1 depends on e only through e|_K (EllipticCurveTorsorPoints §2.3(e)), and there are finitely many restrictions e|_K for e a pad at a prime of S (LocalDifferentsThroughEmbeddings §1.2(b)); so finitely many orders occur, and n₀ is their maximum.
- (d) Suppose q ≠ l (otherwise exchange x and y, l and l′). By (b), red_e(x) has order l^(n₀), which is prime to l′^(n₀)·2^k; and l′^(n₀) kills red_e(y). If 2^k·red_e(x + y + z) = 0, then (l′^(n₀)·2^k)·red_e(x) = −(l′^(n₀)·2^k)·red_e(z); the left side has order l^(n₀), so red_e(z) has finite positive order, and l^(n₀) = ord((l′^(n₀)·2^k)·red_e(z)) ≤ ord(red_e(z)) ≤ n₀ < 2^(n₀) ≤ l^(n₀), a contradiction. So 2^k·(x + y + z) ∉ near(e), and ρ_e(2^k·(x + y + z)) = 1, as ρ_e ≤ 1.
- (e) Write |·| for |e(·)| on ℂ, and let the *local parameter* be t(P) = x(P)/y(P) for P ≠ 0 and t(0) = 0, x(P) and y(P) the coordinates; t(−P) = −t(P), as x(−P) = x(P) and y(−P) = −y(P) (EllipticCurveEnvironments §3.8(b)).
  *Size.* If P ≠ 0 and ρ_e(P) < 1, then ρ_e(P)²·|x(P)| = 1 and ρ_e(P)³·|y(P)| = 1 (EllipticCurveEnvironmentsPartII §2.7(b)), so y(P) ≠ 0 and |t(P)| = ρ_e(P).
  *Key identity.* Let P, Q and P + Q be nonzero, with coordinates (x₁, y₁), (x₂, y₂) and (x₃, y₃), slope m = m(P, Q), and τ = y₁ − m·x₁. The chord law on T² for the theta model of y² = x³ + ax + b (EllipticCurveEnvironments §§3.8(d), 3.9(b) and 3.10(a)) gives y₂ = m·x₂ + τ, y₃ = −(m·x₃ + τ), x₁ + x₂ + x₃ = m², x₁x₂ + x₂x₃ + x₃x₁ = a − 2mτ and x₁x₂x₃ = τ² − b. After substituting the first two, x₁y₂y₃ + x₂y₁y₃ − x₃y₁y₂ + 2amτ − 3bm² is −(3m²·(x₁x₂x₃ − τ² + b) + 2mτ·(x₁x₂ + x₂x₃ + x₃x₁ − a + 2mτ) + τ²·(x₁ + x₂ + x₃ − m²)), which the last three relations make 0. So t(P) + t(Q) − t(P + Q) = −(2amτ − 3bm²)/(y₁y₂y₃) whenever y₁, y₂ and y₃ are nonzero.
  *Bound.* If 0 ≤ r < 1, ρ_e(P) ≤ r and ρ_e(Q) ≤ r, then |t(P) + t(Q) − t(P + Q)| ≤ r⁵. If P, Q or P + Q is 0, the left side is 0. Otherwise ρ_e(P + Q) ≤ r by the ultrametric law (EllipticCurveEnvironmentsPartII §2.7(b)), so by the size each of |x₁|, |x₂|, |x₃| is at least r^(−2) > 1, and |y_i|² = |x_i|³ for i = 1, 2, 3. As |x₁x₂x₃| ≥ r^(−6) > 1 ≥ |b|, |τ|² = |x₁x₂x₃| ≥ r^(−6), so r³·|τ| ≥ 1, and |y₁y₂y₃| = |τ|³. Also |m|² = |x₁ + x₂ + x₃| ≤ max(|x₁|, |x₂|, |x₃|) ≤ r⁴·|x₁x₂x₃| = r⁴·|τ|², each of the other two factors being at least r^(−2); so |m| ≤ r²·|τ|. Then |2amτ − 3bm²| ≤ max(|m|·|τ|, |m|²) ≤ r²·|τ|², a and b being integers, and the quotient is at most r²·|τ|²/|τ|³ = r²/|τ| ≤ r⁵.
  *Multiples.* If ρ_e(P) < 1, then |k·t(P) − t(k·P)| ≤ ρ_e(P)⁵ for every k ∈ ℕ: by induction on k, (k + 1)·t(P) − t((k + 1)·P) is the sum of k·t(P) − t(k·P) and t(k·P) + t(P) − t(k·P + P), and the bound with r = ρ_e(P) applies to the second, as ρ_e(k·P) ≤ ρ_e(P) (EllipticCurveEnvironmentsPartII §2.7(b)).
  *Conclusion.* |e(n)| = 1, e being the identity on ℚ and p not dividing n (Mathlib `PadicComplex.norm_extends'`, `Padic.norm_natCast_eq_one_iff`). If P = 0, both sides are 0. If P ≠ 0 and ρ_e(P) < 1, then 0 < ρ_e(P) (EllipticCurveEnvironmentsPartII §2.7(a)), so |n·t(P)| = ρ_e(P) > ρ_e(P)⁵ ≥ |n·t(P) − t(n·P)|, and |t(n·P)| = ρ_e(P) ≠ 0; hence n·P ≠ 0, ρ_e(n·P) ≤ ρ_e(P) < 1, and ρ_e(n·P) = |t(n·P)| = ρ_e(P) by the size. If P ∈ E[n] is nonzero and ρ_e(P) < 1, this gives ρ_e(P) = ρ_e(n·P) = ρ_e(0) = 0, against P ≠ 0; so ρ_e(P) = 1, as ρ_e ≤ 1.

Compare: near(e) is the set of points whose reduction modulo the maximal ideal of ℂ_p, along e, of the integral equation y² = x³ + ax + b is the point at infinity, the kernel of reduction on the points with nonsingular reduction: this is the reduction of Tau Ceti's `WeierstrassCurve.Affine.Point.reduction`, which sends exactly the point at infinity and the affine points with a pole of x to (0 : 1 : 0). (b) is the metric form, at every pad and for every integral short model, of the classical fact that the kernel of reduction contains no nonzero torsion of order prime to p; HeightsRationalPointsAndObstructions §1.18 states the injectivity of reduction on such torsion at good reduction, EllipticCurves §4.2 the reduction filtration, and EllipticCurveTorsorPoints §3.10 compares the classical form at good primes. Tau Ceti's `WeierstrassCurve.eq_zero_of_mem_kerReduction_of_nsmul_eq_zero` states that fact for Mathlib's points over the completion of a Dedekind domain at a height-one prime, through the formal group; (e) is its form for ρ_e at a pad, and the route of (e) uses no formal group. The quotient map may send a point to an element of infinite order; ord is then 0, and (c) does not assert finiteness.

Locators: OAI26lib Sp/Reduction.lean (near, red, red_eq_zero, red_eq, red_order, red_bound, red_all); Sp/Avoid.lean (grid_of_order, avoid_pair; the private obstruction and avoid_single); lean/OAI/NumberTheory/RankCircuits/EC/Parameter.lean (Model.param, param_zero, param_neg, v_param, param_add, param_nsmul, rho_exact, rho_unit, rho_grid_unit; the private param_key and param_bound) for (e).

*Needs:* EllipticCurveEnvironments §§3.8, 3.9 and 3.10; EllipticCurveEnvironmentsPartII 2.7; EllipticCurveTorsorPoints 2.2; EllipticCurveTorsorPoints 2.3; LocalDifferentsThroughEmbeddings 1.2; Mathlib `AddSubgroup`, `QuotientAddGroup.mk'`, `addOrderOf`, `PadicComplex.norm_extends'`, `Padic.norm_natCast_eq_one_iff`.

*Status:* T1.

**Checks.**

- *(b) needs p ∤ n.* For a theta model of y² = x³ + x and p = 3, the 3-division polynomial 3x⁴ + 6x² − 1 has roots with x² = −1 ± (2/3)·√3, of absolute value 3^(1/2) at 3, so |x|_3 = 3^(1/4) > 1. A point P of order 3 with such an x has ρ_e(P) = 3^(−1/8) < 1, so red_e(P) = 0 has order 1 ≠ 3. The same point shows that (e) needs p ∤ n: ρ_e(3·P) = ρ_e(0) = 0 ≠ ρ_e(P).
- *(d) needs l′ > 2.* With l′ = 2 the conclusion fails: in the setting of the previous Check take q = l = 3, n₀ = 1, x = P of order 3 in near(e), y of order 2 and z = 0 (ord(red_e(0)) = 1 ≤ n₀); then 2·(x + y + z) = 2·P ∈ near(e), so ρ_e(2·(x + y + z)) < 1.
- *The degenerate bound.* n₀ = 0 forces x = y = 0 and ord(red_e(z)) = 0, that is red_e(z) of infinite order; then 2^k·red_e(z) ≠ 0 for every k, as (d) says.
- *The local parameter on y² = x³ − 2.* For the point P with coordinates (3, 5), the tangent slope is m = 27/10 and 2P has coordinates (129/100, −383/1000); at Q = P both sides of the key identity of the route of (e) equal 8748/1915. At a pad e at 5, |x(2P)| = 25, so ρ_e(2P) = 1/5 = |t(2P)|, with t(2P) = −1290/383; the multiples of 2P by 2, 3 and 4 keep ρ_e = 1/5, as (e) says, while 5·(2P) has ρ_e = 1/25. At a pad at 2, ρ_e(2P) = 1/2 and ρ_e(4P) = 1/4: multiplication by p moves the disc, which is why (e) asks p ∤ n.

### 3.13 The torsion pole

Let L ∈ Amb be a number field Galois over ℚ, S and T finite sets of primes with every prime q ∉ S good for E, and Z a finite set of algebraic points. Then there are a number field K ⊇ L in Amb, Galois over ℚ, and a point b ∈ E(K) of finite order such that:
- K is calm over L at every q ∈ T with q ∉ S;
- diffLog(K, q) ≤ diffLog(L, q) + 2·fee(S, q) for every q ∈ S;
- for every z ∈ Z, every prime q ∉ S with q ∈ T or with Unram(K, q) failing, every pad e at q and every k ∈ ℕ: δ_e(2^k·(b + z)) = 1.

Route (T1). Let U be the finite set of primes at which Unram(L, ·) fails (LocalDifferentsThroughEmbeddings §3.8(c)) and V = S ∪ T ∪ U. 3.11 gives a fresh prime l ∉ V, l > 2, for S ⊆ V, and then a fresh prime l′ ∉ V ∪ {l}, l′ > 2, for S ⊆ V ∪ {l}. 3.12(c) gives n₀ for Z and the primes of V ∪ {l, l′}. Choose x of order l^(n₀) and y of order l′^(n₀) (EllipticCurveEnvironments §1.1(c)), put K = L ⊔ ℚ(E[l^(n₀)]) ⊔ ℚ(E[l′^(n₀)]), Galois over ℚ as a compositum of Galois fields (EllipticCurveTorsorPoints §3.9(b)), and b = x + y ∈ E(K), of finite order.
- Calm: for a prime q ∉ S ∪ {l, l′}, q is good and both division fields satisfy Unram(·, q) (EllipticCurveTorsorPoints §3.10(c)), so every element of inertia e at a pad e at q fixes them (LocalDifferentsThroughEmbeddingsPartII §1.1(c) with §1.3 there), and an element fixing L then fixes K. This covers every q ∈ T ∖ S, since l, l′ ∉ T.
- Cost: for q ∈ S, diffLog(K, q) ≤ diffLog(L, q) + diffLog(ℚ(E[l^(n₀)]), q) + diffLog(ℚ(E[l′^(n₀)]), q) (LocalDifferentsThroughEmbeddingsPartII §1.2(f), twice) ≤ diffLog(L, q) + 2·fee(S, q) (3.11).
- Avoidance: let q ∉ S with q ∈ T or Unram(K, q) failing. Then q ∈ V ∪ {l, l′}: otherwise q ∉ T and q ∉ U, and K is calm over L at q, so Unram(K, q) holds (3.9(a)), against the assumption. So ord(red_e(z)) ≤ n₀ for z ∈ Z, and 3.12(d) gives ρ_e(2^k·(b + z)) = 1; δ_e = ρ_e at the good prime q (EllipticCurveEnvironmentsPartII §4.14(c)).

Locators: OAI26lib Sp/Pole.lean (calm_sup, normal_sup, pole).

*Needs:* 3.9, 3.11, 3.12; EllipticCurveTorsorPoints 3.9; EllipticCurveTorsorPoints 3.10; EllipticCurveEnvironments §1.1; EllipticCurveEnvironmentsPartII 4.14; LocalDifferentsThroughEmbeddings 3.8; LocalDifferentsThroughEmbeddingsPartII 1.1; LocalDifferentsThroughEmbeddingsPartII 1.2; LocalDifferentsThroughEmbeddingsPartII 1.3; Mathlib `IsGalois`.

*Status:* T1.

**Checks.**

- *Why two fresh primes.* One point x of order l^(n₀) does not suffice at the pads at l, where red_e(x) may vanish (as in the first Check of 3.12, at l = 3); the second point y of order l′^(n₀) covers the pads at l, and x covers those at every other prime.
- *Empty data.* For T empty and Z nonempty the avoidance clause still concerns the primes q ∉ S at which K ramifies. For Z empty it asserts nothing, not even of b; this is why 3.15 applies 3.13 to Z ∪ {0}, so that b = b + 0 avoids the pole places.

### 3.14 Lifts and the action on offsets

(a) *Lifts.* Let K ∈ Amb be a number field, Galois over ℚ, e a pad at a prime p and v ∈ FinEmb(K, p). If σ ∈ Gal(K/ℚ) is inertial at e|_K, some g ∈ inertia e covers σ. If e|_K = v∘τ, there is a family g(σ) ∈ inertia e, for the σ with στ⁻¹ inertial at v, with g(σ) covering σ⁻¹τ and g(τ) fixing loc(K, e). This statement belongs with the places above a prime that the family plans for LocalDifferentsThroughEmbeddingsPartIII; it is stated and proved here.

(b) *The action.* Let K be a number field Galois over ℚ with E[D] ⊆ E(K), and ι : Γ → E[D] an isomorphism of groups. Put action(σ) = ι⁻¹∘(P ↦ above(σ)·P)∘ι, an additive automorphism of Γ. Then ι(action(σ)(t)) = above(σ)·ι(t) for every t ∈ Γ; and if q is good for E and στ⁻¹ is inertial at some v ∈ FinEmb(K, q), then action(σ) = action(τ).

Route (T1).
- (a) Let σ be inertial at v′ = e|_K. Then |v′(σx) − v′(x)| < 1 for every x ∈ O_K, as |v′(x)| ≤ 1 there (LocalDifferentsThroughEmbeddings §3.5(d)); so the ring map v′∘σ is emb(a) = (e∘g)|_K for some a ∈ Orbit(K, e) and every g in the coset a ⊆ inertia e (LocalDifferentsThroughEmbeddingsPartII §1.2(a)), and e(g(x)) = e(σ(x)) for x ∈ K gives g|_K = σ, e being injective. For the family: if στ⁻¹ is inertial at v, then τ⁻¹σ is inertial at e|_K = v∘τ, since for x ∈ K with |e(x)| ≤ 1 and y = τ(x), |v(y)| = |e(x)| ≤ 1 and |e(τ⁻¹σ(x)) − e(x)| = |v(στ⁻¹(y)) − v(y)| < 1. So some g′ ∈ inertia e covers τ⁻¹σ, and g(σ) = g′⁻¹ ∈ inertia e covers σ⁻¹τ; for σ = τ take g(τ) = 1, which fixes loc(K, e).
- (b) P ↦ above(σ)·P maps E[D] onto itself, so action(σ) is defined, and the first identity is its definition. Let q be good, so q ≥ 5 and q ∤ D = 2^(100Bt). Choose a pad e at q with e|_K = v (LocalDifferentsThroughEmbeddings §1.2(b)) and, by (a), g ∈ inertia e covering στ⁻¹. ℚ(E[D]) satisfies Unram(·, q) (EllipticCurveTorsorPoints §3.10(c)), so g fixes it (LocalDifferentsThroughEmbeddingsPartII §1.1(c) with §1.3 there) and fixes E[D] pointwise (EllipticCurveTorsorPoints §3.9(a)). g·above(τ) and above(σ) both cover σ, and K ⊇ ℚ(E[D]), so they move the points of E[D] alike (EllipticCurveTorsorPoints §2.2(a)); hence above(σ)·P = g·(above(τ)·P) = above(τ)·P for P ∈ E[D].

Locators: OAI26lib Sp/Lifts.lean (Covers, Covers.one, Covers.mul, Covers.inv, above, covers_above, lift_inertia, self_inertia, lift_vertical, lifts_vertical) for (a) and the convention on lifts; Sp/Action.lean (gridAuto, action, action_def, action_eq) for (b).

*Needs:* 1.1; EllipticCurveTorsorPoints 2.2; EllipticCurveTorsorPoints 3.9; EllipticCurveTorsorPoints 3.10; EllipticCurveEnvironments §4.11; LocalDifferentsThroughEmbeddings 1.2; LocalDifferentsThroughEmbeddings 2.4; LocalDifferentsThroughEmbeddings 3.5; LocalDifferentsThroughEmbeddings 3.8; LocalDifferentsThroughEmbeddingsPartII 1.1; LocalDifferentsThroughEmbeddingsPartII 1.2; LocalDifferentsThroughEmbeddingsPartII 1.3.

*Status:* (a), (b) T1.

**Checks.**

- *A homomorphism.* With E[D] ⊆ E(K), action(στ) = action(σ)∘action(τ) and action(1) is the identity: above(στ) and above(σ)·above(τ) both cover στ, above(1) covers 1, and two automorphisms agreeing on K move the points of E(K) alike.
- *Independence of the lifts.* Another family of lifts gives the same action, for the same reason; the action depends only on σ and ι.

### 3.15 One field for all requests

(a) A *source field* for (E, S, u, p) is a number field F ∈ Amb with E[D] ⊆ E(F), Unram(F, p), log[F : ℚ] ≤ P^110, R_F ≤ P^900 and localDiff(F, e) ≤ L·√L at every pad e at every prime of S: the fields of Fine (EllipticCurveTorsorPoints §3.13(b)) without the point.

(b) Let 𝒜 be an arena over K. It is *centered* if ι = mark and mark(action(σ)(t)) = above(σ)·mark(t) for every σ and t. A number field F ∈ Amb is *ready* in 𝒜 if F ⊆ K, R_F ≤ P^900, and for every hot prime q at which Unram(F, q) fails, θ opens K at q and diffLog(K, q) ≤ 2·(log q + P^110). A *pole* for a set Z of points is a point b ∈ E(K) of finite order such that b and every b + z (z ∈ Z) avoid the pole places.

(c) Wide(E, S, u) means: for every prime p ∉ S with P ≤ log p ≤ 2P, every nonempty finite family (F_i) of source fields for (E, S, u, p) and every finite set Z of algebraic points, there are a number field K ∈ Amb Galois over ℚ, a centered arena over K with prime p, a pole for Z, and every F_i ready in that arena.

(d) (Headline of the layer.) If S is suitable for E, then Wide(E, S, u) holds for all large u.

Route (T1) for (d). For all large u, localDiff(starter(E), e) ≤ log q + log[starter(E) : ℚ] ≤ L·√L at every pad e at every q ∈ S (LocalDifferentsThroughEmbeddingsPartII §1.1(c) with §1.3 there), and Σ_(q ∈ S) (2·L·√L + 2·fee(S, q)) ≤ L²: once L ≥ (#S)⁴ and L ≥ Σ_(q ∈ S) 2·fee(S, q), the sum is at most 2·L^(7/4) + L ≤ L². Fix such u, p, (F_i) and Z, and write F = starter(E).
- K₀ = batch(F, (F_i)) (3.10); U is the finite set of primes at which Unram(K₀, ·) fails; T = {p} ∪ S ∪ U.
- 3.9(b) for K₀ and T gives K₁ ⊇ K₀ and θ ∈ K₁.
- 3.13 for L = K₁, S, T and Z ∪ {0} gives K ⊇ K₁ and b ∈ E(K).
- The arena: the prime p, good since p ∉ S; Unram(K, p), since K is calm over K₁ and K₁ over K₀ at p ∈ T ∖ S (3.13, 3.9(b), 3.9(a)) and Unram(K₀, p) holds by 3.10(b), F and every F_i satisfying Unram(·, p) (S suitable, source fields); the square root of −1 in F ⊆ K; θ, with |v(θ)| = 1 at every v ∈ FinEmb(K, q) and |v(θ)| ≤ exp(1) at every v ∈ Arch K, every ring map from K being the restriction of a pad or of an element of AutC (LocalDifferentsThroughEmbeddings §1.2(b)); exc = S, every prime outside it good, with Σ_(q ∈ S) diffLog(K, q) ≤ Σ_(q ∈ S) (diffLog(K₁, q) + 2·fee(S, q)) ≤ Σ_(q ∈ S) (2·L·√L + 2·fee(S, q)) ≤ L² by 3.13, 3.9(a) and 3.10(a) with c = L·√L; E[D] ⊆ E(F_i) ⊆ E(K) for any i, the family being nonempty; b₁₅ a point of order 15 of E[15] ⊆ E(F) ⊆ E(K) (EllipticCurveEnvironments §1.1(c)); ι = mark and the action of 3.14(b), so that the inertia law of 1.1(b) holds outside exc and the arena is centered.
- The pole: 3.13 gives avoidance at p ∈ T ∖ S and at every hot q, for b = b + 0 and every b + z.
- Readiness of F_i: F_i ⊆ K₀ ⊆ K and R_(F_i) ≤ P^900. Let q be hot with Unram(F_i, q) failing. Then Unram(K₀, q) fails (Unram passes to subfields, LocalDifferentsThroughEmbeddingsPartII §1.1(c)), so q ∈ U ⊆ T, and q ∉ S. θ opens K₁ at q (3.9(b)), hence K (3.9(a), K calm over K₁ at q by 3.13). And diffLog(K, q) ≤ diffLog(K₁, q) ≤ diffLog(K₀, q) ≤ 2·(log q + P^110) by 3.9(a) and 3.10(a) with c = log q + P^110: localDiff(F, e) = 0 at the pads at q, as q ∉ S and Unram(F, q) holds (LocalDifferentsThroughEmbeddingsPartII §1.1(a), law 10), and localDiff(F_j, e) ≤ log q + log[F_j : ℚ] ≤ log q + P^110.

Locators: OAI26lib Sp/Stage.lean (Source, mark, Centered, Ready, Pole, Wide, wide; the private starter_exc and room).

*Needs:* 1.1; 2.4; 3.9, 3.10, 3.11, 3.13, 3.14; EllipticCurveTorsorPoints 1.1; EllipticCurveTorsorPoints 3.9; EllipticCurveTorsorPoints 3.13; EllipticCurveEnvironments §1.1; LocalDifferentsThroughEmbeddings 1.2; LocalDifferentsThroughEmbeddings 3.8; LocalDifferentsThroughEmbeddingsPartII 1.1; LocalDifferentsThroughEmbeddingsPartII 1.3.

*Status:* (a)–(c) definitions; (d) T1 given the instance of the class of place data, which lies on the collection's route of 3.9(b) through its route of 3.8(e); the routes of 3.8(e) and 3.9(b) written here use no class, and LocalDifferentsThroughEmbeddings §3.8(g) proves the instance.

**Checks.**

- *Room.* At L = 256, 2·L^(7/4) + L = 33024 ≤ L² = 65536; the scale L = 100·log X is far larger for every parameter.
- *The family is nonempty.* With no source field, nothing puts E[D] into E(K); the definition of Wide asks for a nonempty family.
- *Centering is a condition.* The trivial action, every action(σ) the identity, satisfies the inertia law of 1.1(b), but is centered with ι = mark only if every σ fixes E[D] pointwise, that is ℚ(E[D]) = ℚ (EllipticCurveTorsorPoints §3.9(a)).

### Examples

For S = {2, 3} the fresh prime 2311 of the route and the fee log 2 + log 2304 at 2. For ℚ(i) and S = {2, 5} the simultaneous uniformiser 5·(1 + i); for ℚ(2^(1/3)) at 3 the batch ℚ(2^(1/3), ζ₃) with diffLog (7/6)·log 3. For y² = x³ + x at 3, a point of order 3 in the reduction kernel. For K = ℚ(E[D]) ⊔ ℚ(i) the action of 3.14(b) is the Galois action on E[D] read through mark.

### Dependencies

3.8 needs LocalDifferentsThroughEmbeddings 1.2, LocalDifferentsThroughEmbeddings 3.5 and LocalDifferentsThroughEmbeddings 3.9 and LocalDifferentsThroughEmbeddingsPartII 1.2 (uniformisers, and the index as a ramification index, for (e)), and Mathlib's algebraic closure and Chinese remainder theorem. 3.9 needs 3.8, LocalDifferentsThroughEmbeddings 1.2, LocalDifferentsThroughEmbeddings 2.3 and LocalDifferentsThroughEmbeddings 2.4, LocalDifferentsThroughEmbeddingsPartII 1.1, LocalDifferentsThroughEmbeddingsPartII 1.2 and LocalDifferentsThroughEmbeddingsPartII 1.3, and Mathlib's infinitude of primes. 3.10 needs LocalDifferentsThroughEmbeddings 1.1 and LocalDifferentsThroughEmbeddings 1.2, and LocalDifferentsThroughEmbeddingsPartII 1.1, LocalDifferentsThroughEmbeddingsPartII 1.2 (the last break) and LocalDifferentsThroughEmbeddingsPartII 1.3. 3.11 needs EllipticCurveTorsorPoints 3.9 and EllipticCurveTorsorPoints 3.11, and Dirichlet's theorem and the order of GL₂ over a finite field in Mathlib. 3.12 needs EllipticCurveEnvironments §§3.8, 3.9 and 3.10 (the coordinates and the chord law on T², for (e)), EllipticCurveEnvironmentsPartII 2.7, EllipticCurveTorsorPoints 2.2 and EllipticCurveTorsorPoints 2.3, LocalDifferentsThroughEmbeddings 1.2, and Mathlib's p-adic norm of integers. 3.13 needs 3.9, 3.11, 3.12, EllipticCurveTorsorPoints 3.9 and EllipticCurveTorsorPoints 3.10, LocalDifferentsThroughEmbeddings 3.8, LocalDifferentsThroughEmbeddingsPartII 1.1, LocalDifferentsThroughEmbeddingsPartII 1.2 and LocalDifferentsThroughEmbeddingsPartII 1.3, EllipticCurveEnvironmentsPartII 4.14 and EllipticCurveEnvironments §1.1. 3.14 needs 1.1, LocalDifferentsThroughEmbeddings 3.5 and LocalDifferentsThroughEmbeddingsPartII 1.2 (for (a)), LocalDifferentsThroughEmbeddings 1.2, LocalDifferentsThroughEmbeddings 2.4 and LocalDifferentsThroughEmbeddings 3.8, LocalDifferentsThroughEmbeddingsPartII 1.1 and LocalDifferentsThroughEmbeddingsPartII 1.3, EllipticCurveTorsorPoints 2.2, EllipticCurveTorsorPoints 3.9 and EllipticCurveTorsorPoints 3.10, and EllipticCurveEnvironments §4.11. 3.15 needs 1.1, 2.4, 3.9, 3.10, 3.11 (the fee, in the route of (d)), 3.13, 3.14, EllipticCurveTorsorPoints 1.1, EllipticCurveTorsorPoints 3.9 and EllipticCurveTorsorPoints 3.13, LocalDifferentsThroughEmbeddings 1.2 and LocalDifferentsThroughEmbeddings 3.8, LocalDifferentsThroughEmbeddingsPartII 1.1 and LocalDifferentsThroughEmbeddingsPartII 1.3, and EllipticCurveEnvironments §1.1.

## Layer 4: terms, tables, the catalog and events

This layer turns points on twists into the data of switches. A term is a twist with two points; its argument on each branch gives the points of a switch, and the layer proves that terms over ready fields pay for their variation under inertia, are light and follow at the hot primes. Tables make switches from terms, stamps record reductions at the working prime and move along branches, the catalog holds the points that the approximation property gives for every request, and the events at the working prime turn stamps into realisation.

### 4.16 Terms: payment, lightness and interpolation

A *term* t = (T, hor, ver) is a twist T of E with two points hor and ver. Its *argument* at g ∈ AutC is arg_t(g) = ver − g⁻¹∗hor, for the twisted action of T, and z_t(σ) = arg_t(above(σ)) for σ ∈ Gal(K/ℚ). The term *lies over* F ∈ Amb if hor ∈ T(F). For a set Z of points and i ∈ Ind, t is *proper* for (u, Z, K, i) if ver ∈ T(K), and height(arg_t(g)) is at most the allowance of i and level(i)·arg_t(g) ∈ Z for every g ∈ AutC. Let K be a number field Galois over ℚ and 𝒜 an arena over K.

(a) If t lies over K, then z_t(σ) = arg_t(g) for every g covering σ, and z_t(σ) ∈ E(K) when t is moreover proper for some (u, Z, K, i). If t lies over a number field F ⊆ K, e is a pad at a prime q, στ⁻¹ is inertial at e|_K and z_t(σ) ≠ z_t(τ), then some g ∈ inertia e does not fix F.

(b) (Payment.) If moreover F is ready in 𝒜 and q is hot, then diffLog(K, q) ≤ P^111·localDiff(F, e).

(c) (Lightness.) If t_i (i ∈ Ind) are terms, each lying over one of at most d + 1 number fields F_j, all ready in 𝒜, the family (z_(t_i)) is light.

(d) (Interpolation.) If t lies over K and θ opens K at q, then z_t follows at (v, τ) for every v ∈ FinEmb(K, q) and every τ. If t lies over a number field F ready in 𝒜 and q is hot, then for every v ∈ FinEmb(K, q) and every τ, either z_t(σ) = z_t(τ) for every σ with στ⁻¹ inertial at v, or z_t follows at (v, τ).

Route (T1).
- (a) For a point defined over K, the twisted action of g depends only on g|_K (EllipticCurveTorsorPoints §3.6(b)); so z_t(σ) = arg_t(g) for g covering σ, and z_t(σ) = ver − above(σ)⁻¹∗hor lies in E(K) as a difference of two points of T(K), K being Galois (EllipticCurveTorsorPoints §3.6(b)). For the second claim, 3.14(a) gives g ∈ inertia e covering στ⁻¹; g·above(τ) covers σ, so z_t(σ) = ver − above(τ)⁻¹∗(g⁻¹∗hor); if g fixed F, then g⁻¹∗hor = hor and z_t(σ) = z_t(τ).
- (b) By (a), some element of inertia e does not fix F, so Unram(F, q) fails (LocalDifferentsThroughEmbeddingsPartII §1.1(c) with §1.3 there), and readiness gives diffLog(K, q) ≤ 2·(log q + P^110). The same element shows that the inertia orbit of F at e has more than one element, so localDiff(F, e) ≥ (log q)/2 (LocalDifferentsThroughEmbeddingsPartII §1.2(b)). Finally 2·(log q + P^110) ≤ P^111·(log q)/2, since P·log 2 ≥ 8.
- (c) Fix a finite set s of hot primes and q ∈ s. At a v ∈ FinEmb(K, q) where some term varies, (b) at a pad e with e|_K = v gives diffLog(K, q) ≤ P^111·Σ_j localDiff(F_j, e). The mean of localDiff(F_j, ·) over the restrictions of pads to K is diffLog(F_j, q) (LocalDifferentsThroughEmbeddingsPartII §1.2(f)); so diffLog(K, q)·μ_q ≤ P^111·Σ_j diffLog(F_j, q). Summing over q ∈ s, Σ_q diffLog(F_j, q) ≤ R_(F_j) ≤ P^900 (LocalDifferentsThroughEmbeddings §3.8(c), diffLog ≥ 0), and the total is at most P^111·(d + 1)·P^900 ≤ 2·P^1111 ≤ P^2000 = P^A, as d + 1 ≤ 2·P^100.
- (d) Take a pad e with e|_K = v∘τ (LocalDifferentsThroughEmbeddings §1.2(b)), the family g of 3.14(a), the field loc(K, e) and A = ctr_T(e) − above(τ)⁻¹∗hor, which lies in E(loc(K, e)): the centre is defined over padQ e ⊆ loc(K, e) (EllipticCurveTorsorPoints §3.6(b), LocalDifferentsThroughEmbeddings §2.4(b)). Each g(σ) fixes padQ e, so g(σ)∗ctr_T(e) = ctr_T(e), and z_t(σ) − z_t(τ) = g(σ)·A − A for every σ with στ⁻¹ inertial at v. For x ∈ loc(K, e) with |e(x)| ≤ 1: let n witness that θ opens K at q, and put y = (above(τ)⁻¹θ)^n − 1, which lies in loc(K, e) with |e(y)| = rad(K, e) (3.9, at the pad e and g = above(τ)⁻¹). The integral interpolation of LocalDifferentsThroughEmbeddingsPartII §1.2(k), for y and x, gives P ∈ ℂ[X] whose coefficients c all have |e(c)| ≤ 1 and P(rep_a y) = rep_a x for every a ∈ Orbit(K, e); by §1.2(i) there, rep_a y = h′(y) and rep_a x = h′(x) for h′ ∈ inertia e and a = h′·stab(K, e). So f = P(X^n − 1), whose coefficients are again integral at e, has f(h′(above(τ)⁻¹θ)) = P(h′(y)) = h′(x) for every h′ ∈ inertia e. With h′ = g(σ): g(σ)·above(τ)⁻¹ covers σ⁻¹, so g(σ)(above(τ)⁻¹θ) = σ⁻¹(θ) = h(σ), θ ∈ K. The second claim: if z_t varies, (a) gives an element of inertia e not fixing F, so Unram(F, q) fails, and readiness gives that θ opens K at q; apply the first claim to t, which lies over K ⊇ F.

Locators: OAI26lib Sp/Term.lean (Term, Term.arg, Term.z, Term.Proper, Term.Over, Over.mono, Over.alg, Over.twist, Over.mem, Over.lift, Over.movement); Sp/Light.lean (sum_diffLog_le, Term.Over.pay, light); Sp/Follow.lean (Term.Over.follows_open, Term.Over.follows; the private difference).

*Needs:* 1.1; 3.9, 3.14, 3.15; EllipticCurveTorsorPoints 3.6; LocalDifferentsThroughEmbeddings 1.2; LocalDifferentsThroughEmbeddings 2.4; LocalDifferentsThroughEmbeddings 3.8; LocalDifferentsThroughEmbeddingsPartII 1.1; LocalDifferentsThroughEmbeddingsPartII 1.2; LocalDifferentsThroughEmbeddingsPartII 1.3.

*Status:* T1.

**Checks.**

- *A constant term.* For the trivial twist (c_T = 0) and hor = ver = P ∈ E(K), arg_t(g) = P − g⁻¹·P vanishes for every g fixing K, and z_t(σ) = P − σ⁻¹(P), with σ⁻¹ applied to the coordinates; it is 0 at σ = 1.
- *The payment inequality.* 2·(log q + P^110) ≤ P^111·(log q)/2 holds once P·log 2 ≥ 8, that is P ≥ 8/log 2 ≈ 11.54, so for every parameter. With P^110 in place of P^111 on the right it fails for every P ≥ 1 at q = 2: 2·log 2 + 2·P^110 > P^110·(log 2)/2.
- *The lightness exponent.* d + 1 ≤ 2·P^100, and 2·P^1111 ≤ P^2000 for P ≥ 2; A = 2000 is the exponent of 1.1(c).

### 4.17 Tables and stamps

(a) A switch 𝒮 has *table* (t, β), for terms t_i (i ∈ Ind) and integers β_i(m), if z_i = z_(t_i) for every i and its coefficients are β. Given a pole b for Z, a finite family of at most d + 1 number fields F_j ready in 𝒜, terms t_i proper for (u, Z, K, i), each lying over some F_j, and integers β_i(m) with |β_i(m)| ≤ r, some switch with markers M has table (t, β).

(b) A *stamp* of a twist T and a point P at a pad e with offset x ∈ Γ is the equation red_e(P − ctr_T(e)) = red_e(mark(x)). If 𝒜 is centered, e is a pad at the prime of 𝒜 and (T, P) has stamp x at e, then (T, above(σ)⁻¹∗P) has stamp action(σ)⁻¹(x) at e∘above(σ).

(c) (Shifting.) Let 𝒮 have table (t, β), 𝒜 be centered, e be a pad at the prime p of 𝒜, σ a branch, tag, sh : M → Γ, and μ, ν : Ind → Γ such that (T_i, ver_i) has stamp μ_i at e∘above(σ) and (T_i, hor_i) has stamp ν_i at e for every i, where t_i = (T_i, hor_i, ver_i), and tag(m) = Σ_i β_i(m)·μ_i and sh(m) = Σ_i β_i(m)·ν_i for every m. Then 𝒮 can shift at (e|_K, σ) with tags tag and targets sh.

Route (T1).
- (a) The fields of a switch (1.2) come from 4.16(a) (the points lie in E(K)), properness (heights, and level(i)·z_i(σ) ∈ Z, so the pole avoids with them), 4.16(c) (lightness) and 4.16(d) (the hot primes).
- (b) Put g = above(σ). ctr_T(e∘g) = g⁻¹∗ctr_T(e) (EllipticCurveTorsorPoints §3.6(b)) and ρ_(e∘g)(Q) = ρ_e(g·Q) (EllipticCurveTorsorPoints §2.3(e)). So g⁻¹∗P − ctr_T(e∘g) = g⁻¹·(P − ctr_T(e)), and mark(action(σ)⁻¹(x)) = g⁻¹·mark(x) by centering; red_(e∘g) of the difference of these two points is red_e of g applied to it, which is red_e(P − ctr_T(e)) − red_e(mark(x)) = 0, by 3.12(a).
- (c) Put s_i = μ_i − action(σ)⁻¹(ν_i) ∈ Γ (the t of 1.2 is s) and χ = action(σ). By (b), (T_i, above(σ)⁻¹∗hor_i) has stamp action(σ)⁻¹(ν_i) at e∘above(σ). Then z_i(σ) − ι(s_i) = (ver_i − ctr′) − (above(σ)⁻¹∗hor_i − ctr′) − mark(μ_i) + mark(action(σ)⁻¹(ν_i)), with ctr′ = ctr_(T_i)(e∘above(σ)), lies in near(e∘above(σ)) by the two stamps; δ = ρ at the good prime p (EllipticCurveEnvironmentsPartII §4.14(c)), so 𝒮 hits s at (e|_K, σ), the pad e∘above(σ) restricting to e|_K∘σ. And action(σ)(−Σ_i β_i(m)·s_i) + χ(tag(m)) = Σ_i β_i(m)·ν_i = sh(m).

Locators: OAI26lib Sp/Table.lean (Table, Pole.table, Stamp, Stamp.transfer, vertical_res, Table.shift).

*Needs:* 1.1, 1.2; 3.12, 3.15; 4.16; EllipticCurveTorsorPoints 2.3; EllipticCurveTorsorPoints 3.6; EllipticCurveEnvironmentsPartII 4.14.

*Status:* T1.

**Checks.**

- *Stamps have one offset at good primes.* If (T, P) has stamps x and x′ at e, then red_e(mark(x − x′)) = 0; at a good prime p, p ∤ D, so ord(mark(x − x′)) = ord(red_e(mark(x − x′))) = 1 by 3.12(b), and x = x′. At a prime dividing D this argument gives nothing.
- *The trivial branch.* For σ = 1, action(1) is the identity (3.14, first Check), and (b) moves a stamp from e to e∘above(1), a pad with the same restriction to K.

### 4.18 The catalog of requests

Put targetHeight(i) = P²/D² for an ordinary request i and targetHeight(j) = X^20·√X for a job j.

(a) A *catalog* C for (E, u) consists of: a twist T of E killed by period(T); for every request i a number field F_i ∈ Amb and a point P_i ∈ (scale(i)·T)(F_i) with height(P_i) ≤ targetHeight(i); and an encoding (2.7). It is *rated* at a prime p if, for every ordinary i, Often(F_i, 1 − P^(−200), e ↦ (scale(i)·T, P_i) has a stamp at e with some offset), and, for every job j = (ε, γ) and every ℓ, Often(F_j, X^(−40), e ↦ (scale(j)·T, P_j) has the stamp [ℓ]·γ at e). Supplied(E, S, u) means: for every prime p and every twist T with timing(S, u, p, period(T)) and T killed by period(T), some catalog, its twist not required to be T, is rated at p and has every F_i a source field for (E, S, u, p).

(b) If Approx (EllipticCurveTorsorPoints §3.13(d)) holds and S is suitable for E, then Supplied(E, S, u) holds for all large u. Approx holds by EllipticCurveTorsorPointsPartIV §5.21; so Supplied(E, S, u) holds for all large u whenever S is suitable for E.

(c) *The terms of a job.* For a catalog C with encoding rows (i_k, c_k, t_k) and a job j = (ε, γ): the coarse term t_∗ = (scale(j)·T, P_j, Σ_i ε_i·P_i), and, for each k, the ordinary term t_k = ((c_k·scale(i_k))·T, c_k·P_(i_k), c_k·P_(i_k) + mark(t_k)). All are killed by period(T). The set Z_C of the points level(k)·arg_(t_k)(g), over all jobs j, all k ∈ Ind and all g ∈ AutC, is finite and consists of algebraic points.

(d) If every F_i ⊆ K and E[D] ⊆ E(K), every term t_k of every job is proper for (u, Z_C, K, k).

Route (T1).
- (b) For every request i, 2.6(b) gives Input(E, S, u, p, m, scale(i)·T) with m = period(T), and Approx, applied at S and its good primes, gives a field and a point. For an ordinary i, the point Q has some τ ∈ E[D] with ρ_e(Q − ctr(e) − τ) < 1 on the required fraction; τ = mark(x) for some x (mark is onto E[D]), and 3.12(a) makes this a stamp with offset x. For a job (ε, γ), the switch output for τ = mark(γ) gives the two stamps, with offsets 0 and γ. Fine gives the source fields (EllipticCurveTorsorPoints §3.13(b)), and the catalog takes the twist T and an encoding (2.7(a)).
- (c) The scalings are killed by period(T) because T is (EllipticCurveTorsorPoints §4.14(e)). For fixed j and k, the points g⁻¹∗hor form the finite orbit of an algebraic point under the twisted action (EllipticCurveTorsorPoints §3.7), so level(k)·arg(g) takes finitely many values, all algebraic.
- (d) ver ∈ T′(K) for the twist T′ of the term, by P_i ∈ (scale(i)·T)(F_i), F_i ⊆ K and mark(t_k) ∈ E[D] ⊆ E(K); level(k)·arg ∈ Z_C by definition. Heights: the twisted action changes a point by its image under g and a torsion point, and height is invariant under both and quadratic (EllipticCurveTorsorPoints §2.4(b)), so height(arg) ≤ 2·(height(ver) + height(hor)). For an ordinary term, height(c_k·P_i) = c_k²·height(P_i) ≤ W²·P²/D² = X^(12000400 − 4·10^10) ≤ 1/D, and height(arg) ≤ 4/D = 4·X^(−2·10^10) ≤ X^(−50B). For the coarse term, height(Σ_i ε_i·P_i) ≤ d·Σ_i height(ε_i·P_i) ≤ d²/D ≤ 1, so height(arg) ≤ 2·(1 + X^20·√X) ≤ X^22.

Locators: OAI26lib Sp/Catalog.lean (targetHeight, Catalog, Rates, Catalog.Rated, Supplied, supplied); Sp/Terms.lean (Job.restrict, Catalog.twist, Catalog.ordinary, Catalog.fekete, Catalog.terms, ordinary_over, over_terms, killed_terms, Catalog.ver, alg_hor, alg_ver, allArgs, finite_allArgs, alg_allArgs); Sp/Heights.lean (Catalog.proper; the private arg_height, bits and vertical).

*Needs:* 1.1; 2.4, 2.5, 2.6, 2.7; 3.12, 3.15; 4.16, 4.17; EllipticCurveTorsorPoints 2.4; EllipticCurveTorsorPoints 3.6; EllipticCurveTorsorPoints 3.7; EllipticCurveTorsorPoints 3.13; EllipticCurveTorsorPoints 4.14; EllipticCurveTorsorPointsPartIV 5.21.

*Status:* (a), (c) definitions with their finiteness T1; (b) T1 given Approx, which EllipticCurveTorsorPointsPartIV §5.21 proves; (d) T1.

**Checks.**

- *Ordinary heights.* In exponents of X: 2·6000100 + 2·100 − 2·2·10^10 = −39987999600 ≤ −2·10^10, so W²·P²/D² ≤ 1/D; and 4/D ≤ X^(−10^10) = X^(−50B).
- *Coarse heights.* d²/D = X^(20000 − 2·10^10) ≤ 1, and 2·(1 + X^20·√X) ≤ X^22.
- *The two rates.* The ordinary rate 1 − P^(−200) is used d = P^100 times in 4.19(e), leaving 1 − P^(−100); the job rate X^(−40) = P^(−2/5) is used once per event.

### 4.19 Events

Let K be a number field Galois over ℚ and p a prime.

(a) (*Intersections.*) For reals a, b and properties f, g, f_i of pads at p: Often(K, 1 − a, f) and Often(K, b, g) give Often(K, b − a, f ∧ g); and if I is a finite set and Often(K, 1 − a, f_i) holds for every i ∈ I, then Often(K, 1 − #I·a, e ↦ f_i(e) for every i ∈ I). In particular Often(K, 1 − P^(−100), f) and Often(K, X^(−40), g) give Often(K, X^(−40) − P^(−100), f ∧ g); and Often(K, 1 − P^(−200), f_i) for every i < d gives Often(K, 1 − d·P^(−200), ∀i f_i), where 1 − d·P^(−200) = 1 − P^(−100). Galois is not used here.

(b) (*Branches.*) If Often(K, a, f) holds and e is a pad at p, at least a·#Gal(K/ℚ) branches σ have f(e∘above(σ)).

(a) and (b) belong with the fractions of embeddings that the family plans for LocalDifferentsThroughEmbeddingsPartIII; they are stated and proved here.

(c) Let 𝒮 be a switch over an arena with prime p, sh : FinEmb(K, p) → (M → Γ) targets and a : VPlace(K, p) → (M → Γ) tags, and f, g properties of pads at p with Often(K, 1 − P^(−100), f) and Often(K, X^(−40), g), such that f(e), g(e) and f(e∘above(σ)) imply that 𝒮 can shift at (e|_K, σ) with tags a(mk(e|_K∘σ)) and targets sh(e|_K), for every pad e at p and every branch σ. Then 𝒮 realises some ev with targets sh and tags a.

(d) (Scaling and shifting stamps.) If (T, P) has stamp x at e, then (n·T, n·P) has stamp n·x at e for every n ∈ ℤ, and (T, P + mark(y)) has stamp x + y. For a catalog C and o : {0, …, d − 1} → Γ: *success* of o at e means that (scale(i)·T, P_i) has stamp o_i at e for every ordinary i; a *flash* of (j, ℓ) at e, for a job j = (ε, γ), means that (scale(j)·T, P_j) has stamp [ℓ]·γ at e. Success of o at e gives, for every job j and every k ∈ Ind, a stamp of (T_k, ver_k) with offset ver_j(o)(k) at e (2.7(b)); success of o and a flash of (j, ℓ) at e give a stamp of (T_k, hor_k) with offset hor_j(o, ℓ)(k).

(e) If C is rated at p, every F_i ⊆ K and E[D] ⊆ E(K), there are offsets o : VPlace(K, p) → ({0, …, d − 1} → Γ) with Often(K, 1 − P^(−100), e ↦ success of o(mk(e|_K)) at e), and Often(K, X^(−40), flash of (j, ℓ)) for every job j and every ℓ.

Route (T1).
- (a) Write n = [K : ℚ], the number of ring maps K → ℂ_p (Mathlib `NumberField.Embeddings.card`). If s and s′ are sets for Often(K, 1 − a, f) and Often(K, b, g), then #(s ∩ s′) = #s + #s′ − #(s ∪ s′) ≥ (1 − a)·n + b·n − n = (b − a)·n, and f ∧ g holds at every pad whose restriction lies in s ∩ s′. The finite family follows by induction on #I, the empty family being witnessed by the set of all ring maps K → ℂ_p, and each step being the first claim with b = 1 − #I·a.
- (b) σ ↦ e|_K∘σ is injective from Gal(K/ℚ) to the ring maps K → ℂ_p, e|_K being injective, and both sets have [K : ℚ] elements (Mathlib `IsGalois.card_aut_eq_finrank`, `NumberField.Embeddings.card`), so it is a bijection. Hence, for a set s for Often(K, a, f), the σ with e|_K∘σ ∈ s number #s ≥ a·#Gal(K/ℚ); for each of them e∘above(σ) is a pad at p whose restriction to K is e|_K∘σ ∈ s, so f(e∘above(σ)) holds.
- (c) By (a), f ∧ g has frequency X^(−40) − P^(−100) ≥ 1/(2·X^40), as P^(−100) = X^(−10000); its set s of restrictions is ev, which gives the mass. For v ∈ ev, a pad e with e|_K = v has f(e) and g(e), and (b) with 1 − P^(−100) ≥ 1 − 1/X gives the set A of branches σ with f(e∘above(σ)); (e∘above(σ))|_K = v∘σ.
- (d) The centre of n·T is n·ctr_T (EllipticCurveTorsorPoints §4.14(e)), and red_e and mark are additive, which gives scaling and shifting. For a job j with edge ε, the stamp of each ordinary row follows from that of its ordinary request by scaling by c_k and shifting by t_k; that of the coarse vertical point follows from Σ_i ε_i·P_i − scale(j)·ctr_T = Σ_i ε_i·(P_i − 2^i·ctr_T), where P_i − 2^i·ctr_T has stamp o_i. The coarse horizontal point has the stamp of the flash, and the horizontal point of each row that of its ordinary request scaled by c_k.
- (e) Often passes from F_i to K ⊇ F_i (EllipticCurveTorsorPointsPartIV §1.8(a)). For each ordinary i and each place c ∈ VPlace(K, p), choose as o(c)_i an offset with which (scale(i)·T, P_i) has a stamp at some pad e with mk(e|_K) = c, if one exists. At another pad e′ with mk(e′|_K) = c, LocalDifferentsThroughEmbeddings §2.3(d) gives g fixing K with |e′(g(z))| = |e(z)| for every z ∈ ℂ; g fixes P_i for the scaled twist, as F_i ⊆ K, and fixes mark(x), as E[D] ⊆ E(K); so the stamp moves to e′: g∗ctr(e) = ctr(e′) (EllipticCurveTorsorPoints §3.6(b)), g applied to P_i − ctr(e) − mark(x) gives P_i − ctr(e′) − mark(x), and ρ_(e′)(g·Q) = ρ_e(Q) for every Q, by the last clause of EllipticCurveTorsorPoints §2.3(e), as |e′(g(z))| = |e(z)| for every z. Then (a) with d·P^(−200) = P^(−100) gives the frequency of success; the flashes are the job rates, moved from F_j to K.

Locators: OAI26lib Sp/Events.lean (both, every, branches for (a)–(b); event for (c)); Sp/Stamps.lean (Stamp.scale, Stamp.offset, Catalog.Success, Catalog.Flash, Success.ver, Success.hor, Rated.flash, Rated.success; the private Stamp.move and place_choice).

*Needs:* 1.2, 1.3; 2.7; 3.12; 4.17, 4.18; EllipticCurveTorsorPoints 2.3; EllipticCurveTorsorPoints 3.6; EllipticCurveTorsorPoints 3.13; EllipticCurveTorsorPoints 4.14; EllipticCurveTorsorPointsPartIV 1.8; LocalDifferentsThroughEmbeddings 2.3; Mathlib `IsGalois.card_aut_eq_finrank`, `NumberField.Embeddings.card`.

*Status:* (a)–(e) T1.

**Checks.**

- *Frequencies.* X^(−40) − X^(−10000) ≥ X^(−40)/2 for every X ≥ 2, and 1 − P^(−100) ≥ 1 − 1/X.
- *The intersection bound is sharp.* For [K : ℚ] = 4, a set s of three ring maps (fraction 3/4 = 1 − a with a = 1/4) and a set s′ of two (b = 1/2) may meet in one map, a fraction 1/4 = b − a; a variant with the fraction b·(1 − a) = 3/8 claims more than such a pair gives.
- *Branches of ℚ(i).* For K = ℚ(i), p = 5 and f true exactly at the pads e with e(i) ≡ 2 modulo the maximal ideal, Often(K, 1/2, f) holds, and of the two branches exactly one, σ = 1 or the conjugation, has f(e∘above(σ)) at a given pad e: a·#Gal(K/ℚ) = 1, as (b) says.
- *Scaling by 0.* For n = 0 the conclusion is the stamp 0 of (0·T, 0): the centre of 0·T is 0 and red_e(0) = red_e(mark(0)). It holds and carries no information, which is one reason 2.5 excludes the scale 0.

### Examples

The trivial twist with hor = ver = P ∈ E(K) is a term whose branch points are P − σ⁻¹(P). The heights of the ordinary and coarse terms of a job are at most 4/D and X^22.

### Dependencies

4.16 needs 1.1, 3.9, 3.14, 3.15, EllipticCurveTorsorPoints 3.6, LocalDifferentsThroughEmbeddings 1.2, LocalDifferentsThroughEmbeddings 2.4 and LocalDifferentsThroughEmbeddings 3.8, and LocalDifferentsThroughEmbeddingsPartII 1.1, LocalDifferentsThroughEmbeddingsPartII 1.2 (with the integral interpolation for (d)) and LocalDifferentsThroughEmbeddingsPartII 1.3. 4.17 needs 1.1, 1.2, 3.12, 3.15, 4.16, EllipticCurveTorsorPoints 2.3 and EllipticCurveTorsorPoints 3.6, and EllipticCurveEnvironmentsPartII 4.14; its second Check also uses 3.14. 4.18 needs 1.1 (the index set, levels and allowances), 2.4 (suitable sets), 2.5, 2.6, 2.7, 3.12, 3.15, 4.16, 4.17, EllipticCurveTorsorPoints 2.4, EllipticCurveTorsorPoints 3.6, EllipticCurveTorsorPoints 3.7, EllipticCurveTorsorPoints 3.13 (with the fractions of embeddings) and EllipticCurveTorsorPoints 4.14, and EllipticCurveTorsorPointsPartIV 5.21. 4.19 needs 1.2 (shifting), 1.3, 2.7, 3.12, 4.17, 4.18, EllipticCurveTorsorPoints 2.3, EllipticCurveTorsorPoints 3.6, EllipticCurveTorsorPoints 3.13 and EllipticCurveTorsorPoints 4.14, EllipticCurveTorsorPointsPartIV 1.8 (monotonicity), LocalDifferentsThroughEmbeddings 2.3, and Mathlib's counts of embeddings and of Galois automorphisms.

## Layer 5: the reduction to seeds

This layer realises seed outputs from a centered arena, a rated catalog, a pole and ready fields, and deduces from the failure of seed outputs at large parameters that the periods of twists are bounded, hence the finiteness of Ш_loc(W/ℚ).

### 5.20 Realisation and the reduction to seeds

(a) (Realisation.) If 𝒜 is a centered arena over a number field K Galois over ℚ, C is a catalog rated at the prime of 𝒜, b is a pole for Z_C (4.18(c)) and every F_i of C is ready in 𝒜, then SeedOutput(E, u) holds.

(b) (Headline.) Assume (H1) Approx, the approximation property of EllipticCurveTorsorPoints §3.13(d), and (H2): for every metrized theta model E, SeedOutput(E, u) fails for all large u. Then (LE) of EllipticCurveTorsorPoints §4.16 holds: Ш_loc(W/ℚ) is finite for every Weierstrass curve W over ℚ with nonzero discriminant.

(c) (One curve.) Let E be a metrized theta model such that SeedOutput(E, u) fails for all large u. Then there is N such that for every m ≥ N no twist of E of period m is killed by m. Consequently E has finitely many classes of twists, and Ш_loc(W/ℚ) is finite for every Weierstrass curve W over ℚ with nonzero discriminant that has a frame on E (EllipticCurveTorsorPoints §4.15(a)).

(d) (Tau Ceti's Ш.) Assume (H2). Then (LE) holds, and Tau Ceti's `WeierstrassCurve.sha` of W over ℚ is finite for every Weierstrass curve W over ℚ with nonzero discriminant.

Route (T1).
- (a) 4.19(e) gives offsets o. Fix an edge ε, γ ∈ Γ, a type M and maps x, y, b; let j = (ε, γ). 2.7(b) gives β, and 4.17(a), applied to the terms of j (4.18(c)), the fields F_κ of the d + 1 requests κ the terms of j lie over (the ordinary requests 0, …, d − 1 and j itself), and 4.18(d), gives a switch 𝒮 with table (terms of j, β). For each ℓ apply 4.19(c) to 𝒮 with f = success of o and g = flash of (j, ℓ): at a pad e with f(e), g(e) and f(e∘above(σ)), the stamps of 4.19(d), of the vertical points at e∘above(σ) and of the horizontal points at e, satisfy the hypotheses of 4.17(c), with the identities of 2.7(b), so 𝒮 can shift there.
- (b) By EllipticCurveTorsorPoints §4.17(d), it suffices that for every E there is N such that for every m ≥ N no twist of E of period m is killed by m; this is the first assertion of (c), whose route uses (H1) only through 4.18(b) and uses (H2) for the curve E.
- (c) Fix S suitable for E (2.4). Apply 2.6(c) to the property "Supplied(E, S, u), Wide(E, S, u), and SeedOutput(E, u) fails", which holds for all large u by 4.18(b), 3.15(d) and the hypothesis: for all large m there are such a u and a prime p with timing(S, u, p, m). Suppose T is a twist of period m killed by m. 4.18(a) gives a catalog C rated at p with every F_i a source field for (E, S, u, p); 3.15(c), with the family (F_i) and Z = Z_C (finite and algebraic, 4.18(c)), gives K, a centered arena with prime p, a pole for Z_C and every F_i ready; then (a) gives SeedOutput(E, u), a contradiction. For the consequences: every twist T of E has period at least 1 (EllipticCurveTorsorPoints §4.14(b)); if period(T) = m ≥ N, EllipticCurveTorsorPoints §4.14(d) gives a twist with the class of T killed by m, of period m, which is excluded; so every period divides N!, every class x of a twist has N!·x = 0, and EllipticCurveTorsorPoints §4.17(c) with m = N! gives finitely many classes. Finally EllipticCurveTorsorPoints §4.16(d) maps Ш_loc(W/ℚ) injectively into the classes of twists of E for W with a frame on E.
- (d) (H1) holds by EllipticCurveTorsorPointsPartIV §5.21, so (b) gives (LE); EllipticCurveTorsorPoints §4.16(g) then gives the finiteness of `WeierstrassCurve.sha`.

Compare: TateShafarevichFiniteness §3.1(b) states the finiteness of `WeierstrassCurve.sha` over every number field K given the period bound of its §2.1(iii); (d) is the case K = ℚ given (H2) instead.

*The hypothesis (H2).* (H2) is a hypothesis of (b) and (d), and its form for one curve is that of (c); no statement here proves it. In the collection it is the theorem Assembly.impossible (SF/Assembly/Top.lean), which takes seven class arguments: the tape class, the flag class, the initial-model class, the operations class with its price class, the tensorization class, the edge-collision class and the access class (SF/Tape/Theory.lean, SF/Flags/Basic.lean, SF/Initial/Theory.lean, SF/Ops/Theory.lean, SF/Tensor/Interface.lean, SF/Edge/Interface.lean, SF/Assembly/Access.lean). Three of them are, in words:
- the flag class (SF/Flags/Basic.lean, FlagTheory) extends three classes of the collection's HeckeWeil folder (the cut calculus, the displacement laws and the joint scores, files CutLaw.lean, CallLaw.lean and Scores.lean of lean/OAI/NumberTheory/HeckeWeil/AR), each for every object of one universe, and asks that every rank lattice have a presentation by flags: a type with a cone structure, a cut map to the lattice from that type times ℝ and an index map back that reads the cuts; its instance (SF/Flags/Canonical.lean) takes no class argument;
- the initial-model class (SF/Initial/Theory.lean, InitialTheory), stated under the tape and flag classes, asks for a constant C ≥ 1 such that every script with an invitation and room has a model offering every slot whose fee satisfies the opening estimates for C; its instance (SF/Initial/Launch.lean) has six class arguments, two of them the tape and flag classes, and is obtained from the existence of plans, the second conjunct of the closing statement of ExistenceOfInitialSquares (its filed §23);
- the edge-collision class (SF/Edge/Interface.lean, EdgeCollision), stated under the flag class, asks that for every tensor model, every family of offsets and every pair of registers carrying a marker and a coefficient, some edge have a digit of absolute value at most 1/P⁴, the digit being the pairing of the model's image of the tag readings against the full reading of the pair minus that against its reading without the extra digit, and that the digit not depend on the pair; the theorem of SF/Edge/Collision.lean proves it.

The tape, operations, tensorization and access classes are not described here; the theorems of SF/Tape/Proof.lean and SF/Ops/Proof.lean and the instances of SF/Tensor/Theorem.lean and SF/Assembly/Win.lean provide them, the operations theorem and the access instance under further classes. The collection's final theorem main (ShaFiniteness.lean) applies the reduction of (b) to the approximation theorem and to Assembly.impossible with all seven classes in place. Through the initial-model class, the only route to (H2) known here passes through the statement on zeros of zeta functions of PressureLawsAndTaggedPackets §5.4, used in its §5.8.

Locators: OAI26lib Sp/Main.lean (the private realize, and reduceToSeed); SF/Statement.lean (Sha, MainStatement), SF/Assembly/Top.lean (Assembly.impossible) and ShaFiniteness.lean beside the folder SF (main), located only.

*Needs:* 1.3; 2.4, 2.6, 2.7; 3.15; 4.17, 4.18, 4.19; EllipticCurveTorsorPoints 3.13; EllipticCurveTorsorPoints 4.14; EllipticCurveTorsorPoints 4.15; EllipticCurveTorsorPoints 4.16; EllipticCurveTorsorPoints 4.17; EllipticCurveTorsorPointsPartIV 5.21; Tau Ceti `WeierstrassCurve.sha`.

*Status:* (a) T1. (b) T1 given (H1), (H2) and the instance of the class of place data; (H1) is the theorem of EllipticCurveTorsorPointsPartIV §5.21, and LocalDifferentsThroughEmbeddings §3.8(g) proves the instance. (c) T1 given the instance of the class of place data. (d) T1 given (H2) and the instance of the class of place data.

**Checks.**

- *The divisibility step of (c).* If every twist of E has period at most N − 1, every period divides N!, so N!·x = 0 for every class x of a twist; for N = 4 a class of period 3 has 24·x = 0, and the classes of order dividing 24 are finitely many by EllipticCurveTorsorPoints §4.17(c).
- *(b) from (c).* Every W with nonzero discriminant has a frame on some metrized theta model E (EllipticCurveTorsorPoints §4.15(b)), and (c) for that E gives the finiteness of Ш_loc(W/ℚ); so (b) is the conjunction of (c) over all E, with (H1) in place of EllipticCurveTorsorPointsPartIV §5.21.
- *The hypothesis does not contain the conclusion.* (H2) concerns arenas and switches over number fields, not classes of cocycles: the route reaches twists only through timing (2.6) and the catalog (4.18).

### Examples

For a metrized theta model E of y² = x³ − x and S = {2, 3, 5}, (c) turns the failure of SeedOutput(E, u) at large u into the finiteness of Ш_loc(W/ℚ) for W: y² = x³ − x.

### Dependencies

5.20 needs 1.3, 2.4, 2.6, 2.7, 3.15, 4.17, 4.18, 4.19, EllipticCurveTorsorPoints 3.13, EllipticCurveTorsorPoints 4.14, EllipticCurveTorsorPoints 4.15, EllipticCurveTorsorPoints 4.16 and EllipticCurveTorsorPoints 4.17, EllipticCurveTorsorPointsPartIV 5.21 and Tau Ceti's `WeierstrassCurve.sha`.

## Relation to the manuscript

The manuscript states the step of this part in §2.9 (OAI26TSF, p. 37): Lemma 2.18 (p. 37), Definitions 2.19–2.23 (pp. 38–40) and Proposition 2.24 (p. 40), for a geometrically simple abelian variety X over a number field F with a principal polarisation (§2, p. 16). The differences, the collection's Lean first:

1. The pole is a torsion point of order l^(n₀)·l′^(n₀) from two fresh primes (3.12–3.13); the manuscript uses a root of unity of order a power of l₁l₂ and the hyperplane with coefficients its powers (Lemma 2.18; Definition 2.23).
2. The curve is E over ℚ on the torus and F = ℚ, so every branch is active; in the manuscript the active branches have proportion 1/[F : ℚ] (Definition 2.19).
3. The markers x, y, b are arbitrary maps on an arbitrary type (1.3(c)); Definition 2.21 draws them uniformly at random.
4. The terms are those of a padded binary encoding with cap = X^200000 rows (2.7), with arguments on every branch; the table of Definition 2.21 has O(m₀·log W + log|Γ|) ≤ P^(A∗) terms and arguments zero off the active branches.
5. The frequencies (4.19(c)) are events of mass at least 1/(2·X^40) with a branch fraction at least 1 − 1/X; Proposition 2.24(1) has f − O(P^(−100)) and [F : ℚ]^(−1)·(1 − O(P^(−100))).
6. The heights (4.18(d)) are at most X^(−50B) = P^(−B/2) for ordinary arguments, the form of Proposition 2.24(2) with B = 2·10^8 where the manuscript chooses B large (p. 38), and at most X^22 for the coarse argument, against O(1 + P^(0.6 − 0.4/g)).
7. The unit is a root of X^n − wX − 1 with |g(θ)| ≤ exp(1) that opens the field (3.8–3.9); Proposition 2.24(3) asks that the conjugates of θ generate the local integers over their maximal unramified subring; here the opening gives a uniformiser of loc(K, e), to which 4.16(d) applies the integral interpolation of LocalDifferentsThroughEmbeddingsPartII §1.2(k).
8. The ramification over the exceptional set is at most L² = (log P)² (1.1(b)), and lightness is at most P^2000 (1.1(c)); the manuscript's (2.4) (p. 40) bounds the first sum by O(log P) and the weighted sum by P^(A∗).
9. Avoidance is asked at p and at the hot primes for all multiples by powers of 2 (1.1(c)); the manuscript asks the pole section not to vanish at the multiples by D and by d_F, on reduction above S, above p and above every prime ramified in K.
10. The requests are 2^i (i < d) and Σ_i ε_i·2^i (2.5) with P^101 ≤ log m ≤ P^103 (2.6); the manuscript represents 2^(i−1) times the class and the combinations Σ_i ε_i·2^(i−1), with D ≤ P^B, m₀ = ⌊P^100⌋ and W about P^30001 (p. 38), against D = X^(2·10^10), d = P^100 and W = X^6000100 here.
11. The arena adds to the field a square root of −1, a point of order 15, the inclusion E[D] ⊆ E(K) and the action on Γ with its inertia law.
12. The headline (5.20(b)) is stated given (H2); the manuscript concludes its argument in §30, "Proof of finiteness and applications" (p. 599).

## Downstream consumers

This is the last part of the family EllipticCurveTorsorPoints. Its headline 5.20 is the statement into which the family's two theorems, the reduction to unbounded periods (EllipticCurveTorsorPoints §4.17(d)) and the approximation property (EllipticCurveTorsorPointsPartIV §5.21), are composed. AbelianTorsorPointsPartVI, the counterpart of this part that the family plans for the collection's ambient abelian varieties, would take from it the lifts and covering of the Conventions, the places above a prime (1.3(a)), the bounds on the scales of requests (2.5), unramified enlargements with an opening unit (3.9), the batch (3.10), lifts from inertia (3.14(a)), the route of 4.16(d) and the counting of fractions of embeddings (4.19(a)–(b)). A roadmap stating the collection's proof of (H2) would apply 1.1–1.3 for SeedOutput and 5.20(c) for its form for one curve.

## Scope and ownership

This roadmap owns the scales of terms, arenas, switches, the places of a number field above a prime, realisation, prepared offsets and SeedOutput (1.1–1.3); the starter field, suitable sets, jobs and requests with the bounds on their scales, timing and encodings (2.4–2.7); the unit trinomial and the simultaneous uniformiser, unramified enlargements with an opening unit, the batch and its budget, fresh primes, the reduction subgroup at a pad with the separation of torsion of order prime to p and avoidance, the torsion pole, lifts from inertia, the action on Γ and the stage Wide (3.8–3.15); terms, tables, stamps, the catalog, the counting of fractions of embeddings and the events at the working prime (4.16–4.19); and the reduction to seeds (5.20). Of these, 1.3(a), 3.8–3.10, 3.14(a) and 4.19(a)–(b) are general statements on number fields inside ℂ, 3.12(e) is a general statement on theta models at a pad, and 2.5 is a statement on jobs and requests; they are stated and proved here, and belong with parts that the family plans and that would take them over: LocalDifferentsThroughEmbeddingsPartIII for the first, EllipticCurveEnvironmentsPartIII for 3.12(e), and AbelianTorsorPointsPartVI for 2.5. Each of these sections says so, and states its notions for every number field (for 3.12(e) every theta model and every pad, for 2.5 every d and every finite abelian group) in which they make sense.

Stated by other roadmaps and cited:
- the parameter u with its scales, horizontal sums, edges and tags, heights, twists with their centres, fields of definition, division fields with their degree, inertia and ramification, the transport of ρ between pads with one absolute value, Input, Fine, the fractions of embeddings Often and the approximation property, classes and periods, frames, Ш_loc(W/ℚ), (LE), its comparison with Tau Ceti's Ш, and the finiteness of classes of bounded period with the reduction to unbounded periods: EllipticCurveTorsorPoints; the monotonicity of fractions of embeddings and the theorem that the approximation property holds: EllipticCurveTorsorPointsPartIV §§1.8(a) and 5.21;
- fields inside ℂ, pads, local differents, inertia, the embeddings above a prime, the centre of an embedding and the class of place data: LocalDifferentsThroughEmbeddings; the laws of local differents and inertia orbits, with uniformisers, the last break and integral interpolation: LocalDifferentsThroughEmbeddingsPartII;
- theta models, grids, the coordinates and the chord law on T², worlds, good primes, ρ and δ: EllipticCurveEnvironments with its Part II;
- Unram, diffLog, R_K and the embeddings of a number field: PressureLawsAndTaggedPackets and PressureLawsAndTaggedPacketsPartIII, Conventions.

Not treated here: the collection's proof of (H2) and its seven classes (5.20, the paragraph on (H2)); abelian varieties of higher dimension, whose arenas, encodings, catalog and stage the family plans for AbelianTorsorPointsPartVI, for the collection's ambient abelian varieties; the manuscript's §2.9 in its own form (Relation to the manuscript, above).

## Exact supplier contracts

### From Mathlib

`Nat.exists_prime_lt_and_le_two_mul_eventually` (Bertrand's postulate for n ≥ 512, NumberTheory/Bertrand.lean), `Nat.forall_exists_prime_gt_and_modEq` (Dirichlet's theorem in the form: for q ≠ 0 and a prime to q there are primes p > n with p ≡ a modulo q, NumberTheory/LSeries/PrimesInAP.lean), `Nat.exists_infinite_primes` (Data/Nat/Prime/Infinite.lean), `Matrix.card_GL_field` (the order of GL_n over a finite field, LinearAlgebra/Matrix/GeneralLinearGroup/Card.lean), `IsDedekindDomain.exists_forall_sub_mem_ideal` (the Chinese remainder theorem for finitely many distinct primes with exponents, RingTheory/DedekindDomain/Ideal/Lemmas.lean), `NumberField.Embeddings.card` (a number field K has [K : ℚ] ring maps into an algebraically closed field of characteristic 0, NumberTheory/NumberField/InfinitePlace/Embeddings.lean), `IsGalois.card_aut_eq_finrank` (FieldTheory/Galois/Basic.lean), `algebraicClosure` and `IsAlgClosed.exists_root` (a polynomial of positive degree over an algebraically closed field has a root), `addOrderOf` (0 at elements of infinite order), `PadicComplex.norm_extends'` and `Padic.norm_natCast_eq_one_iff` (an integer prime to p has absolute value 1 in ℂ_p, for 3.12(e)), `AddSubgroup`, `QuotientAddGroup.mk'`, `IsGalois` (with its instance for the compositum of two Galois intermediate fields), `NumberField`, `PadicComplex`, `Polynomial`, `ZMod`, `Nat.Primes`, `Nat.floor`, `Filter.atTop`, `Real.log`.

### From Tau Ceti

`WeierstrassCurve.sha` (AlgebraicGeometry/EllipticCurve/GaloisCohomology/Selmer/NumberField.lean), through EllipticCurveTorsorPoints §4.16(g), in 5.20(d). `WeierstrassCurve.Affine.Point.reduction` (AlgebraicGeometry/EllipticCurve/Affine/Point/Reduction.lean) and `WeierstrassCurve.eq_zero_of_mem_kerReduction_of_nsmul_eq_zero` (AlgebraicGeometry/EllipticCurve/FormalGroup/Point/Torsion/Basic.lean), for the comparison of 3.12 only.

### From TauCetiRoadmap.EllipticCurveTorsorPoints

§1.1 ((a) the parameter u and its scales; (b) their limits along large u; (c) horizontal sums, edges and tags on Γ); §2.2 (E(K), algebraic points); §2.3(e) (transport of ρ along automorphisms of ℂ, its dependence on restrictions, and, at finite worlds w, w′, ρ_(w′)(g·P) = ρ_w(P) whenever |g(x(P))|_(w′) = |x(P)|_w); §2.4 (the canonical height: cofiniteness of good primes, quadraticity, invariance under AutC and torsion); §3.6 (twists, the twisted action, centres and their transport, T(K)); §3.7 (finite orbits of algebraic points under the twisted action); §3.9 (division fields: ℚ(E[m]) ⊆ K iff E[m] ⊆ E(K), Galois, degree dividing #GL₂(ℤ/m)); §3.10(c) (ℚ(E[m]) is unramified at good p ∤ m); §3.11(b) (diffLog(ℚ(E[m^k]), p) ≤ log p − log‖[ℚ(E[m]) : ℚ]‖_p for p ∤ m); §3.13 ((a) Input, (b) Fine, (c) the fractions of embeddings Often, (d) Approx); §4.14 (classes and periods, hardness from the period, killing by m in a class, scaling with period(T) ≤ |n|·period(n·T)); §4.15 (frames and their existence); §4.16(d) and (LE), and §4.16(g) (Tau Ceti's Ш is finite under (LE)); §4.17(c)–(d) (finitely many classes killed by m; the reduction to unbounded periods).

### From TauCetiRoadmap.EllipticCurveTorsorPointsPartIV

§1.8(a): Often_K(θ, φ) implies Often_K′(θ, φ) for number fields K ⊆ K′. §5.21: the approximation property of EllipticCurveTorsorPoints §3.13(d) holds.

### From TauCetiRoadmap.LocalDifferentsThroughEmbeddings

§1.1 ((e) fixing composita and generated fields); §1.2 ((a) number fields, composita, alg; (b) restrictions of AutC and of pads onto the ring maps of a number field; (c) the index [K : ℚ]; (e) hull and the criteria for Galois fields); §2.3 ((a) padQ and padAlg; (d) the isometry by an element fixing K between pads with one absolute value on K); §2.4 ((b) ur, inertia, and inertia fixing padQ); §3.5 ((d) integrality of O_K at every pad; (e) the ring maps inducing a prime 𝔭 above p number e_𝔭f_𝔭 = [K_𝔭 : ℚ_p]); the Conventions (inertial elements at a ring map K → ℂ_p); §3.8 ((c): diffLog ≥ 0, cofiniteness of Unram, R_K = Σ diffLog over a set outside which Unram holds; (g): the class of place data holds); §3.9 ((a) the centre 𝔭_v of a ring map v : K → ℂ_p; (b) equal centres exactly for equal absolute values on K).

### From TauCetiRoadmap.LocalDifferentsThroughEmbeddingsPartII

§1.1 (the laws of local differents, laws 2, 3, 4, 8, 9 and 10 among them, and the consequences (c): Unram iff inertia fixes, Unram passes to subfields, composita and images, localDiff ≤ log p + log[K : ℚ]); §1.2 (stab, Orbit, emb, idx and rad; (a) uniformisers and the ring maps congruent to e|_K on O_K; (b) localDiff ≥ (log p)/2 when the inertia orbit has two elements; (b′)(i) idx(K, e) is the ramification index of the prime below e; (f) averages and diffLog of a compositum; (h) the last break; (i) loc(K, e) and its representatives; (k) integral interpolation at a uniformiser of loc(K, e)); §1.3 (the class of laws holds).

### From TauCetiRoadmap.EllipticCurveEnvironments

§1.1(b)–(c) (grids G_n ≅ (ℤ/n)², points of order n); §3.8(b), (d) (the coordinates x, y on T²: x(−P) = x(P), y(−P) = −y(P); the chord law for P, Q, P + Q ≠ 0 with the slope m(P, Q)); §3.9(b) (a chord satisfies xu + uX + Xx = a − 2m(y − mx) and xuX = (y − mx)² − b); §3.10(a) (a theta model of y² = x³ + ax + b has A = a and B = b, with the chord slopes of §3.8(d)); §4.11(b)–(d) (good primes; metrized theta models with δ_w; δ_w(0) = 0).

### From TauCetiRoadmap.EllipticCurveEnvironmentsPartII

§2.7(a)–(b) (the disc function ρ_w at a place over a prime: ρ(0) = 0, evenness, ρ = 0 only at 0, the ultrametric law and ρ(nP) ≤ ρ(P), ρ < 1 iff |x| > 1, 0 ≤ ρ ≤ 1, and ρ(P)²·max(1, |x(P)|) = 1 = ρ(P)³·max(1, |y(P)|) for P ≠ 0); §4.14(a), (c) (δ even; δ = ρ at good primes).

### From TauCetiRoadmap.PressureLawsAndTaggedPackets and PressureLawsAndTaggedPacketsPartIII

The Conventions of both (R_K, Arch K and the ring maps K → ℂ_p; Unram and diffLog), and PressureLawsAndTaggedPacketsPartIII §3.6 behind them. PressureLawsAndTaggedPackets §§5.4 and 5.8 are named in the paragraph on (H2) only.

## References

- OAI26TSF: OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, OpenAI Math Release preprint, December 19, 2026 edition, not peer reviewed. §2 (p. 16), §2.9 with Lemma 2.18 (p. 37), Definitions 2.19–2.23 (pp. 38–40), Proposition 2.24 (p. 40), §30 (p. 599); the closing comparison only.
- OAI26lib: OpenAI, formal library accompanying the OpenAI Math Release preprints, folder lean/OAI of the repository openai/math, commit 25d68c0; files of lean/OAI/NumberTheory/ShaFiniteness named at each section, and lean/OAI/NumberTheory/RankCircuits/EC/Parameter.lean for 3.12(e).
