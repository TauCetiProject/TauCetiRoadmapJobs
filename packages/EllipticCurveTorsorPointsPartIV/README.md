# Roadmap: elliptic curve torsor points, part IV: two prescribed reductions on an elliptic curve over ℚ

**Summary.** This roadmap serves the finiteness of Tate–Shafarevich groups of abelian varieties over number fields, which TateShafarevichFiniteness reduces to a bound on periods. For elliptic curves over ℚ a machine-written source collection reaches it from one named input by composing the theorem proved here, two prescribed reductions on every twist of large period, with the reduction of finite Tate–Shafarevich groups over ℚ to seeds of EllipticCurveTorsorPointsPartV. This part builds the construction behind that theorem and proves the *approximation property* that EllipticCurveTorsorPoints defines.

As there, an elliptic curve y² = x³ + ax + b over ℤ is a *metrized theta model* E on the torus T² = (ℝ/ℤ)², with a metric at every place of ℂ, and a *twist* T is a cocycle on the automorphisms of ℂ with values in T², with a *centre* ctr(e) at every isomorphism e : ℂ → ℂ_p. A parameter u fixes t ≥ exp(10^100) and the sizes X = 2^t, P = X^100, L = 100·log X and D = P^B with B = 2·10^8. A prime is *good* if it is at least 5 and prime to 4a³ + 27b².

The headline theorems, for a finite set S of primes containing every bad prime and all large u:

- *Two prescribed reductions.* Let p ∉ S be a prime with P ≤ log p ≤ 2P, and T a twist killed by some M with p ≤ M and log M ≤ P^103, every orbit of whose twisted action has at least P^(10B) points. Then T has a point Q of height at most P²/D² over a number field K that contains the D-torsion, is unramified at p, and has log[K : ℚ] ≤ P^110, root discriminant logarithm at most P^900 and local differents at most L·√L over S. At a fraction at least 1 − P^(−200) of the embeddings K → ℂ_p, Q reduces to the centre plus a D-torsion point. For each D-torsion point τ, T also has a point of height at most X^20·√X, with the same control of its field, reducing to the centre and to the centre plus τ, each at a fraction at least X^(−40) of the embeddings.
- *The ordinary request without hardness.* Without the condition on orbits, and for every level n ≤ D whose prime factors lie in S, T has such a point of height at most P²/n² reducing to the centre plus an n-torsion point at a fraction at least 1 − P^(−200) of the embeddings.

How it sits in Tau Ceti: EllipticCurveTorsorPoints supplies the parameter, heights, twists, division fields and the definition of the property; EllipticCurveTorsorPointsPartIII supplies sections of theta bundles as functions on points, root location, small spanning sections and root discriminants; LocalDifferentsThroughEmbeddings and its Part II supply pads, local differents and the laws they obey, on which this roadmap builds the approximation of sections, Siegel's lemma with congruences and the fractions of embeddings that it applies; EllipticCurveEnvironments and its Parts II and III supply the model and its metrics; EllipticCurveTorsorPointsPartV applies the headline.

## How to read the build

- Layer 0 has the arithmetic of number fields inside ℂ that the later layers apply at pads: representative pads and isometries of pads, approximation at finitely many places, equivariant functions with the approximation of sections, and Siegel's lemma with congruences.
- Layer 1 has the local tools at a pad over p: distances and samples, marks, cheap and tight sections, forcing and prescription at finitely many primes, cluster sets that place zeros near marks, an Eisenstein-type template at a second prime, and fractions of embeddings.
- Layer 2 harvests a point of small height from the zeros of one section and releases it by division.
- Layer 3 builds tight sections from a sparse section and one conjugation. This is the only place where the condition on orbits is used.
- Layer 4 builds, without hardness, an auxiliary origin of height at most e^(−P) over a field of adelic cost at most P^220, from templates of torsion blocks.
- Layer 5 prepares the fields, runs the stage and proves the headline.

## Conventions

- **Numbering.** The other parts of the family and the roadmaps that use this one cite its sections as §1–§21 with their clause letters. Here the minor id is that number and the major id the layer: §§1–8 are 1.1–1.8, §§9–10 are 2.9–2.10, §§11–12 are 3.11–3.12, §§13–17 are 4.13–4.17 and §§18–21 are 5.18–5.21. So "§n(x)" in the family's numbering is clause (x) of the section whose minor id is n (§8(b) is 1.8(b), §21 is 5.21). The clauses this roadmap adds take the next free letter of their section: 1.4(d), 4.13(b), 4.17(b), 5.18(d)–(e), 5.19(b), 5.20(c) and 5.21(c). The family's §22, a comparison with the manuscript, is the section "Relation to the manuscript" after Layer 5. The sections 0.23–0.25 of Layer 0 have no number in the family's numbering; their minor ids follow its §22.
- **Citations of the family.** The other roadmaps of the family are cited by section ids whose minor id is the family's § number:

  | Roadmap | Family's §§ | Section ids |
  | --- | --- | --- |
  | EllipticCurveTorsorPoints | 1, 2–5, 6–13, 14–17 | 1.1, 2.2–2.5, 3.6–3.13, 4.14–4.17 |
  | EllipticCurveTorsorPointsPartIII | 1–10, 11 | 2.1–2.10, 3.11 |
  | LocalDifferentsThroughEmbeddings | 1–2, 3–4, 5–9, 10–12 | 1.1–1.2, 2.3–2.4, 3.5–3.9, 4.10–4.12 |
  | LocalDifferentsThroughEmbeddingsPartII | 1(a), 1(c), 2, 1(b) | 1.1(a), 1.1(c), 1.2, 1.3 |
  | EllipticCurveEnvironments | 1–3, 4–7, 8–10, 11–14 | 1.1–1.3, 2.4–2.7, 3.8–3.10, 4.11–4.14 |
  | EllipticCurveEnvironmentsPartII | 1–6, 7–8, 9–13, 14–15 | 1.1–1.6, 2.7–2.8, 3.9–3.13, 4.14–4.15 |
  | EllipticCurveEnvironmentsPartIII | 1–4, 5–9, 10–14, 15–17 | 1.1–1.4, 2.5–2.9, 3.10–3.14, 4.15–4.17 |

  Every citation of these roadmaps names the roadmap in full and carries the section sign. The needs line of a section lists, with their ids, the sections of this roadmap, the sections of EllipticCurveEnvironments and of PressureLawsAndTaggedPacketsPartIII and the Mathlib declarations it uses; the other roadmaps of this table it names without ids, and the Dependencies paragraph at the end of its layer lists, for each section, every section of every supplier that the section uses. "Law k" is law k of the class of laws of local differents, LocalDifferentsThroughEmbeddingsPartII §1.1(a).
- **The curve.** E is a metrized theta model (EllipticCurveEnvironments §4.11(c)) with integers a, b and 4a³ + 27b² ≠ 0, on the torus T². Its points are written Q, R, U, V, Y, finite sets of points Z, and g·Q is the action of g ∈ AutC (additive, with x(g·Q) = g(x(Q)) and y(g·Q) = g(y(Q))). E[n] is the kernel of multiplication by n on T²: the grid G_n of EllipticCurveEnvironments §1.1(b), with n² points for n ≥ 1. A prime is *good* if it is at least 5 and prime to 4a³ + 27b² (EllipticCurveEnvironments §4.11(b)). For K ∈ Amb, E(K) is the set of points with coordinates in K (EllipticCurveTorsorPoints §2.2), and E(alg) is the set of algebraic points.
- **Fields and pads.** Amb, AutC, alg and "g fixes K" are as in LocalDifferentsThroughEmbeddings §1.1. A *pad* at a prime p is a field isomorphism e : ℂ → ℂ_p, with padQ e and padAlg e as in LocalDifferentsThroughEmbeddings §2.3(a), inertia e as in LocalDifferentsThroughEmbeddings §2.4(b) and localDiff(K, e) as in LocalDifferentsThroughEmbeddings §2.4(a). e∘g is the pad z ↦ e(g(z)), and for any world w, w·g is the world with |z|_(w·g) = |g(z)|_w (LocalDifferentsThroughEmbeddings §4.11(a)). PadIso(e, e′, g) for pads e, e′ at p and g ∈ AutC means |e′(g(z))| = |e(z)| for every z ∈ ℂ (0.23(b)); PadIso(e∘g, e, g) always holds. Representative pads over a number field K are those of 0.23(a), and every pad at p is PadIso to a representative pad over K by some g fixing K (0.23(b)). K^g = K ⊔ g(K). For a number field K: R_K = log|disc K|/[K : ℚ]; Unram(K, p) means p ∤ disc K; adelicCost K = 100(1 + log[K : ℚ])² + R_K (LocalDifferentsThroughEmbeddings §3.8(a)).
- **Metrics.** ρ_w is the disc function at a world w (EllipticCurveEnvironmentsPartII §2.7), δ_w the metric of E (EllipticCurveEnvironments §4.11(c)), s_w the slack (EllipticCurveEnvironmentsPartII §4.14(b)), green_w equal to 1 at 0 and δ_w elsewhere (EllipticCurveTorsorPoints §2.3(a)), and height the height of EllipticCurveTorsorPoints §2.4. At a world given by a pad e we write ρ_e, δ_e, s_e, green_e and |·|_e. At a pad over a good prime, s_e = 1 and δ_e = ρ_e (EllipticCurveEnvironmentsPartII §4.14(c)). The local parameter of a point is λ(Q) = x(Q)/y(Q): EllipticCurveEnvironmentsPartIII §1.1 writes it t(Q).
- **Sections.** Sects(m, d) is the space of sections of level m and degree d, functions on T² (EllipticCurveTorsorPointsPartIII §2.1(a)). The canonical value at a world w is fee_w f(Q) = |f(Q)|_w·green_w(mQ)^d (EllipticCurveTorsorPointsPartIII §2.1(c)), taken at the level and degree of the space in which f is considered. "fee_w f ≤ c" means fee_w f(Q) ≤ c for every Q. A *split section* is a nonzero f ∈ Sects(m, d) with m²d distinct zeros, which are then all its zeros (EllipticCurveTorsorPointsPartIII §2.2(b)). σ_E ∈ Sects(1, 1) is the section equal to 0 at 0 and 1 elsewhere, with fee_w σ_E = δ_w, and x_E ∈ Sects(1, 2) the section equal to 1 at 0 and x(Q) elsewhere (EllipticCurveTorsorPointsPartIII §2.3(a)–(b)). f is *equivariant over K* if f(g·Q) = g(f(Q)) for every Q and every g fixing K (0.24, for the map g ↦ (Q ↦ g·Q)). Level is 1 unless said otherwise.
- **Twists.** A twist T has cocycle c, the twisted action g∗Q = g·Q + c(g) and centres ctr(e) at every pad (EllipticCurveTorsorPoints §3.6). Q ∈ T(K) means g∗Q = Q for every g fixing K ("Q is T-defined over K"). field_T(K, Q) is the field of definition and O_K(Q) the orbit (EllipticCurveTorsorPoints §3.7). "Killed by m" and "η-hard" are as in EllipticCurveTorsorPoints §3.6(a). f is *twist-equivariant over K* if f(g∗Q) = g(f(Q)) for every Q and every g fixing K.
- **Parameters and predicates.** Of the constants of EllipticCurveTorsorPoints §1.1 only t = t(u), X = 2^t, P = X^100, L = 100·log X, B = 2·10^8 and D = P^B = X^(2·10^10) occur here; "for all large u" is as there. Note L = log P and log D = B·log P = 2·10^8·L. This roadmap fixes four further sizes: the *first degree* d_u = X^30000, the *stage degree* J_u = 8X^30000, the *pair count* k_u = 8X^29960 and the *sparse count* m_u = 512X^29920, all natural numbers, with k_u/J_u = X^(−40). Input(S, u, p, M, T), Fine(S, u, p, T, K, Q), Often_K(θ, φ) and the approximation property are EllipticCurveTorsorPoints §3.13(a)–(d). The relevant clauses are recalled where they are used.
- **One meaning per letter.** The letters a, A, C, d, g, h, r and W of EllipticCurveTorsorPoints §1.1 do not occur as its constants here. In this roadmap a, b are the coefficients of the curve, A(e, i) are marks, d is a degree and g is an automorphism of ℂ. Number fields are written K, K′, K₁, F, F₀ and G. Further local letters: r_p = 1/p is the cluster radius, κ a cheap spanning constant, Ω a cost, α the weight of a wallet, η a hardness threshold, θ a fraction, ε a bound in nearness, Φ a set of sections, f₀ a template section, ω_i offsets, β a block datum with ν = #I blocks and radius ϱ, γ a positive constant of factorisation, and Z_R a set of neighbours. The height of a point is written height(Q). Layer 0, which concerns number fields alone, fixes its own local letters at the head of each of its sections.
- **Logarithms.** log 0 = 0, as for Mathlib's `Real.log`.
- **Class arguments and deep terms.** In the collection's Lean the theorems of 1.7(b), 2.9(b), 2.10, 5.18(c), 5.19, 5.20 and 5.21 and the laws of wallets in 5.18(b) take one class argument, the class of laws of local differents (LocalDifferentsThroughEmbeddingsPartII §1.1(a)). It is closed by LocalDifferentsThroughEmbeddingsPartII §1.3, so no statement here is conditional on it, and it is not carried as a hypothesis. The class of place data (LocalDifferentsThroughEmbeddings §3.8(b)) is an argument of no declaration restated here, but its instance lies on several routes:
  - approximation at finitely many places and the approximation of sections (0.23(c), 0.24(c)) in 1.4 and 4.17;
  - small integers spanning a number field, and with them Siegel's lemma with congruences (0.25(a), (d)), in 3.11;
  - the root discriminant of the field of a point (EllipticCurveTorsorPointsPartIII §2.10(b)) in 2.10 and 4.17;
  - green scaling (EllipticCurveTorsorPointsPartIII §3.11(b)) in 3.12, along the collection's route only;
  - small spanning sections (EllipticCurveTorsorPointsPartIII §2.9(c)) in 4.17;
  - hence 2.9 and 5.18–5.21.

  The collection proves that instance by a closed term (OAI26lib RC/Place/Complete.lean, placeAPI), and LocalDifferentsThroughEmbeddings §3.8(g) states its proof; this roadmap does not. No other deep term occurs.
- **Conventions with witnesses.**
  - *The cluster radius.* On y² = x³ − 2 at a pad e over 5, the point Q = (3, 5) has ρ_e(Q) = 1 and 2Q = (129/100, −383/1000) has |x(2Q)|_e = 25, so dist_e(2Q, 0) = 25^(−1/2) = 1/5 = r_5 (the witness of EllipticCurveEnvironmentsPartII, Conventions). The distance is ρ_e of a difference, not |x| of it: the latter would give 25.
  - *The direction of PadIso.* PadIso(e∘g, e, g) holds for every pad e and every g, as |e(g(z))| = |(e∘g)(z)|; the law of marks with it reads g·A(e∘g, i) = A(e, i). For the pins of 1.2(b) with n = 1 and ω = 0 it gives g·pin(e∘g, i) = g·ctr(e∘g) − g·U = ctr(e) − c(g) − g·U = pin(e, i) + (U − g∗U), by the first law of centres g·ctr(e∘g) + c(g) = ctr(e). This is the relation 3.12 uses, with V = U − g∗U; it puts g on the pad e∘g, not on e.
  - *The sign of a pin.* With pin(e, i) = n(ctr(e) − U) + ω_i, Y = nQ and Q₁ = U + Q: Y − pin(e, i) = nQ − n·ctr(e) + nU − ω_i = n(Q₁ − ctr(e)) − ω_i, the quantity of the release theorem 2.10(c).
- **Words with other meanings.**

  | Here | Not to be confused with |
  | --- | --- |
  | cheap and tight sections (1.3) | the costs and cheap words of PressureLawsAndTaggedPackets |
  | marks (1.2(a)) | the tagged marks of InterpolationAtRetainedPlaces |
  | pins (1.2(b)) | the pins of SimultaneousArithmeticRealization |
  | a harvested point (2.9) | the harvest class of PressureLawsAndTaggedPackets and its Part IV |
  | a switch (5.21(b)) | the switches of ObstructionToMixingPartII–III and SimultaneousFeasibilityOfPricesPartIII–IV |
  | games, the stage (5.18, 5.19) | the stages and games of PressureLawsAndTaggedPacketsPartV and RestrictionToSynchronizedIntervalsPartII |
  | wallets, ready fields (5.18) | the wallets of SimultaneousFeasibilityOfPrices and GlobalAndLocalRegistersPartV; the readiness of SimultaneousArithmeticRealizationPartV and SimultaneousFeasibilityOfPricesPartIV |
  | a target of precision n (4.16(b)) | the targets of the approximation of sections (0.24(c)) |
  | probes (4.15) | the probes of root location in EllipticCurveTorsorPointsPartIII §2.7(c), which they serve |
  | the centre ctr(e) (EllipticCurveTorsorPoints §3.6) | the centre of an embedding of LocalDifferentsThroughEmbeddings §3.9 |

  Cheap, tight, marks, pins, cluster sets, landing, bulk, harvest, release, games, wallets, ready, blocks, targets and the stage are the collection's names, defined where they first appear. Where the manuscript has a name (switch, ordinary request, centre, origin), it leads.
- **Statuses and sources.** Each section carries a status. *T1*: the route written is complete from Mathlib, the cited sections of other roadmaps and earlier sections, with every numerical inequality written out. The collection's Lean closes the numerical side conditions by its decision procedure (its tactic money), which displays no inequality. "Proved in the collection's Lean development" means that the statement restates a declaration of the files its Locators line names, proved there by a closed term. Every theorem of 0.23–5.21 is such a restatement, apart from the clauses *argued here*, which are proved by the route written in this roadmap. OAI26lib is the collection's formal library at commit 25d68c0, cited by path and declaration name in plain type, with SF = lean/OAI/NumberTheory/ShaFiniteness and RC = lean/OAI/NumberTheory/RankCircuits; these are the library's names, not Lean names of this roadmap, and a name marked (private) is a private declaration of its file, readable there but not from outside it. OAI26TSF is the manuscript, cited by printed number and page; it serves only the comparison after Layer 5. Both texts are machine-written and unrefereed. Backticked names are Mathlib declarations.

## Layer 0: number fields inside ℂ: representative pads, equivariant functions and Siegel's lemma

This layer states the arithmetic of number fields inside ℂ that the later layers apply at pads: one representative pad for each place above a prime, isometries between pads, approximation at finitely many places, equivariant functions with the approximation of sections, and Siegel's lemma with congruences at the pads over one prime. These statements belong with LocalDifferentsThroughEmbeddingsPartIII, the part of the family of LocalDifferentsThroughEmbeddings planned for approximation, rounding and Siegel's lemma in number fields inside ℂ, equivariant functions and fractions of embeddings; they are stated here in that generality. The layer concerns number fields alone, and its letters are local to it, fixed at the head of each section.

### 0.23 Representative pads, isometries of pads and approximation at finitely many places

Let K ∈ Amb be a number field and p a prime. For a pad e at p, padV_K(e) is the absolute value z ↦ |e(z)| on K.

(a) *Representative pads.* For each absolute value on K of the form padV_K(e), fix by choice one pad at p inducing it; a pad at p is *representative over K* if it is the pad so chosen for its absolute value. Every pad e at p has a representative pad e′ over K with |e′(z)| = |e(z)| for every z ∈ K, and two representative pads over K that induce the same absolute value on K are equal. Through e ↦ 𝔭_(e|_K), the representative pads over K at p correspond one to one to the primes of O_K above p.

(b) *Isometries of pads.* For pads e, e′ at p and g ∈ AutC, PadIso(e, e′, g) means |e′(g(z))| = |e(z)| for every z ∈ ℂ. Then PadIso(e′, e, g⁻¹) holds, and PadIso(e∘g, e, g) holds for every pad e at p and every g ∈ AutC. Under PadIso(e, e′, g), g maps padQ e onto padQ e′, and, when g fixes K, it maps K ⊔ padQ e onto K ⊔ padQ e′. Every pad e at p has a representative pad e′ over K and some g ∈ AutC fixing K with PadIso(e, e′, g).

(c) *Approximation at finitely many places.* Let S be a finite set of primes and n_p ∈ ℕ for p ∈ S, and for each p ∈ S and each representative pad e over K at p let ϑ(p, e) ∈ K ⊔ padQ e. Then some z ∈ K satisfies:
- |e(z − ϑ(p, e))| ≤ p^(−n_p) at every representative pad e over K at every p ∈ S;
- |v(z)| ≤ 1 for every prime q ∉ S and every ring map v : K → ℂ_q;
- |σ(z)| ≤ exp(adelicCost K + Σ_(p∈S) n_p·log p) for every ring map σ : K → ℂ.

These statements belong with the representative pads and the approximation at finitely many places of LocalDifferentsThroughEmbeddingsPartIII.

Route (T1). (a) A choice of one pad for each absolute value in the image of padV_K exists, and the chosen pad induces that absolute value; two representative pads inducing one absolute value are both the pad chosen for it. For ring maps v, w : K → ℂ_p, |v(·)| = |w(·)| on K exactly when 𝔭_v = 𝔭_w (LocalDifferentsThroughEmbeddings §3.9(b)); every ring map K → ℂ_p is e|_K for some pad e (LocalDifferentsThroughEmbeddings §1.2(b)); and every prime of O_K above p is 𝔭_w for some w, the ring maps inducing it numbering its local degree, which is at least 1 (LocalDifferentsThroughEmbeddings §3.5(e)). (b) Substituting g⁻¹(z) for z gives the inverse, and PadIso(e∘g, e, g) is the definition. e′∘g is a pad at p with |(e′∘g)(z)| = |e(z)| for every z, so padMap(e′∘g) = padMap e (LocalDifferentsThroughEmbeddings §2.3(d)); that is, g∘padMap e = padMap e′, so g(padQ e) = padQ e′, and g(K ⊔ padQ e) = K ⊔ padQ e′ when g fixes K. Last, (a) gives a representative pad e′ with |e′(z)| = |e(z)| on K, and LocalDifferentsThroughEmbeddings §2.3(d) gives g fixing K with |e′(g(z))| = |e(z)| for every z ∈ ℂ. (c) For each p ∈ S and each representative pad e over K at p, density (LocalDifferentsThroughEmbeddings §2.3(f)) gives z_e ∈ K with |e(z_e − ϑ(p, e))| < p^(−n_p). Let z′ : Place K → K take the value z_e at every finite place fin(p, v) with p ∈ S, e being the representative pad with padV_K(e) = |v(·)|, and the value 0 at every other place. It vanishes outside finitely many places and takes one value at places with one absolute value, an archimedean and a finite place never having the same absolute value (LocalDifferentsThroughEmbeddings §3.7(b)). Let Δ be adelicCost K + Σ_(p∈S) n_p·log p at the archimedean places, −n_p·log p at the finite places over p ∈ S, and 0 elsewhere. It is a divisor of K (LocalDifferentsThroughEmbeddings §3.7(a)), realised by p^(n_p) and by 1, and its degree (LocalDifferentsThroughEmbeddings §3.5(b)) is adelicCost K, as K has [K : ℚ] ring maps into ℂ and into each ℂ_p (Mathlib `NumberField.Embeddings.card`). Statement 1 of the class of place data (LocalDifferentsThroughEmbeddings §3.8(b)), whose instance LocalDifferentsThroughEmbeddings §3.8(g) proves, gives z ∈ K with |z − z′(v)|_v ≤ exp(Δ(v)) at every place v; LocalDifferentsThroughEmbeddings §3.8(f) gives such a z directly, as adelicCost K ≥ log[K : ℚ] + R_K + log 2. At a representative pad e over p ∈ S this reads |e(z − z_e)| ≤ p^(−n_p), and the ultrametric inequality gives the first bound; the other two are the values of Δ at the other places.

*Needs:* Mathlib `NumberField.Embeddings.card`; and the sections of LocalDifferentsThroughEmbeddings that the Dependencies of this layer list for this section.

Locators: OAI26lib SF/Adelic/CRT.lean (padV, IsRep, exists_rep, IsRep.unique, adelic_target); SF/Adelic/Modulus.lean (modulus, modulus_deg, modulus_arch, modulus_fin); SF/Pad/Iso.lean (PadIso, PadIso.inv, PadIso.padMap, PadIso.map_padQ, Fixes.map_eq, PadIso.map_local, toRep). The correspondence of (a) with the primes of O_K is argued here.

*Status:* (a), (b) T1. (c) T1; the collection's proof takes statement 1 of the class of place data, whose instance LocalDifferentsThroughEmbeddings §3.8(g) proves. All three are proved in the collection's Lean development, apart from the correspondence of (a).

**Checks.**

- *One pad for each absolute value.* K = ℚ(i) has two representative pads at 5, which splits, and one at 3, which is inert, although it has two ring maps into ℂ_3. With one pad for each ring map, (c) would fail at 3: two pads e, e″ inducing the two ring maps induce one absolute value on ℚ(i), and the targets i at e and −i at e″ with n_3 = 1 would ask |e(z − i)| ≤ 1/3 and |e(z + i)| = |e″(z + i)| ≤ 1/3, hence |e(2i)| ≤ 1/3, while |2i| = 1 at a pad over 3.

### 0.24 Equivariant functions and the approximation of sections

Let 𝒳 be a set and act : AutC → (𝒳 → 𝒳) any map, written g ↦ act_g. A function f : 𝒳 → ℂ is *equivariant over* K ∈ Amb (for act) if f(act_g x) = g(f(x)) for every g ∈ AutC fixing K and every x ∈ 𝒳. The sections of the later layers are functions on 𝒳 = T², equivariant for act_g Q = g·Q or, twist-equivariant, for the twisted action act_g Q = g∗Q.

(a) For g ∈ AutC, the conjugate of f is conj_g f(x) = g(f(act_(g⁻¹) x)). Then f is equivariant over K if and only if conj_g f = f for every g fixing K. If f and f′ are equivariant over K, so are f + f′, f − f′, f·f′, f^n (n ∈ ℕ) and ζ·f for ζ ∈ K, and f is equivariant over every K′ ∈ Amb containing K. If act_(gh) = act_g∘act_h for all g, h ∈ AutC, then conj_(gh) f = conj_g(conj_h f), and conj_g f is equivariant over g(K) whenever f is equivariant over K.

(b) *Coordinates.* Let D be a finite-dimensional ℂ-vector space of functions 𝒳 → ℂ with a basis ψ_1, …, ψ_r of functions equivariant over K. Then Σ_i ζ_i·ψ_i (ζ_i ∈ ℂ) is equivariant over K if and only if every ζ_i lies in K.

(c) *Approximation of sections.* Let K be a number field, D a finite-dimensional ℂ-vector space of functions 𝒳 → ℂ spanned by a set Ψ of functions equivariant over K, S a finite set of primes with n_p ∈ ℕ for p ∈ S, and, for each p ∈ S and each representative pad e over K at p (0.23(a)), a target ϑ(p, e) ∈ D equivariant over K ⊔ padQ e. Then some f ∈ D, equivariant over K, satisfies the following for every x ∈ 𝒳 and all real ξ ≥ 0 and ε ≥ 0:
- if e is a representative pad over K at some p ∈ S and |e(ψ(x))|·ξ ≤ ε for every ψ ∈ Ψ, then |e(f(x) − ϑ(p, e)(x))|·ξ ≤ p^(−n_p)·ε;
- if e is a pad at a prime q ∉ S and |e(ψ(x))|·ξ ≤ ε for every ψ ∈ Ψ, then |e(f(x))|·ξ ≤ ε;
- if g ∈ AutC and |g(ψ(x))|·ξ ≤ ε for every ψ ∈ Ψ, then |g(f(x))|·ξ ≤ exp(log dim D + adelicCost K + Σ_(p∈S) n_p·log p)·ε.

These statements belong with the equivariant functions and the approximation of sections of LocalDifferentsThroughEmbeddingsPartIII.

Route (T1). (a) If f is equivariant over K and g fixes K, then g⁻¹ fixes K, and conj_g f(x) = g(f(act_(g⁻¹) x)) = g(g⁻¹(f(x))) = f(x); conversely, conj_(g⁻¹) f = f reads g⁻¹(f(act_g x)) = f(x). Each g ∈ AutC is a ring automorphism of ℂ, g fixes ζ ∈ K when it fixes K, and an automorphism fixing K′ ⊇ K fixes K; this gives the closure laws. If act is multiplicative, conj_(gh) f(x) = g(h(f(act_(h⁻¹)(act_(g⁻¹) x)))) = conj_g(conj_h f)(x); and for h fixing g(K), g⁻¹hg fixes K, so conj_h(conj_g f) = conj_(hg) f = conj_g(conj_(g⁻¹hg) f) = conj_g f. (b) If every ζ_i ∈ K, use (a). Conversely, for g fixing K and every x, g(Σ_i ζ_i·ψ_i(x)) = Σ_i ζ_i·ψ_i(act_g x) = Σ_i ζ_i·g(ψ_i(x)), so Σ_i ζ_i·ψ_i = Σ_i g⁻¹(ζ_i)·ψ_i, and g⁻¹(ζ_i) = ζ_i by uniqueness of coordinates; as g⁻¹ runs over the automorphisms fixing K, every ζ_i lies in K (LocalDifferentsThroughEmbeddings §1.1(d)). (c) A spanning set contains a basis (Mathlib `exists_linearIndependent`): ψ_1, …, ψ_r ∈ Ψ with r = dim D. Each ψ_i is equivariant over K ⊔ padQ e by (a), so (b) over K ⊔ padQ e writes ϑ(p, e) = Σ_i ϑ_i(p, e)·ψ_i with ϑ_i(p, e) ∈ K ⊔ padQ e. For each i, 0.23(c) with the targets ϑ_i(p, e) gives ζ_i ∈ K with |e(ζ_i − ϑ_i(p, e))| ≤ p^(−n_p) at the representative pads over S, |v(ζ_i)| ≤ 1 for every ring map v : K → ℂ_q with q ∉ S, and |σ(ζ_i)| ≤ exp(adelicCost K + Σ_(p∈S) n_p·log p) for every ring map σ : K → ℂ. Put f = Σ_i ζ_i·ψ_i, equivariant over K by (b).
- At a representative pad e over p ∈ S, f(x) − ϑ(p, e)(x) = Σ_i (ζ_i − ϑ_i(p, e))·ψ_i(x), and the ultrametric inequality bounds |e(f(x) − ϑ(p, e)(x))|·ξ by p^(−n_p)·ε.
- At a pad e over q ∉ S, |e(ζ_i)| = |(e|_K)(ζ_i)| ≤ 1, and the ultrametric inequality bounds |e(f(x))|·ξ by ε.
- At g ∈ AutC, |g(ζ_i)| = |(g|_K)(ζ_i)|, and the triangle inequality bounds |g(f(x))|·ξ by r·exp(adelicCost K + Σ_(p∈S) n_p·log p)·ε, at most the stated bound as r ≤ exp(log r) for every r ∈ ℕ (log 0 = 0).

*Needs:* §0.23; Mathlib `exists_linearIndependent`; and the sections of LocalDifferentsThroughEmbeddings that the Dependencies of this layer list for this section.

Locators: OAI26lib SF/Adelic/Sections.lean (subspace_basis_subset, Covariant, basis_eval, covariant_iff, basis_bound_fin, basis_bound_arch, section_target); SF/Adelic/Conjugate.lean (conjFn, conjFn_mul, conjFn_smul, conjFn_sum, covariant_iff_conj, Covariant.conj); SF/Adelic/Covariant.lean (Covariant.mono, Covariant.mul, Covariant.add, Covariant.sub, Covariant.pow, Covariant.smul, Covariant.conj_map). The collection calls equivariant functions covariant.

*Status:* T1; proved in the collection's Lean development. The route of (c) passes through 0.23(c).

**Checks.**

- *(b) needs an equivariant basis.* Let 𝒳 be a point and D the constant functions. Over K = ℚ the constant 1 is equivariant, and the equivariant elements of D are the constants in ℚ. The constant √2 is also a basis of D, but it is not equivariant over ℚ, as some g ∈ AutC has g(√2) = −√2 (LocalDifferentsThroughEmbeddings §1.1(a)); and 1 = (1/√2)·√2 is equivariant with the coordinate 1/√2 ∉ ℚ in that basis.
- *D = 0.* Then f = 0 and every bound holds; the archimedean factor is exp(adelicCost K + Σ_(p∈S) n_p·log p), with log 0 = 0.

### 0.25 Siegel's lemma with congruences

Let K ∈ Amb be a number field and p a prime.

(a) *Small integers span.* The algebraic integers z ∈ K with |σ(z)| ≤ exp(adelicCost K + 1) for every ring map σ : K → ℂ span K over ℚ.

(b) *Integral approximation at the representative pads.* For each representative pad e over K at p let ϑ(e) ∈ K ⊔ padQ e with |e(ϑ(e))| ≤ 1, and let ε > 0. Then some algebraic integer z ∈ K has |e(z − ϑ(e))| < ε at every representative pad e over K at p.

(c) *Collision.* Let k ∈ ℕ, ι and Ξ finite sets, and ϑ(ξ, i, e) ∈ K ⊔ padQ e with |e(ϑ(ξ, i, e))| ≤ 1 for ξ ∈ Ξ, i ∈ ι and each representative pad e over K at p. If p^(k·[K : ℚ]·#ι) < #Ξ, there are ξ ≠ ξ′ in Ξ with |e(ϑ(ξ, i, e) − ϑ(ξ′, i, e))| ≤ p^(−k) for every i ∈ ι and every representative pad e over K at p.

(d) *Siegel's lemma with congruences.* Let k, μ ∈ ℕ and ι, Λ finite sets, and for z ∈ K^Λ, i ∈ ι and each representative pad e over K at p let F(z, i, e) ∈ ℂ, such that F(z − z′, i, e) = F(z, i, e) − F(z′, i, e) for all z, z′ ∈ K^Λ, F(z, i, e) ∈ K ⊔ padQ e, and |e(F(z, i, e))| ≤ 1 whenever |e(z_j)| ≤ 1 for every j ∈ Λ. If k·#ι < μ·#Λ, there is z ∈ K^Λ, z ≠ 0, such that every z_j is an algebraic integer with |σ(z_j)| ≤ exp(μ·log p + adelicCost K + 1 + log[K : ℚ] + log 2) for every ring map σ : K → ℂ, and |e(F(z, i, e))| ≤ p^(−k) for every i ∈ ι and every representative pad e over K at p.

These statements belong with the rounding and Siegel's lemma of LocalDifferentsThroughEmbeddingsPartIII.

Route (T1). (a) *Rounding.* For y ∈ K, statement 1 of the class of place data (LocalDifferentsThroughEmbeddings §3.8(b)), whose instance LocalDifferentsThroughEmbeddings §3.8(g) proves, applied to the divisor arch(adelicCost K) and to the function equal to y at the archimedean places and to 0 at the finite ones (LocalDifferentsThroughEmbeddings §3.7(b)), gives y° ∈ K with |σ(y° − y)| ≤ exp(adelicCost K) for every σ and |v(y°)| ≤ 1 at every finite place, so that y° is an algebraic integer (LocalDifferentsThroughEmbeddings §3.5(d)); LocalDifferentsThroughEmbeddings §3.8(f) gives y° as well. Put B₀ = exp(adelicCost K) and let V be the ℚ-span of the integers of (a). By induction on N ∈ ℕ, every algebraic integer y with |σ(y)| ≤ B₀·(5 + N)/2 for every σ lies in V. For N = 0, B₀·5/2 ≤ B₀·e = exp(adelicCost K + 1), so y is one of the integers of (a). From N to N + 1: (y/2)° and y − (y/2)° are algebraic integers within B₀ of y/2 at every σ, so their absolute values there are at most B₀ + B₀·(6 + N)/4 = B₀·(10 + N)/4 ≤ B₀·(5 + N)/2; both lie in V, and so does y. Every algebraic integer satisfies the bound for some N, and every element of K has a nonzero integer multiple that is an algebraic integer (LocalDifferentsThroughEmbeddings §3.5(d)); so V = K.

(b) For each representative pad e, density (LocalDifferentsThroughEmbeddings §2.3(f)) gives z_e ∈ K with |e(z_e − ϑ(e))| < min(ε, 1), so |e(z_e)| ≤ 1. The integral form of weak approximation (PressureLawsAndTaggedPacketsPartIII §3.6(c)), for e|_K, z_e and the radius ε at every ring map K → ℂ_p, gives an algebraic integer z′_e with |w(z′_e − z_e)| < ε at the ring maps w : K → ℂ_p inducing the absolute value of e|_K, and |w(z′_e)| < ε at the others. Put z = Σ_e z′_e, a finite sum by 0.23(a). Distinct representative pads induce distinct absolute values on K, so at a representative pad e every term of z − ϑ(e) = (z′_e − z_e) + (z_e − ϑ(e)) + Σ_(e″≠e) z′_(e″) has absolute value less than ε, and the ultrametric inequality concludes.

(c) (b) with ε = p^(−k) gives algebraic integers z(ξ, i) with |e(z(ξ, i) − ϑ(ξ, i, e))| < p^(−k) at every representative pad e. The ring of integers O_K has a ℤ-basis of [K : ℚ] elements (Mathlib `NumberField.RingOfIntegers.basis`, `NumberField.RingOfIntegers.rank`), and the coordinates of the family (z(ξ, i))_(i∈ι) modulo p^k take at most p^(k·[K : ℚ]·#ι) values, so two elements ξ ≠ ξ′ of Ξ give the same ones (Mathlib `Fintype.exists_ne_map_eq_of_card_lt`). Then z(ξ, i) − z(ξ′, i) ∈ p^k·O_K has absolute value at most |p^k| = p^(−k) at e (LocalDifferentsThroughEmbeddings §3.5(d)), and the ultrametric inequality, applied to the three differences ϑ(ξ, i, e) − z(ξ, i), z(ξ, i) − z(ξ′, i) and z(ξ′, i) − ϑ(ξ′, i, e), concludes.

(d) By (a) and Mathlib `exists_linearIndependent`, K has a ℚ-basis ψ_1, …, ψ_N, N = [K : ℚ], of algebraic integers with |σ(ψ_l)| ≤ exp(adelicCost K + 1) for every σ. The box map, from {0, …, p^μ − 1}^N to K, sends c to Σ_l c_l·ψ_l; it is injective, and its values are algebraic integers with |σ(·)| ≤ N·(p^μ − 1)·exp(adelicCost K + 1) ≤ exp(μ·log p + adelicCost K + 1 + log N). Let Ξ be the set of families (c_j)_(j∈Λ) of points of the box, so that #Ξ = p^(μ·N·#Λ) > p^(k·N·#ι), as k·#ι < μ·#Λ and N ≥ 1. For ξ ∈ Ξ, let z(ξ) ∈ K^Λ be the family of the values of the box map at the c_j; it has |e(z(ξ)_j)| ≤ 1 at every pad, so the targets F(z(ξ), i, e) satisfy the hypotheses of (c), which gives ξ ≠ ξ′ with |e(F(z(ξ), i, e) − F(z(ξ′), i, e))| ≤ p^(−k). Put z = z(ξ) − z(ξ′). Then z ≠ 0, the box map being injective; F(z, i, e) = F(z(ξ), i, e) − F(z(ξ′), i, e); and each z_j is a difference of two values of the box map, an algebraic integer with |σ(z_j)| ≤ 2·exp(μ·log p + adelicCost K + 1 + log N).

*Needs:* §0.23; PressureLawsAndTaggedPacketsPartIII §3.6; Mathlib `NumberField.RingOfIntegers.basis`, `NumberField.RingOfIntegers.rank`, `Fintype.exists_ne_map_eq_of_card_lt`, `exists_linearIndependent`; and the sections of LocalDifferentsThroughEmbeddings that the Dependencies of this layer list for this section.

Locators: OAI26lib SF/Adelic/Small.lean (round_integer, small_span); SF/Adelic/Entropy.lean (approx_int, local_collision, coefficient_box, local_samples).

*Status:* T1; proved in the collection's Lean development. The collection's proof of (a), and with it of (d), takes statement 1 of the class of place data, whose instance LocalDifferentsThroughEmbeddings §3.8(g) proves.

**Checks.**

- *A computed instance of (d).* K = ℚ, p = 2, k = 3, μ = 4, ι and Λ one-element sets and F(z, i, e) = z_j for the element j of Λ, a rational number read in ℂ: k·#ι = 3 < 4 = μ·#Λ. With ψ_1 = 1 the box is {0, …, 15}; its 16 values fall into 2³ = 8 classes modulo 8, two of them are congruent, and their difference z = ±8 has |z|_2 = 2^(−3) and |z| = 8 ≤ exp(4·log 2 + 100 + 1 + 0 + log 2), as adelicCost ℚ = 100.
- *The count in (c) is strict.* K = ℚ, p = 2, k = 1, ι a one-element set, Ξ = {0, 1} and ϑ(ξ, i, e) = ξ: #Ξ = 2 = 2^(1·1·1), and |e(0 − 1)| = 1 > 1/2, so no two elements of Ξ collide.

### Examples

The representative pads of ℚ(i) at 3 and 5 (0.23); the constant functions with the bases 1 and √2 (0.24); the box {0, …, 15} over ℚ at 2 (0.25).

### Dependencies

0.23 uses LocalDifferentsThroughEmbeddings §§1.2, 2.3, 3.5, 3.7, 3.8 and 3.9 and Mathlib; 0.24 uses 0.23, LocalDifferentsThroughEmbeddings §1.1 and Mathlib; 0.25 uses 0.23, LocalDifferentsThroughEmbeddings §§2.3, 3.5, 3.7 and 3.8, PressureLawsAndTaggedPacketsPartIII §3.6 and Mathlib.


## Layer 1: local tools at a pad

At a pad over a prime p, the disc function gives an ultrametric distance on the points. This layer states that distance with the cluster radius 1/p and its samples. It then states marks and pins, sections that are cheap everywhere and tight near the marks, and nearness and forcing at a pad, with prescription at finitely many primes. Next come cluster sets and the landing of the zeros of a section near the marks, and an Eisenstein-type template at a second prime that forces the zeros into one large orbit. The layer ends with fractions of embeddings in the form the later layers apply.

### 1.1 Distance at a pad, the cluster radius, samples and sizes

Let p be a prime and e a pad at p.

(a) The *distance* at e is dist_e(Q, Q′) = ρ_e(Q − Q′), and the *cluster radius* is r_p = 1/p, so 0 < r_p < 1 and r_p² < r_p. The distance dist_e is symmetric, takes values in [0, 1] and vanishes on the diagonal. It is ultrametric: dist_e(Q, R) ≤ max(dist_e(Q, Y), dist_e(Y, R)) for all Q, Y, R, with equality dist_e(Q, R) = dist_e(Y, R) whenever dist_e(Q, Y) < dist_e(Y, R). If PadIso(e, e′, g), then dist_e′(g·Q, g·Q′) = dist_e(Q, Q′) for all Q, Q′.

(b) *Samples.* Let K ∈ Amb with padQ e ⊆ K, Q ∈ E(K) and k ∈ ℕ with k ≤ p. Then there are Y_0, …, Y_(k−1) ∈ E(K) with dist_e(Y_i, Q) ≤ r_p for every i and dist_e(Y_i, Y_j) = r_p for i ≠ j.

(c) *Sizes.* If p is good, then p ∤ D. For number fields K, K′ ∈ Amb and g ∈ AutC: 0 ≤ log[K : ℚ], log[g(K) : ℚ] = log[K : ℚ] and log[K ⊔ K′ : ℚ] ≤ log[K : ℚ] + log[K′ : ℚ].

Route (T1). (a) ρ_e is even, takes values in [0, 1], vanishes exactly at 0 and is ultrametric at a world over a prime (EllipticCurveEnvironmentsPartII §2.7(a)–(b)). For the equality, dist_e(Q, R) ≤ max(dist_e(Q, Y), dist_e(Y, R)) = dist_e(Y, R). Conversely dist_e(Y, R) ≤ max(dist_e(Y, Q), dist_e(Q, R)), where the first term is smaller than dist_e(Y, R), so dist_e(Y, R) ≤ dist_e(Q, R). Transport: g·Q − g·Q′ = g·(Q − Q′) and ρ_e′(g·V) = ρ_e(V) under PadIso(e, e′, g) (EllipticCurveTorsorPointsPartIII §3.11(e)). (b) EllipticCurveTorsorPoints §2.5(b) with n = 1 gives V ∈ E(padQ e) ⊆ E(K) with ρ_e(V) = r_p. Put Y_i = Q + iV ∈ E(K). Then dist_e(Y_i, Q) = ρ_e(iV) ≤ ρ_e(V) (EllipticCurveEnvironmentsPartII §2.7(b)). For i ≠ j, 0 < |i − j| < k ≤ p, so p ∤ (i − j), |i − j|_e = 1 (LocalDifferentsThroughEmbeddings §4.10(a)), and ρ_e((i − j)V) = ρ_e(V) as ρ_e(V) < 1 (EllipticCurveEnvironmentsPartIII §1.1(d), with ρ_e even). (c) D = 2^(100Bt), and a good prime is at least 5. Mathlib `IntermediateField.finrank_sup_le` gives [K ⊔ K′ : ℚ] ≤ [K : ℚ]·[K′ : ℚ]. Mathlib `IntermediateField.equivMap` makes g(K) isomorphic to K as a ℚ-algebra, the restriction of g being a map of ℚ-algebras, so the degrees agree. [K : ℚ] ≥ 1.

*Needs:* §0.23; Mathlib `IntermediateField.finrank_sup_le`, `IntermediateField.equivMap`; and the sections of EllipticCurveTorsorPoints, EllipticCurveTorsorPointsPartIII, LocalDifferentsThroughEmbeddings, EllipticCurveEnvironmentsPartII and EllipticCurveEnvironmentsPartIII that the Dependencies of this layer list for this section.

Locators: OAI26lib SF/Seed/Distance.lean (rad, rad_pos, rad_lt, rad_sq, dst, dst_symm, dst_self, dst_nonneg, dst_one, dst_triangle, dst_far, samples); SF/Seed/Marks.lean (dst_auto); SF/Seed/Sizes.lean (good_not_dvd_D, log_finrank_nonneg, log_finrank_map, log_finrank_sup).

*Status:* T1; proved in the collection's Lean development.

**Checks.**

- *One sample.* k = 1 gives the single sample Y_0 = Q, with no pair to separate.
- *The equality needs the strict inequality.* For Q = R and any Y with dist_e(Y, R) > 0, dist_e(Q, Y) = dist_e(Y, R) while dist_e(Q, R) = 0.
- *k ≤ p is needed.* With k = p + 1, Y_p − Y_0 = pV with ρ_e(V)⁴ = p^(−4) < 1/p = |p|_e, so ρ_e(pV) = |p|_e·ρ_e(V) = p^(−2) (EllipticCurveEnvironmentsPartIII §1.1(d)). Then dist_e(Y_0, Y_p) = r_p² ≠ r_p.
- *The unit law needs a small radius.* The route of (b) uses ρ_e((i − j)V) = ρ_e(V) only because ρ_e(V) = r_p < 1. On y² = x³ − x, for which 5 is good, the nonzero point P with x(P) = y(P) = 0 has order 2, and at a pad e over 5, ρ_e(P) = max(1, 0)^(−1/2) = 1 (as EllipticCurveEnvironmentsPartIII §1.1(e) gives for a nonzero point of E[2], |2|_e being 1), while ρ_e(2P) = ρ_e(0) = 0. So ρ_e(nP) = ρ_e(P) for |n|_e = 1 fails without ρ_e(P) < 1.

### 1.2 Marks and pins

Let K ∈ Amb, p a prime and ι a type.

(a) *Marks* over K at p are points A(e, i), for the pads e at p and i ∈ ι, with A(e, i) ∈ E(K ⊔ padQ e), dist_e(A(e, i), A(e, j)) = 1 for i ≠ j, and g·A(e, i) = A(e′, i) whenever g fixes K and PadIso(e, e′, g). Marks over K are marks over every K′ ∈ Amb containing K. For marks A over K, g fixing K and PadIso(e, e′, g): dist_e′(g·Q, A(e′, i)) = dist_e(Q, A(e, i)) for every point Q and every i.

(b) *Pins.* For a twist T, a point U, n ∈ ℕ and offsets ω : ι → T², pin(e, i) = n(ctr(e) − U) + ω_i. If g·ω_i = ω_i and PadIso(e, e′, g), then g·pin(e, i) = pin(e′, i) + n(U − g∗U).

(c) Let U ∈ T(K) and N ∈ ℕ with p ∤ N and E[N] ⊆ E(K), and let ω be injective with values in E[N]. Then the pins form marks over K at p.

Route (T1). (a) K ⊔ padQ e ⊆ K′ ⊔ padQ e. The transport is 1.1(a) with the law g·A(e, i) = A(e′, i). (b) Under PadIso(e, e′, g), g·ctr(e) + c(g) = ctr(e′) (EllipticCurveTorsorPoints §3.6(b)). So g·pin(e, i) = n(g·ctr(e) − g·U) + ω_i = n(ctr(e′) − c(g) − g·U) + ω_i = pin(e′, i) + n(U − g∗U). (c) ctr(e) ∈ T(padQ e) and U ∈ T(K), so ctr(e) − U ∈ E(K ⊔ padQ e) (EllipticCurveTorsorPoints §3.6(b)), while ω_i ∈ E(K); hence pin(e, i) ∈ E(K ⊔ padQ e). pin(e, i) − pin(e, j) = ω_i − ω_j is a nonzero point of E[N] with |N|_e = 1 (LocalDifferentsThroughEmbeddings §4.10(a)), so its ρ_e is 1 (EllipticCurveEnvironmentsPartIII §1.1(e)). For g fixing K, g∗U = U and g·ω_i = ω_i, and (b) gives the law of marks.

*Needs:* §§0.23, 1.1; and the sections of EllipticCurveTorsorPoints, LocalDifferentsThroughEmbeddings and EllipticCurveEnvironmentsPartIII that the Dependencies of this layer list for this section.

Locators: OAI26lib SF/Seed/Marks.lean (Marks, Marks.mono, Marks.dst_auto, pins, auto_pins, marks_pins).

*Status:* T1; proved in the collection's Lean development.

**Checks.**

- *n = 0.* pin(e, i) = ω_i at every pad, and the transport law of (b) reads g·ω_i = ω_i + 0: consistent.
- *The correction term.* For U ∈ T(K) and g fixing K the correction n(U − g∗U) vanishes. For g not fixing K it is the translate V = U − g∗U by which 3.12 moves sections (n = 1).

### 1.3 Cheap and tight sections

Let K ∈ Amb, d ∈ ℕ and H ∈ ℝ; canonical values are at level 1 and degree d.

(a) f is *cheap* over K (degree d, cost H) if f ∈ Sects(1, d), f is equivariant over K, fee_e f ≤ 1 at every pad e at every prime, and fee_w f ≤ e^H at every archimedean world w. Let A(e, i) be points indexed by the pads e at a prime p and i ∈ ι (marks over K, in the applications), and k ∈ ℕ. Then f is *tight* (for A, k; degree d; cost H) if f is cheap and moreover fee_e f(Q) ≤ r_p^k whenever e is a pad at p and dist_e(Q, A(e, i)) ≤ r_p for some i.

(b) Both notions pass to every K′ ⊇ K and every H′ ≥ H. If f is tight over K (degree d, cost H) and f′ is cheap over K (degree n, cost H′), then f·f′ is tight over K of degree d + n and cost H + H′. If f is equivariant over K, g fixes K and PadIso(e, e′, g), then fee_e′ f(g·Q) = fee_e f(Q) for every Q.

(c) E has *cheap spanning* with constant κ ≥ 0 if, for every K ∈ Amb and d ∈ ℕ, the cheap sections over K of degree d and cost κd span Sects(1, d) over ℂ. Every E has cheap spanning with some κ. With cheap spanning κ and d ≥ 2, every point Q has a cheap f over K of degree d and cost κd with f(Q) ≠ 0.

(d) TightSpan(K, A, k, d, H) means that the tight sections over K for A, k of degree d and cost H span Sects(1, d). It is monotone in H.

(e) If E has cheap spanning with κ, then TightSpan(K, A, k, d, k·log p + κd).

(f) *Pencil.* Let E have cheap spanning with κ, let every point Q have a tight f over K (A, k, degree d, cost H) with f(Q) ≠ 0, and let 0 < d < n. Then TightSpan(K, A, k, d + n, H + κn).

Route (T1). (b) The product law of canonical values and Sects(1, d)·Sects(1, n) ⊆ Sects(1, d + n) (EllipticCurveTorsorPointsPartIII §2.1(b)–(c)), and products of equivariant functions are equivariant (0.24(a)). On the discs fee_e(f·f′) ≤ r_p^k·1. Transport: fee_e′ f(g·Q) = |g(f(Q))|_e′·green_e′(g·Q)^d = |f(Q)|_e·green_e(Q)^d, by equivariance, PadIso and EllipticCurveTorsorPointsPartIII §3.11(e). (c) EllipticCurveTorsorPointsPartIII §2.5(f) gives κ ≥ 0 such that, for every d, the f ∈ Sects(1, d) equivariant over ℚ with fee ≤ 1 at finite worlds and fee ≤ e^(κd) at archimedean ones span Sects(1, d). Equivariance over ℚ passes to K, so these are cheap over K. A spanning set of Sects(1, d), d ≥ 2, has a member not vanishing at Q (EllipticCurveTorsorPointsPartIII §2.6(a)). (d) By (b). (e) Let f be cheap of cost κd. Then p^k·f is equivariant over K, and fee_e(p^k f) = |p^k|_e·fee_e f is at most 1 at every pad, and at most r_p^k at every pad at p. At archimedean worlds it is at most p^k·e^(κd) = e^(k·log p + κd). So p^k·f is tight, and f = p^(−k)·(p^k f) lies in the span of the tight sections; with (c) the span is Sects(1, d). (f) EllipticCurveTorsorPointsPartIII §2.6(c), with V the span of the tight sections of degree d and cost H, gives that the products of V with Sects(1, n) span Sects(1, d + n). Write each factor of Sects(1, n) as a combination of cheap sections of cost κn (c), and apply (b).

*Needs:* §§0.23–0.24, 1.1–1.2; Mathlib `Submodule.span`; and the sections of EllipticCurveTorsorPointsPartIII and LocalDifferentsThroughEmbeddings that the Dependencies of this layer list for this section.

Locators: OAI26lib SF/Seed/Cheap.lean (Cheap, Tight, Cheap.mono, Tight.mono, Tight.mul, fee_iso, CheapSpan, exists_cheapSpan, CheapSpan.free, TightSpan, TightSpan.mono, CheapSpan.trivial, CheapSpan.pencil).

*Status:* T1; proved in the collection's Lean development.

**Checks.**

- *k = 0.* r_p^0 = 1, so every cheap section is tight and (e) at k = 0 is cheap spanning itself, of cost κd.
- *Degree 0.* Sects(1, 0) is the constants. The constant 1 is cheap of cost 0, but for k ≥ 1 and ι nonempty it is not tight, since its canonical value is 1 > r_p^k at the marks. For ι empty tightness constrains no point, and every cheap section, the constant 1 included, is tight for every k. The constant p^k is tight of cost k·log p, which is the cost (e) gives at d = 0.
- *(c) needs d ≥ 2.* Sects(1, 1) = ℂ·σ_E, and σ_E vanishes at 0, so at d = 1 no section is nonzero at the origin.

### 1.4 Nearness, forcing and prescription at finitely many primes

Let K be a number field, J > 0, and Φ a set of sections of degree J (canonical values at level 1 and degree J).

(a) f is *near* f₀ at a pad e at p (relative to Φ) if, for every point Q and every ε ≥ 0 with fee_e φ(Q) ≤ ε for all φ ∈ Φ, fee_e(f − f₀)(Q) ≤ r_p³·ε. If Φ consists of cheap sections, nearness gives fee_e(f − f₀) ≤ r_p³ everywhere.

(b) A property G of sections *can be forced* at e (relative to Φ) if some f₀ ∈ Sects(1, J), equivariant over K ⊔ padQ e with fee_e f₀ ≤ 1, has the following property: every f ∈ Sects(1, J) that is equivariant over K and near f₀ at e satisfies G.

(c) *Prescription at two primes.* Let Φ consist of cheap sections over K of degree J and cost H that span Sects(1, J). Let p ≠ q be primes such that G_e can be forced at every pad e at p and G′_e′ at every pad e′ at q. Then some cheap f over K of degree J and cost log J + adelicCost K + 3·log p + 3·log q + H satisfies G_e at every representative pad e over K at p and G′_e′ at every representative pad e′ over K at q.

(d) *Prescription at finitely many primes* (the collection's general form). Let Φ be as in (c), and let S′ be a finite set of primes. For each p ∈ S′ and each pad e at p, let G_(p,e) be a property that can be forced at e. Then some cheap f over K of degree J and cost log J + adelicCost K + Σ_(p∈S′) 3·log p + H satisfies G_(p,e) at every representative pad e over K at every p ∈ S′. (c) is the case S′ = {p, q}, a set of two primes as p ≠ q.

Route (T1). (a) Cheap sections have fee_e φ ≤ 1; take ε = 1. (d) Apply the approximation of sections at finitely many places (0.24(c)) with the following data: the space Sects(1, J), of dimension J (EllipticCurveTorsorPointsPartIII §2.1(a)); the spanning family Φ, equivariant over K; the set S′ with exponent 3 at every p ∈ S′; and the targets f₀(p, e) of the forcing at the representative pads, equivariant over K ⊔ padQ e. Read with the weight green_w(Q)^J, its three conclusions are statements about canonical values. It gives f ∈ Sects(1, J), equivariant over K, with the following bounds.
- At a representative pad e over p ∈ S′: fee_e(f − f₀(p, e))(Q) ≤ p^(−3)·ε whenever fee_e φ(Q) ≤ ε for all φ ∈ Φ. So f is near f₀(p, e), and satisfies G_(p,e) there.
- At every pad over a prime outside S′: fee_e f ≤ 1.
- At archimedean worlds: fee_w f ≤ exp(log J + adelicCost K + Σ_(p∈S′) 3·log p)·e^H.

Every pad e at p ∈ S′ is PadIso to a representative pad e″ by some g fixing K (0.23(b)). At e″, fee f ≤ max(fee f₀, fee(f − f₀)) ≤ max(1, r_p³) = 1, by the ultrametric law of EllipticCurveTorsorPointsPartIII §2.1(c); 1.3(b) carries this to e. So f is cheap. (c) is (d) with S′ = {p, q}.

*Needs:* §§0.23–0.24, 1.3; and the sections of EllipticCurveTorsorPointsPartIII and LocalDifferentsThroughEmbeddings that the Dependencies of this layer list for this section.

Locators: OAI26lib SF/Seed/Prescribe.lean (Near, Near.uniform, CanForce, prescribe, prescribe_pair).

*Status:* (a), (b) definitions, with the consequence of (a) T1. (c) and (d): T1 given the instance of the class of place data, which LocalDifferentsThroughEmbeddings §3.8(g) proves; proved in the collection's Lean development (prescribe_pair and prescribe).

**Checks.**

- *S′ empty.* (d) gives a cheap section of cost log J + adelicCost K + H with no prescription, consistent with the spanning family Φ itself.
- *The exponent 3.* The landing of 1.6 compares fee(f − f₀) ≤ r_p³ with fee f₀ ≥ r_p² at a test point. With exponent 2 the comparison r_p² < r_p² would fail, and root location (EllipticCurveTorsorPointsPartIII §2.7(c), cited by this Check only) needs the strict inequality.

### 1.5 Clusters

Let p be a prime, e a pad at p, K ∈ Amb, A_i (i ∈ ι, ι finite) points and k ∈ ℕ.

(a) A finite set Z of points is a *cluster set* (for A, k at e over K) if:
- Z ⊆ E(K);
- distinct R, R′ ∈ Z have dist_e(R, R′) ≥ r_p;
- for each i, some k elements of Z lie within r_p of A_i;
- each R ∈ Z has a set Z_R ⊆ Z ∖ {R} of at most k neighbours, with dist_e(R, R′) = 1 for every R′ ∈ Z ∖ (Z_R ∪ {R}) and, if Z_R ≠ ∅, dist_e(R, A_i) ≤ r_p for some i.

(b) *Existence.* Assume the following: p is good; padQ e ⊆ K; every A_i ∈ E(K), with dist_e(A_i, A_j) = 1 for i ≠ j; k ≤ p; N ∈ ℕ with |N|_e = 1 and E[N] ⊆ E(K); and J ∈ ℕ with 2J < N² and #ι·k + 2 ≤ J. Then there is a cluster set Z with #Z = J and Σ_(R∈Z) R = 0.

(c) *Test point.* For R in a cluster set Z there is a point Y with dist_e(Y, R) = r_p² such that either r_p² ≤ Π_(R′∈Z) dist_e(Y, R′), or dist_e(R, A_i) ≤ r_p for some i and r_p^(2+k) ≤ Π_(R′∈Z) dist_e(Y, R′).

Route (T1). (b) Start with the samples of 1.1(b) about each A_i, k for each i (#ι·k points), each sample having the other samples of its own mark as neighbours. A sample Y about A_i has dist_e(Y, A_j) = 1 for j ≠ i, by the equality of 1.1(a) with dist_e(Y, A_i) ≤ r_p < 1 = dist_e(A_i, A_j). For the same reason two samples about distinct marks are at distance 1. Then add points one at a time up to J − 2 points. While fewer than N² points are given, some point of E[N] is at distance 1 from all of them (EllipticCurveTorsorPointsPartIII §3.11(d), at a good p with |N|_e = 1). It lies in E(K) and gets no neighbours.

The last two points: let b′ ∈ T² satisfy 2b′ = −Σ_(R∈Z) R, as T² is divisible. Pick Y ∈ E[N] at distance 1 from every R ∈ Z, from every −ΣZ − R (R ∈ Z) and from every b′ + τ (τ ∈ E[2]): these are 2(J − 2) + 4 = 2J < N² points. Put Y′ = −ΣZ − Y ∈ E(K). Then dist_e(Y′, R) = dist_e(Y, −ΣZ − R) = 1. Also dist_e(Y′, Y) = ρ_e(2(Y − b′)) = 1: otherwise EllipticCurveTorsorPointsPartIII §3.11(c) with n = 2 gives τ ∈ E[2] with ρ_e(Y − b′ − τ) < 1, against the choice of Y. Adding Y and Y′ gives J points of sum 0.

(c) Put Y = R + V with ρ_e(V) = r_p² (EllipticCurveTorsorPoints §2.5(b), n = 2). For R′ ∈ Z with R′ ≠ R, dist_e(R, R′) ≥ r_p > r_p² = dist_e(Y, R), so dist_e(Y, R′) = dist_e(R, R′) by 1.1(a). The product is r_p² times Π_(R′≠R) dist_e(R, R′). Its factors outside Z_R are 1, and its at most k factors in Z_R are at least r_p. If Z_R = ∅ the product is r_p²; otherwise it is at least r_p^(2+k) and R is within r_p of a mark.

*Needs:* §1.1; EllipticCurveEnvironments §1.1; and the sections of EllipticCurveTorsorPoints and EllipticCurveTorsorPointsPartIII that the Dependencies of this layer list for this section.

Locators: OAI26lib SF/Seed/Clusters.lean (Clusters, exists_clusters, Clusters.test).

*Status:* T1; proved in the collection's Lean development.

**Checks.**

- *No marks.* For ι empty and k = 0, Z consists of J − 2 isolated points of E[N] and the final pair; every R has Z_R = ∅, and the test point gives the product r_p².
- *The count 2J < N².* The final pair avoids 2(J − 2) + 4 = 2J points among the N² points of E[N]; with 2J = N² that choice can fail.

### 1.6 Landing near the marks

Let K be a number field, A marks over K at a good prime p (ι finite), k ≤ p, N ∈ ℕ with p ∤ N and E[N] ⊆ E(K), J ∈ ℕ with 2J < N² and #ι·k + 2 ≤ J, and H ∈ ℝ.

(a) f *lands* at a pad e at p (for A, k, J) if f ∈ Sects(1, J) is a split section, every zero of f lies in E(K ⊔ padQ e), and for each i there are k zeros of f within r_p of A(e, i). If f is equivariant over K and lands at e, then it lands at every pad e′ with PadIso(e, e′, g) for some g fixing K.

(b) Landing at e can be forced (1.4(b)) at every pad e at p, relative to the tight sections over K for A, k of degree J and cost H.

Route (T1). (a) g carries the zeros of f to zeros, by equivariance. Distances to the marks are carried by 1.2(a). g carries E(K ⊔ padQ e) onto E(K ⊔ padQ e′), as g(padQ e) = padQ e′ (0.23(b)), g fixes K, and g·Q ∈ E(g(K′)) exactly when Q ∈ E(K′) (EllipticCurveTorsorPoints §2.2(a)).

(b) *The template.* Take Z from 1.5(b) for K ⊔ padQ e and the A(e, ·), and Y₀ ∈ E[N] at distance 1 from every point of Z (EllipticCurveTorsorPointsPartIII §3.11(d)). Then green_e(Y₀) = 1: either Y₀ = 0, or Y₀ is a nonzero point of E[N] with |N|_e = 1, where δ_e(Y₀) = ρ_e(Y₀) = 1 (EllipticCurveEnvironmentsPartII §4.14(c), EllipticCurveEnvironmentsPartIII §1.1(e)). EllipticCurveTorsorPointsPartIII §2.2(c) gives the split section f₀ ∈ Sects(1, J) with zeros Z (of sum 0), normalised by f₀(Y₀) = 1. It is equivariant over K ⊔ padQ e. Indeed, its conjugate by any g fixing K ⊔ padQ e is again in Sects(1, J) (EllipticCurveTorsorPointsPartIII §2.5(e)). That conjugate has the same zeros and the same value at Y₀, since Z ⊆ E(K ⊔ padQ e) and Y₀ ∈ E(K). Such sections are equal (EllipticCurveTorsorPointsPartIII §2.2(b)), and 0.24(a) turns this into equivariance. At the good pad δ_e = ρ_e, so the factorisation (EllipticCurveTorsorPointsPartIII §2.2(b)) reads fee_e f₀(Q) = γ·Π_(R∈Z) dist_e(Q, R) with γ > 0. At Y₀ this gives γ = 1, hence fee_e f₀ ≤ 1.

*Landing.* Let f be equivariant over K and near f₀ at e, relative to the tight sections. For R ∈ Z take Y from 1.5(c).
- If Z_R = ∅: fee_e(f − f₀) ≤ r_p³ everywhere (1.4(a), tight sections being cheap), and r_p³ < r_p² ≤ fee_e f₀(Y).
- If dist_e(R, A(e, i)) ≤ r_p: every point Q within r_p of R, Y included, is within r_p of A(e, i), where every tight section has canonical value at most r_p^k. Nearness gives fee_e(f − f₀)(Q) ≤ r_p^(3+k) < r_p^(2+k) ≤ fee_e f₀(Y).

In both cases fee_e f₀(R) = 0 and the ultrametric law (EllipticCurveTorsorPointsPartIII §2.1(c)) give fee_e f(R) < fee_e f(Y); in particular f ≠ 0. The points of Z are pairwise at least r_p apart. So root location with radius r_p (EllipticCurveTorsorPointsPartIII §2.7(c)) makes f split with zeros S_R, R ∈ Z, where dist_e(S_R, R) < r_p and S_R is the only zero in that disc. The S_R are algebraic (EllipticCurveTorsorPointsPartIII §2.4), so S_R − R ∈ E(padAlg e).

Let g fix K ⊔ padQ e. Then g·S_R is a zero with dist_e(g·S_R, R) = ρ_e(g·(S_R − R)) = ρ_e(S_R − R), because g fixes R and preserves |e(·)| on padAlg e (LocalDifferentsThroughEmbeddings §2.3(e)). So g·S_R = S_R, and S_R ∈ E(K ⊔ padQ e) (LocalDifferentsThroughEmbeddings §1.1(d)). The k points of Z near A(e, i) give k zeros within r_p of it.

*Needs:* §§0.23–0.24, 1.1–1.5; and the sections of EllipticCurveTorsorPoints, EllipticCurveTorsorPointsPartIII, LocalDifferentsThroughEmbeddings, EllipticCurveEnvironmentsPartII and EllipticCurveEnvironmentsPartIII that the Dependencies of this layer list for this section.

Locators: OAI26lib SF/Seed/Landing.lean (AllRoots, Landed, Landed.transport, template (private), force_landing).

*Status:* T1; proved in the collection's Lean development.

**Checks.**

- *The normalising point matters.* Normalised instead at a point Y₁ at distance 1 from Z with green_e(Y₁) = r_p (a point within r_p of 0, when Z avoids that disc), the factor would be γ = r_p^J. The test points of 1.5(c) would then only give fee_e f₀(Y) ≥ r_p^(J+2+k), which for J ≥ 2 lies below the bound r_p^(3+k) that nearness gives, and the comparison of the landing argument fails.

### 1.7 A large orbit from a second prime

Let K be a number field and J ∈ ℕ.

(a) f has *bulk* J over K if every nonempty finite set Z of zeros of f with g·Z ⊆ Z for every g fixing K has #Z ≥ J.

(b) Let q be a good prime, J even and Φ a set of cheap sections over K of degree J. Then bulk J over K can be forced at every pad e at q, relative to Φ.

Route (T1). By law 1 (holding by LocalDifferentsThroughEmbeddingsPartII §1.3), some z ∈ K is a uniformiser at e: 0 < |e(z)| < 1, and |e(y)| ≤ |e(z)| for every y ∈ K with |e(y)| < 1. EllipticCurveTorsorPointsPartIII §2.3(c) gives x_E^(J/2) ∈ Sects(1, J), equivariant over K, with fee_e x_E^(J/2) ≤ 1 everywhere and = 1 where δ_e < 1. Put f₀ = σ_E^J − z·x_E^(J/2), equivariant over K and so over K ⊔ padQ e, with fee_e f₀ ≤ max(δ_e^J, |e(z)|) ≤ 1.

Let f be equivariant over K and near f₀ at e, and Q a zero of f. As q ∈ K and |e(q)| = r_q < 1, |e(z)| ≥ r_q. So fee_e(f − f₀)(Q) ≤ r_q³ < |e(z)|, and since fee_e f(Q) = 0, fee_e f₀(Q) < |e(z)|. Then δ_e(Q)^J ≤ max(fee_e(z·x_E^(J/2))(Q), fee_e f₀(Q)) ≤ |e(z)| < 1. So fee_e(z·x_E^(J/2))(Q) = |e(z)|, and the ultrametric law forces δ_e(Q)^J = |e(z)|, that is ρ_e(Q)^J = |e(z)| (δ_e = ρ_e at the good pad, EllipticCurveEnvironmentsPartII §4.14(c)). In particular Q ≠ 0.

Now let Z be as in (a), and y = Π_(Q∈Z) λ(Q). A g fixing K permutes Z, and λ(g·Q) = g(λ(Q)), so g(y) = y and y ∈ K (LocalDifferentsThroughEmbeddings §1.1(d)). As ρ_e(Q) < 1, |e(λ(Q))| = ρ_e(Q) (EllipticCurveEnvironmentsPartIII §1.1(a)), so |e(y)|^J = |e(z)|^(#Z) < 1. Then |e(y)| ≤ |e(z)|, hence |e(z)|^(#Z) ≤ |e(z)|^J, and #Z ≥ J.

*Remark (comparison).* Classically the step is the valuation form of Eisenstein's criterion over a discretely valued field (NewtonPolygons §6.1). The route above is the collection's direct argument, which needs only the uniformiser and the local parameter.

*Needs:* §§0.24, 1.3–1.4; and the sections of EllipticCurveTorsorPointsPartIII, LocalDifferentsThroughEmbeddings, LocalDifferentsThroughEmbeddingsPartII, EllipticCurveEnvironmentsPartII and EllipticCurveEnvironmentsPartIII that the Dependencies of this layer list for this section.

Locators: OAI26lib SF/Seed/Eisenstein.lean (Bulk, bulk_radius (private), force_bulk).

*Status:* T1; proved in the collection's Lean development, with the class of laws of local differents as instance argument.

**Checks.**

- *J = 2, Z = {Q, −Q}.* λ(−Q) = −λ(Q), so y = −λ(Q)² and |e(y)| = ρ_e(Q)² = |e(z)|. This is allowed, with #Z = 2 = J.
- *A non-uniformiser gives less.* With z² in place of z in the template (still |e(z²)| ≥ r_q² > r_q³), the same argument gives ρ_e(Q)^J = |e(z)|². Then |e(y)|^J = |e(z)|^(2#Z) and |e(y)| ≤ |e(z)|, so only 2·#Z ≥ J: bulk J/2.
- *J odd.* x_E^(J/2) is not a section, and EllipticCurveTorsorPointsPartIII §2.3(c) is stated for even degrees; the parity hypothesis is used.

### 1.8 Fractions of embeddings

For a number field K, a prime p, θ ∈ ℝ and a property φ of pads at p, Often_K(θ, φ) means that some finite set s of ring maps K → ℂ_p has θ·[K : ℚ] ≤ #s and φ(e) for every pad e at p with e|_K ∈ s (EllipticCurveTorsorPoints §3.13(c)). As K has [K : ℚ] ring maps into ℂ_p, each of them e|_K for some pad e (Mathlib `NumberField.Embeddings.card`, LocalDifferentsThroughEmbeddings §1.2(b)), Often_K(θ, φ) says that φ holds at every pad above at least a fraction θ of the embeddings of K into ℂ_p.

(a) *Monotonicity.* For number fields K ⊆ K′, θ′ ≤ θ and φ ⇒ φ′, Often_K(θ, φ) implies Often_K′(θ, φ) and Often_K(θ′, φ′). In the form used below: for J ≥ 2P^200, (J − 2)/J ≥ 1 − P^(−200), so Often_K((J − 2)/J, φ) gives Often_K(1 − P^(−200), φ).

(b) *Covering.* Suppose that φ(e) implies φ(e∘g) for every pad e at p and every g fixing K, that ι is finite and nonempty, that g_i ∈ AutC for i ∈ ι, and that for every pad e at p at least θ·#ι indices i satisfy φ(e∘g_i). Then Often_K(θ, φ). In the form 2.9 applies, over a number field K′: let Z be a finite set of J > 0 points, g_R carry a point Y to R for R ∈ Z, and φ be stable under precomposition by the automorphisms fixing K′. If at every pad e at least k of the e∘g_R satisfy φ, then Often_K′(k/J, φ).

These statements belong with the fractions of embeddings of LocalDifferentsThroughEmbeddingsPartIII.

Route (T1). (a) Weakening keeps the set s. For K ⊆ K′, let s′ be the set of ring maps K′ → ℂ_p whose restriction to K lies in s. Every ring map K → ℂ_p has exactly [K′ : K] extensions to K′ (LocalDifferentsThroughEmbeddings §4.11(c)), so #s′ = [K′ : K]·#s ≥ θ·[K′ : ℚ]; and a pad e with e|_K′ ∈ s′ has e|_K ∈ s, so φ(e). The inequality: (J − 2)/J = 1 − 2/J, and 2/J ≤ P^(−200) exactly when J ≥ 2P^200.

(b) Let F be the set of ring maps v : K → ℂ_p such that φ(e) holds for every pad e at p with e|_K = v. If φ(e), then e|_K ∈ F: a pad e′ with e′|_K = e|_K is e∘g with g = e⁻¹∘e′, which fixes K, so φ(e′). Let K₁ be the compositum of the fields g_i(K), a number field (LocalDifferentsThroughEmbeddings §1.2(a)), and j_i : K → K₁ the ring map z ↦ g_i(z). Every ring map w : K₁ → ℂ_p is e|_(K₁) for a pad e (LocalDifferentsThroughEmbeddings §1.2(b)), and then w∘j_i = (e∘g_i)|_K; so at least θ·#ι indices i have w∘j_i ∈ F, and the mean over i ∈ ι, a nonempty set, of the indicator of F at w∘j_i is at least θ. Average over w and exchange the two means. For each i, w ↦ w∘j_i takes every value v : K → ℂ_p equally often, [K₁ : g_i(K)] times (LocalDifferentsThroughEmbeddings §4.11(c) for g_i(K) ⊆ K₁, composed with the isomorphism K → g_i(K) given by g_i). So the mean of the indicator of F over the [K : ℚ] ring maps K → ℂ_p is at least θ, that is θ·[K : ℚ] ≤ #F, and s = F witnesses Often_K(θ, φ). The form 2.9 applies is the case ι = Z and θ = k/J, as θ·#Z = k.

*Needs:* Mathlib `NumberField.Embeddings.card`; and the sections of EllipticCurveTorsorPoints and LocalDifferentsThroughEmbeddings that the Dependencies of this layer list for this section.

Locators: OAI26lib SF/Twist/Approx.lean (Often); SF/Seed/Often.lean (Often.imp, Often.mono, often_cover).

*Status:* T1; proved in the collection's Lean development.

**Checks.**

- *The threshold is sharp.* At J = 2P^200, (J − 2)/J = 1 − P^(−200) exactly; at J = 2P^200 − 1 it is smaller.
- *Fraction 0.* Often_K(0, φ) holds for every φ, with s empty; so the covering criterion at k = 0 says nothing.
- *ι must be nonempty in (b).* For ι empty the hypothesis "at least θ·#ι = 0 indices" holds for every φ, φ false included, while Often_K(θ, false) fails for every θ > 0: s would have to avoid every restriction of a pad, so s = ∅ and θ·[K : ℚ] > 0 = #s.
- *Enlargement in (a).* For K = ℚ(i) at p = 5, s = {v}, v the ring map with |v(2 + i)| = 1/5, witnesses Often_K(1/2, φ) for every φ that holds at the pads above v. Over K′ = ℚ(i, √2), v has [K′ : K] = 2 extensions, so #s′ = 2 = (1/2)·[K′ : ℚ]: the fraction is the same, and would be halved if v had a single extension.

### Examples

The samples at k = 1 (1.1); a cluster set with no marks (1.5); the orbit {Q, −Q} at J = 2 (1.7); the threshold J = 2P^200 (1.8).

### Dependencies

1.1 uses 0.23, EllipticCurveTorsorPoints §§1.1 and 2.5, EllipticCurveTorsorPointsPartIII §3.11, LocalDifferentsThroughEmbeddings §4.10, EllipticCurveEnvironmentsPartII §2.7, EllipticCurveEnvironmentsPartIII §1.1 and Mathlib; 1.2 uses 0.23, 1.1, EllipticCurveTorsorPoints §§2.2 and 3.6, LocalDifferentsThroughEmbeddings §4.10 and EllipticCurveEnvironmentsPartIII §1.1; 1.3 uses 0.23, 0.24, 1.1–1.2, EllipticCurveTorsorPointsPartIII §§2.1, 2.5, 2.6 and 3.11, LocalDifferentsThroughEmbeddings §4.10 and Mathlib; 1.4 uses 0.23, 0.24, 1.3, EllipticCurveTorsorPointsPartIII §2.1 and LocalDifferentsThroughEmbeddings §3.8; 1.5 uses 1.1, EllipticCurveTorsorPoints §2.5, EllipticCurveTorsorPointsPartIII §3.11 and EllipticCurveEnvironments §1.1; 1.6 uses 0.23, 0.24, 1.1–1.5, EllipticCurveTorsorPoints §2.2, EllipticCurveTorsorPointsPartIII §§2.1, 2.2, 2.4, 2.5, 2.7 and 3.11, LocalDifferentsThroughEmbeddings §§1.1 and 2.3, EllipticCurveEnvironmentsPartII §§2.7 and 4.14 and EllipticCurveEnvironmentsPartIII §1.1; 1.7 uses 0.24, 1.3–1.4, EllipticCurveTorsorPointsPartIII §§2.1 and 2.3, LocalDifferentsThroughEmbeddings §1.1, LocalDifferentsThroughEmbeddingsPartII §§1.1 and 1.3, EllipticCurveEnvironmentsPartII §4.14 and EllipticCurveEnvironmentsPartIII §1.1; 1.8 uses EllipticCurveTorsorPoints §3.13, LocalDifferentsThroughEmbeddings §§1.2 and 4.11 and Mathlib.


## Layer 2: the engine

One section, cheap over K, is prescribed at once: tight sections near the marks force it to land at p (1.6), and the Eisenstein-type template forces its zeros into one orbit at a second prime q (1.7). The zeros of that section form one orbit of J points of total height at most its cost. One of them, the harvested point, is small and lands near every mark at a fraction k/J of the embeddings. Division by n then turns the harvested point into a point of the twist near the centres.

### 2.9 Harvest

Let K be a number field, A marks over K at a prime p (ι finite), k, J ∈ ℕ and H ∈ ℝ.

(a) A *harvested point* for (K, A, k, J, H) is an algebraic point Y with the following properties:
- height(Y) ≤ H;
- some set of J points contains g·Y for every g fixing K;
- Y ∈ E(K ⊔ padQ e) for every pad e at p;
- for every number field K′ ⊇ K with Y ∈ E(K′) and every i ∈ ι, Often_K′(k/J, e ↦ dist_e(Y, A(e, i)) ≤ r_p).

(b) *Theorem (harvest).* Assume the following: p and q are good primes with p ≠ q; A are marks over K at p (ι finite) and k ≤ p; N ∈ ℕ has p ∤ N and E[N] ⊆ E(K); J is even with 2J < N² and #ι·k + 2 ≤ J; TightSpan(K, A, k, J, H) holds; and H′ ∈ ℝ has log J + adelicCost K + 3·log p + 3·log q + H ≤ J·H′. Then a harvested point for (K, A, k, J, H′) exists.

Route (T1). Apply 1.4(c) with Φ the tight sections of degree J and cost H (cheap, spanning by hypothesis), G = landing at the pads at p (1.6(b)) and G′ = bulk J at the pads at q (1.7(b)). It gives a cheap f over K of degree J and cost H″ = log J + adelicCost K + 3·log p + 3·log q + H ≤ J·H′. This f lands at the representative pads at p, hence at every pad at p (1.6(a), 0.23(b)), and has bulk J at a representative pad at q. Its zero set Z, with #Z = J > 0, is stable under every g fixing K by equivariance. The K-orbit of any zero is a nonempty stable set of zeros, so it has at least J elements, and it equals Z. The zeros of a split section equivariant over a number field are algebraic, and Σ_(R∈Z) height(R) ≤ H″, by EllipticCurveTorsorPointsPartIII §2.4(d) with canonical values at most 1 at finite worlds and at most e^(H″) at archimedean ones. So some Y ∈ Z has height(Y) ≤ H″/J ≤ H′. Landing gives Y ∈ E(K ⊔ padQ e).

*Often.* For R ∈ Z choose g_R fixing K with g_R·Y = R. Let K′ ⊇ K be a number field with Y ∈ E(K′), and i ∈ ι. The property e ↦ dist_e(Y, A(e, i)) ≤ r_p passes from e to e∘g for g fixing K′, by 1.2(a) with PadIso(e∘g, e, g) and g·Y = Y. At a pad e at p, the k zeros R within r_p of A(e, i) give dist_(e∘g_R)(Y, A(e∘g_R, i)) = dist_e(R, A(e, i)) ≤ r_p, again by 1.2(a) with PadIso(e∘g_R, e, g_R). These are k = (k/J)·#Z indices R. Apply 1.8(b) over K′ with ι = Z.

*Needs:* §§0.23, 1.2–1.8; and the sections of EllipticCurveTorsorPointsPartIII that the Dependencies of this layer list for this section.

Locators: OAI26lib SF/Seed/Harvest.lean (Harvest, harvest).

*Status:* (a) definition. (b) T1 given the instance of the class of place data, which LocalDifferentsThroughEmbeddings §3.8(g) proves; proved in the collection's Lean development, with the class of laws of local differents as instance argument.

**Checks.**

- *k = 0.* The condition on fractions holds with the empty set of embeddings, and the harvested point is a point of small height in an orbit of J points.
- *J = 2.* #ι·k + 2 ≤ 2 forces ι empty or k = 0; the orbit is a pair of points, for instance {Q, −Q} as in 1.7.

### 2.10 Release: the field of a harvested point, and division

(a) Let Y be harvested for (K, A, k, J, H), with Unram(K, p), E with cheap spanning κ (1.3(c)) and J ≥ 3. Then there is a number field K′ ⊇ K with Y ∈ E(K′), Unram(K′, p), [K′ : ℚ] ≤ J·[K : ℚ] and R_K′ ≤ 2(2(κJ + JH) + adelicCost K + 1 + log J + log[K : ℚ]).

(b) *Division.* Let K be a number field with Unram(K, p), and Y ∈ E(K). Let S be a finite set of primes with every prime outside S good and p ∉ S, and n ≥ 1 divisible by no prime outside S. Then there are a number field K′ ⊇ K and Q ∈ E(K′) with nQ = Y, Unram(K′, p), [K′ : ℚ] ≤ n²·[K : ℚ] and R_K′ ≤ R_K + Σ_(q∈S)(log q + 2·log n).

(c) *Theorem (release).* Let A be the pins of T, U, n, ω (1.2(b)) at p with n ≥ 1, and Y harvested for (K, A, k, J, H). Assume Unram(K, p), cheap spanning κ, J ≥ 3, U ∈ T(K), and S, p, n as in (b). Then there are a number field K′ ⊇ K and a point Q₁ ∈ T(K′) with:
- Unram(K′, p) and [K′ : ℚ] ≤ n²·J·[K : ℚ];
- R_K′ ≤ 2(2(κJ + JH) + adelicCost K + 1 + log J + log[K : ℚ]) + Σ_(q∈S)(log q + 2·log n);
- height(Q₁) ≤ 2(height(U) + H/n²);
- for each i, Often_K′(k/J, e ↦ ρ_e(n(Q₁ − ctr(e)) − ω_i) < 1).

Route (T1). (a) Let K′ be the field of definition of Y over K for the trivial twist (EllipticCurveTorsorPoints §3.7, with cocycle 0). It is a number field with [K′ : ℚ] = #O_K(Y)·[K : ℚ] ≤ J·[K : ℚ]. Let e be a pad at p and g ∈ inertia e fixing K. Then g fixes padQ e (LocalDifferentsThroughEmbeddings §2.4(b)), hence K ⊔ padQ e and Y, hence K′ (EllipticCurveTorsorPoints §3.7(b)). By law 4, localDiff(K′, e) ≤ localDiff(K, e), which is 0 by Unram(K, p) and law 10; laws 3 and 10 give Unram(K′, p). The root discriminant of the field of a point (EllipticCurveTorsorPointsPartIII §2.10(b)) applies with the trivial twist, the identity as φ, m = 1, d = J and the cheap sections over K of degree J and cost κJ. These span, satisfy f(g·Y) = g(f(Y)) for g fixing K, and have an orbit of at most J points, with 3 ≤ J. It gives R_K′ ≤ 2(2(κJ + J·height(Y)) + adelicCost K + 1 + log[K′ : ℚ]), with height(Y) ≤ H and log[K′ : ℚ] ≤ log J + log[K : ℚ].

(b) A point Q with nQ = Y exists, as T² is divisible, and is algebraic (EllipticCurveTorsorPoints §2.2(c)); let K′ be its field of definition over K. Each g fixing K moves Q by a point of E[n], so the orbit has at most n² points (EllipticCurveEnvironments §1.1(b)) and [K′ : ℚ] ≤ n²·[K : ℚ]. At a pad e over q ∉ S (good, q ∤ n), an inertia element fixing K moves Q by a point of E[n], hence fixes Q (EllipticCurveTorsorPoints §3.10(b)) and K′. So localDiff(K′, e) ≤ localDiff(K, e) by law 4, and in particular Unram(K′, p) as in (a). At q ∈ S, law 7 with d = n² gives localDiff(K′, e) ≤ localDiff(K, e) + log q + 2·log n. Law 12 gives the bound on R_K′.

(c) Apply (a) to get K₁, then (b) over K₁ to get K′ and Q. Put Q₁ = U + Q ∈ T(K′) (EllipticCurveTorsorPoints §3.6(b)). Height: height(U + Q) ≤ 2·height(U) + 2·height(Q) and height(Q) = height(Y)/n² (EllipticCurveTorsorPoints §2.4(b)). Fractions: the harvest over K′ gives Often_K′(k/J, e ↦ dist_e(Y, pin(e, i)) ≤ r_p), with r_p < 1 and Y − pin(e, i) = n(Q₁ − ctr(e)) − ω_i (Conventions). Weaken with 1.8(a).

*Needs:* §§1.1–1.3, 1.8, 2.9; EllipticCurveEnvironments §1.1; and the sections of EllipticCurveTorsorPoints, EllipticCurveTorsorPointsPartIII, LocalDifferentsThroughEmbeddings and LocalDifferentsThroughEmbeddingsPartII that the Dependencies of this layer list for this section.

Locators: OAI26lib SF/Seed/Release.lean (Harvest.field (private), division_extension, Harvest.release).

*Status:* T1 given the instance of the class of place data, which LocalDifferentsThroughEmbeddings §3.8(g) proves; proved in the collection's Lean development, with the class of laws of local differents as instance argument.

**Checks.**

- *n = 1 in (b).* Q = Y and K′ = K satisfy the conclusion: [K : ℚ] ≤ 1²·[K : ℚ], and R_K ≤ R_K + Σ_(q∈S) log q.
- *The degree bound is #E[n].* For n = 2 the four points Q + τ, τ ∈ E[2], are the possible conjugates of a half of Y, and n² = 4.

### Examples

A harvested point in an orbit {Q, −Q} (2.9, J = 2); division by 1 (2.10(b)).

### Dependencies

2.9 uses 0.23, 1.2–1.8 and EllipticCurveTorsorPointsPartIII §2.4; 2.10 uses 1.1–1.3, 1.8, 2.9, EllipticCurveTorsorPoints §§2.2, 2.4, 3.6, 3.7 and 3.10, EllipticCurveTorsorPointsPartIII §2.10, LocalDifferentsThroughEmbeddings §2.4, LocalDifferentsThroughEmbeddingsPartII §§1.1 and 1.3 and EllipticCurveEnvironments §1.1.


## Layer 3: sparse sections and one conjugation

The harvest needs many tight sections. A lattice argument gives one: a nonzero section small at k samples about each mark, hence tight. Multiplying by cheap sections does not give a spanning family, because one section has zeros. Hardness of the twist moves the zeros away by one conjugation, and the pencil then spans.

### 3.11 Sparse sections

(a) *Disc bound.* Let p be a good prime, e a pad at p, and f ∈ Sects(1, d) with fee_e f ≤ 1 everywhere. Let Q be a point and Y_1, …, Y_k points with dist_e(Q, Y_i) ≤ r_p, dist_e(Y_i, Y_j) = r_p for i ≠ j, and fee_e f(Y_i) ≤ r_p^k for every i. Then fee_e f(Q) ≤ r_p^k.

(b) *Theorem (sparse).* Let K be a number field, p a good prime, A marks over K at p (ι finite), k ≤ p, and E with cheap spanning κ. Let d > 0 and μ ∈ ℕ with k·(#ι·k) < μ·d, and H ∈ ℝ with log d + μ·log p + adelicCost K + 1 + log[K : ℚ] + log 2 + κd ≤ H. Then some nonzero f is tight over K (for A, k) of degree d and cost H.

Route (T1). (a) Suppose fee_e f(Q) > r_p^k. Then f ≠ 0, and fee_e f(·) = γ·Π_j dist_e(·, R_j) over its d zeros R_j (EllipticCurveTorsorPointsPartIII §2.2(a), with δ_e = ρ_e at the good pad). Here γ ≤ 1: at a point at distance 1 from every R_j (EllipticCurveEnvironmentsPartIII §1.2(d), with s_e = 1 and loss 1), fee_e f = γ ≤ 1. For each i, root location (EllipticCurveTorsorPointsPartIII §2.7(b), applied to Y_i and Q) gives a zero R_(j(i)) with dist_e(R_(j(i)), Y_i) < dist_e(Q, Y_i) ≤ r_p. The map j is injective, as the Y_i are r_p apart and the law is ultrametric. Then fee_e f(Q) ≤ Π_i dist_e(Q, R_(j(i))) ≤ r_p^k, a contradiction.

(b) Take samples Y(i, j, e), j < k, about each mark A(e, i) (1.1(b)), and a basis f_1, …, f_d of Sects(1, d) of cheap sections of cost κd (1.3(c); EllipticCurveTorsorPointsPartIII §2.1(a)). F(a) = Σ_l a_l·f_l for a ∈ K^d is equivariant over K (0.24(b)). At the good pad e, green_e at a point of E(K ⊔ padQ e) is |e(ζ)| for some ζ ∈ K ⊔ padQ e (EllipticCurveTorsorPointsPartIII §3.11(a)); fix such a ζ for each sample and pad. The map a ↦ F(a)(Y)·ζ^d is additive. It takes values in K ⊔ padQ e, by equivariance and Y ∈ E(K ⊔ padQ e) (EllipticCurveTorsorPoints §2.2, LocalDifferentsThroughEmbeddings §1.1(d)). Its absolute value at e is fee_e F(a)(Y), at most 1 when every |e(a_l)| ≤ 1, by cheapness and the ultrametric law (EllipticCurveTorsorPointsPartIII §2.1(c)).

Siegel's lemma with congruences (0.25(d)) applies with the #ι·k samples, exponent k and μ, as k·(#ι·k) < μ·d. It gives a nonzero a ∈ K^d with every a_l integral at every finite place, with log house at most μ·log p + adelicCost K + 1 + log[K : ℚ] + log 2 (house: Mathlib `NumberField.house`), and with fee_e F(a)(Y) ≤ r_p^k at the samples at representative pads. Then F(a) ≠ 0. Its canonical value is at most 1 at finite worlds, and at most d·exp(log house)·e^(κd) ≤ e^H at archimedean ones. Tightness holds at a representative pad by (a), and at every pad at p by transport to a representative (1.2(a), 1.3(b), 0.23(b)).

*Needs:* §§0.23–0.25, 1.1–1.3; Mathlib `NumberField.house`; and the sections of EllipticCurveTorsorPoints, EllipticCurveTorsorPointsPartIII, LocalDifferentsThroughEmbeddings, EllipticCurveEnvironmentsPartII and EllipticCurveEnvironmentsPartIII that the Dependencies of this layer list for this section.

Locators: OAI26lib SF/Seed/Sparse.lean (disk_bound, sparse).

*Status:* (a) T1; proved in the collection's Lean development. (b) T1, through Siegel's lemma with congruences (0.25(d)); proved in the collection's Lean development. Only the collection's route to that lemma uses the instance of the class of place data, which LocalDifferentsThroughEmbeddings §3.8(g) proves.

**Checks.**

- *k = 0 in (a).* r_p^0 = 1, and the conclusion is the hypothesis fee_e f ≤ 1.
- *μ ≥ 1 is needed even without marks.* For ι empty the count reads 0 < μ·d, false at μ = 0: Siegel's lemma needs more unknowns than conditions, and the sparse section then has cost log d + μ·log p + … with μ ≥ 1.

### 3.12 Moving by one conjugation; the use of hardness

(a) Let K be a number field, f tight over K (for A, k; degree d; cost H), and g ∈ AutC. Let V ∈ E(K^g) with g·A(e∘g, i) = A(e, i) + V for every pad e at p and every i. Let S be a finite set of primes with every prime outside S good, and Ω ≥ adelicCost(K^g) + 2d·height(V) + Σ_(q∈S) log q. Let f′ be cheap over K^g (degree d, cost H′), and Q a point with f(g⁻¹·(Q + V)) ≠ 0 and f′(Q − V) ≠ 0. Then some f₁, tight over K^g for (A, k), of degree 2d and cost Ω + H + H′, has f₁(Q) ≠ 0.

(b) *Theorem (one conjugation).* Assume the following:
- K is a number field, E has cheap spanning κ, and U ∈ T(K);
- f ≠ 0 is tight over K for the pins of T, U, 1, ω (degree d, cost H);
- T is η-hard, and F is a number field with every ω_i ∈ E(F) and d²·[F : ℚ] < η;
- S is as in (a), and Ω ≥ 0 has Ω ≥ adelicCost(K^g) + 2d·height(U − g∗U) + Σ_(q∈S) log q for every g ∈ AutC;
- d ≥ 2 and n > 2d.

Then TightSpan(K^g, pins of T, U, 1, ω, k, 2d + n, Ω + H + κd + κn) holds for some g ∈ AutC.

Route (T1). (a) Let f^g(Q) = g(f(g⁻¹·Q)). This is a section of Sects(1, d) (EllipticCurveTorsorPointsPartIII §2.5(e)), equivariant over g(K) (0.24(a)), with fee_w f^g(Q) = fee_(w·g) f(g⁻¹·Q), by the transport of green (EllipticCurveTorsorPoints §2.3(e)). The paired section s₀(Q) = f^g(Q + V)·f′(Q − V)·chord(Q, V)^d lies in Sects(1, 2d). It is equivariant over K^g, and fee_w s₀(Q)·green_w(V)^(2d) = fee_w f^g(Q + V)·fee_w f′(Q − V) (EllipticCurveTorsorPointsPartIII §2.3(d)). Green scaling (EllipticCurveTorsorPointsPartIII §3.11(b)) gives z ∈ K^g, z ≠ 0, with |z|_w ≤ green_w(V)^(2d) at finite worlds and |z|_w ≤ e^Ω·green_w(V)^(2d) at archimedean ones. Put f₁ = z·s₀.
- At finite worlds fee f₁ ≤ fee f^g·fee f′ ≤ 1; at archimedean ones fee f₁ ≤ e^Ω·e^H·e^(H′).
- If dist_e(Q, A(e, i)) ≤ r_p, then dist_(e∘g)(g⁻¹·(Q + V), A(e∘g, i)) = dist_e(Q + V, A(e, i) + V) ≤ r_p (1.1(a) with PadIso(e∘g, e, g)). So fee_e f₁(Q) ≤ r_p^k.
- f₁(Q) ≠ 0 by the hypotheses, as chord(Q, V) ≠ 0 (EllipticCurveTorsorPoints §2.3(b)).

(b) The factorisation at an archimedean world (EllipticCurveTorsorPointsPartIII §2.2(a)) gives at most d zeros of f. Put Z = U + (zeros of f), so #Z ≤ d. Since #Z·#Z·[F : ℚ] ≤ d²·[F : ℚ] < η, hardness gives g fixing F with g∗Y ∉ Z for every Y ∈ Z (EllipticCurveTorsorPoints §3.8(c)). Then V = U − g∗U ∈ E(K^g) (EllipticCurveTorsorPoints §3.6(b)), and g·pin(e∘g, i) = pin(e, i) + V by 1.2(b), g fixing every ω_i ∈ E(F). Now let Q be a point.
- If f(Q) = 0, then f(g⁻¹·(Q + V)) ≠ 0. Otherwise Y = U + g⁻¹·(Q + V) ∈ Z and g∗Y = g∗U + Q + V = U + Q ∈ Z. With f′ cheap over K^g of degree d and cost κd and f′(Q − V) ≠ 0 (1.3(c)), (a) gives a tight f₁ of degree 2d and cost Ω + H + κd with f₁(Q) ≠ 0.
- If f(Q) ≠ 0, then f·f′ with f′ cheap over K, f′(Q) ≠ 0, is tight of degree 2d and cost H + κd ≤ Ω + H + κd (1.3(b)–(c)).

The pencil 1.3(f) with 2d < n concludes. This is the only use of hardness on the route of 5.21.

*Needs:* §§0.23–0.24, 1.1–1.3; and the sections of EllipticCurveTorsorPoints, EllipticCurveTorsorPointsPartIII and LocalDifferentsThroughEmbeddings that the Dependencies of this layer list for this section.

Locators: OAI26lib SF/Seed/Move.lean (move (private), span_moved).

*Status:* T1; proved in the collection's Lean development.

**Checks.**

- *A conjugation fixing K.* For g fixing K and U ∈ T(K): K^g = K, V = 0, f^g = f and green_w(0) = 1. The paired section is f·f′ (the Check on paired translation by 0 of EllipticCurveTorsorPointsPartIII §2.3(d), cited by this Check only), and (a) reduces to the product case with a scalar z of absolute value at most 1 at finite worlds.

### Examples

The conjugation fixing K (3.12, Checks); the sparse count without marks (3.11, Checks).

### Dependencies

3.11 uses 0.23, 0.24, 0.25, 1.1–1.3, EllipticCurveTorsorPoints §2.2, EllipticCurveTorsorPointsPartIII §§2.1, 2.2, 2.7 and 3.11, LocalDifferentsThroughEmbeddings §1.1, EllipticCurveEnvironmentsPartII §4.14, EllipticCurveEnvironmentsPartIII §1.2 and Mathlib; 3.12 uses 0.23, 0.24, 1.1–1.3, EllipticCurveTorsorPoints §§2.3, 3.6 and 3.8, EllipticCurveTorsorPointsPartIII §§2.2, 2.3, 2.5 and 3.11 and LocalDifferentsThroughEmbeddings §4.11.


## Layer 4: the auxiliary origin

The release theorem measures heights from a point U of the twist. This layer finds one of height at most e^(−P) over a field of small adelic cost. At every pad over the primes that matter, a template of torsion blocks is a target of high precision: every global section close to it splits with zeros fixed by inertia-like automorphisms. Small spanning sections of the twisted action approximate these targets at once. The zero of least height of the approximation is the origin.

### 4.13 The auxiliary statement (definition)

For a prime q let ℓ(q) = 3 if q = 2 and ℓ(q) = 2 otherwise, so that q ∤ ℓ(q).

(a) The *auxiliary statement* says the following. Let E be a metrized theta model and S a finite set of primes with every prime outside S good. Then for all large u, for every prime p, M ∈ ℕ and twist T with Input(S, u, p, M, T) (EllipticCurveTorsorPoints §3.13(a)), the following holds. If some number field F₀ has 0 ∈ T(F₀), E[M] ⊆ E(F₀) and adelicCost F₀ ≤ P^210, then there are a number field K and an algebraic point U ∈ T(K) with:
- height(U) ≤ e^(−P), [K : ℚ] ≤ M² and adelicCost K ≤ P^220;
- for every q ∈ S ∪ {p} and every pad e at q, some j ∈ ℕ such that every g ∈ AutC fixing padQ e and fixing E[ℓ(q)^j] pointwise fixes K.

(b) *Input without hardness* (argued here). Input′(S, u, p, M, T) means: p ∉ S, P ≤ log p ≤ 2P, p ≤ M, log M ≤ P^103 and T is killed by M; these are the clauses of Input other than hardness. The *weak auxiliary statement* is (a) with Input′ in place of Input. Input implies Input′, so the weak auxiliary statement implies the auxiliary statement.

*Needs:* the sections of EllipticCurveTorsorPoints and LocalDifferentsThroughEmbeddings that the Dependencies of this layer list for this section.

Locators: OAI26lib SF/Seed/Auxiliary.lean (twoOrThree, Auxiliary). Clause (b) is written here.

*Status:* Definitions; proved in 4.17.

**Checks.**

- *The choice of ℓ.* ℓ(2) = 3, ℓ(3) = 2 and ℓ(5) = 2, prime to q in each case. A constant ℓ = 2 would divide q = 2, and ℓ = 3 would divide q = 3; then |ℓ^c|_e = 1 would fail at those pads, and 4.14 needs it.

### 4.14 Blocks

Let T be a twist, m ∈ ℕ, e a pad at a prime q, and ℓ = ℓ(q).

(a) *Digits.* Let ℓ ≥ 1, c ∈ ℕ and n < ℓ^(2c). Then there are at most ℓ²·c natural numbers k_i, each dividing ℓ^c, with Σ k_i² = n. For every u and every m ≥ 2 with log m ≤ P^103, there are c ∈ ℕ and such numbers k_i (i ∈ ι) with #ι + 2 ≤ P^104 and 2 + Σ k_i² = m².

(b) A *block datum* for (T, m, e) consists of the following: a finite index set I with an element i₀; c ∈ ℕ; numbers k_i dividing ℓ^c with Σ k_i² = m²; and centres C_i ∈ T(padQ e) with Σ k_i²·C_i = 0 and ρ_e(ℓ^c(C_i − C_j)) > r_q^(#I+4) for i ≠ j.

(c) If T is killed by m, m ≥ 2 and log m ≤ P^103, a block datum for (T, m, e) with #I ≤ P^104 exists, for every u.

Route (T1). (a) Induction on c. For c = 0, n = 0 and the family is empty. Otherwise write n = (n mod ℓ²)·1² + ℓ²·⌊n/ℓ²⌋ with ⌊n/ℓ²⌋ < ℓ^(2(c−1)), take n mod ℓ² ones, and multiply by ℓ the family given for ⌊n/ℓ²⌋. This gives at most (ℓ² − 1) + ℓ²(c − 1) ≤ ℓ²·c numbers, each dividing ℓ^c. For the second claim take c = ⌈100P^103⌉ and n = m² − 2. Then m² ≤ e^(2P^103) < 4^(100P^103) ≤ ℓ^(2c), and #ι + 2 ≤ 9(100P^103 + 1) + 2 ≤ P^104.

(c) Let s = ctr(e). Then −m²s ∈ E(padQ e): a g fixing padQ e has g·s = s − c(g) (EllipticCurveTorsorPoints §3.6(a)), and m²·c(g) = 0. Take (a) with ι, the k_i and c. As |ℓ^c|_e = 1, there are points A_i ∈ E(padQ e) with ρ_e(ℓ^c·A_i) = r_q^(i′+5) for distinct i′ < #ι (EllipticCurveTorsorPoints §2.5(b), EllipticCurveEnvironmentsPartIII §1.1(d)). There are two more points U′, V′ ∈ E(padQ e) with U′ + V′ = −m²s − Σ k_i²·A_i and ρ_e(ℓ^c U′), ρ_e(ℓ^c V′), ρ_e(ℓ^c(U′ − V′)) ≥ r_q³. Take U′ of depth 1 if ρ_e(ℓ^c(U′ + V′)) < r_q², and of depth 3 otherwise, and use the ultrametric law (EllipticCurveEnvironmentsPartII §2.7(b)). In the first case ℓ^c(U′ − V′) = 2ℓ^c U′ − ℓ^c(U′ + V′), with ρ_e(2ℓ^c U′) = |2|_e·r_q ≥ r_q² by EllipticCurveEnvironmentsPartIII §1.1(d), as r_q⁴ < |2|_e. The centres s + V′, s + U′ and s + A_i, with weights 1, 1 and k_i, lie in T(padQ e) (EllipticCurveTorsorPoints §3.6(b)) and have weighted sum m²s + (−m²s) = 0. After multiplication by ℓ^c they are separated by more than r_q^(#ι+6) = r_q^(#I+4): their depths differ, and the law is ultrametric.

*Needs:* §1.1; and the sections of EllipticCurveTorsorPoints, LocalDifferentsThroughEmbeddings, EllipticCurveEnvironmentsPartII and EllipticCurveEnvironmentsPartIII that the Dependencies of this layer list for this section.

Locators: OAI26lib SF/Seed/Auxiliary/Blocks.lean (squares (private), squares_param (private), Blocks, exists_blocks).

*Status:* T1; proved in the collection's Lean development.

**Checks.**

- *A digit expansion.* For ℓ = 2, c = 2 and n = 13 < 16: 13 = 1·1² + 4·3, and 3 = 3·1² + 4·0, so the family is 1, 2, 2, 2. Its squares sum to 1 + 4 + 4 + 4 = 13, it has 4 ≤ ℓ²·c = 8 members, and each member divides ℓ^c = 4.
- *m = 2.* 2 + Σ k_i² = 4 needs Σ k_i² = 2, two blocks with k = 1. With the weights 1 of U′ and V′ the block datum has four centres, and its weights satisfy 1 + 1 + 1 + 1 = 4 = m².

### 4.15 Roots of a block datum, and the template

Let β be a block datum for (T, m, e) (4.14(b)) with ν = #I blocks, and ϱ = r_q^(ν+4).

(a) The *roots* R(i, τ) = C_i + τ (i ∈ I, τ ∈ E[k_i]) are m² in number, injective in (i, τ) and of sum 0. They are pairwise at distance more than ϱ (ρ_e(R − R′) > ϱ) and lie in E(padAlg e). For g fixing padQ e, g∗ permutes the roots, and g∗ fixes each root if g moreover fixes E[ℓ^c] pointwise. *Probes:* if ρ_e(Y − R(i, τ)) = ϱ, then ρ_e(k_j(Y − C_j)) ≥ ϱ for every j.

(b) *Template.* Let T be killed by m ≥ 1, and b ∈ ℕ with r_q^b·s_e ≤ 1. Then some f ∈ Sects(m, 1) has the following properties:
- f is split with zeros the roots;
- f(g∗Q) = g(f(Q)) for every g fixing padQ e and every Q;
- fee_e f ≤ 1;
- for every root R, some Y with ρ_e(Y − R) = ϱ has fee_e f(Y) > r_q^(1+(ν+4+2b)ν).

Route (T1). (a) Σ_(i) #E[k_i] = Σ k_i² = m², and Σ_(τ∈E[k]) τ = 0, so the sum of the roots is Σ k_i²·C_i = 0. Within a block, R(i, τ) − R(i, τ′) is a nonzero point of E[k_i] with |k_i|_e = 1, of ρ_e equal to 1 (EllipticCurveEnvironmentsPartIII §1.1(e)). Across blocks, multiplication by ℓ^c kills τ and does not raise ρ_e (EllipticCurveEnvironmentsPartII §2.7(b)), and ρ_e(ℓ^c(C_i − C_j)) > ϱ. The roots lie in T(padAlg e) = E(padAlg e), as 0 is T-defined over alg ⊆ padAlg e (EllipticCurveTorsorPoints §3.6(b)). For g fixing padQ e, g∗(C_i + τ) = C_i + g·τ, and g·τ ∈ E[k_i] ⊆ E[ℓ^c]. Probes: in the same block k_i(Y − C_i) = k_i(Y − R(i, τ)), of ρ_e equal to ϱ (EllipticCurveEnvironmentsPartIII §1.1(d)). In another block, ℓ^c(Y − C_j) = ℓ^c(Y − R(i, τ)) + ℓ^c(C_i − C_j), whose ρ_e is ρ_e(ℓ^c(C_i − C_j)) > ϱ by the ultrametric law, and ρ_e(k_j(Y − C_j)) ≥ ρ_e(ℓ^c(Y − C_j)) as k_j divides ℓ^c.

(b) Take a section with these zeros, normalised at a point of T(padQ e) that is not a root (EllipticCurveTorsorPointsPartIII §2.2(c)). For g fixing padQ e, its twisted conjugate is again in Sects(m, 1) (EllipticCurveTorsorPointsPartIII §2.8(a), T killed by m), with the same zeros and the same value at that point; so it is the same section (EllipticCurveTorsorPointsPartIII §2.2(b)), and f(g∗Q) = g(f(Q)). With the distribution relation for each block (EllipticCurveTorsorPointsPartIII §2.4(b)) the factorisation becomes fee_e f(Q) = γ·Π_i r_q^b·δ_e(k_i(Q − C_i)). Multiply f by a power of q, an element of padQ e, so that r_q < γ ≤ 1. Each factor is at most r_q^b·s_e ≤ 1, since δ_e ≤ s_e (EllipticCurveEnvironmentsPartII §4.14(c)), so fee_e f ≤ 1. At Y = R + Y₀ with ρ_e(Y₀) = ϱ (EllipticCurveTorsorPoints §2.5(b)), each factor is at least r_q^b·ϱ/s_e ≥ r_q^(ν+4+2b), by the probes and ρ_e ≤ s_e·δ_e. With γ > r_q this gives the last claim.

*Needs:* §4.14; EllipticCurveEnvironments §1.1; and the sections of EllipticCurveTorsorPoints, EllipticCurveTorsorPointsPartIII, EllipticCurveEnvironmentsPartII and EllipticCurveEnvironmentsPartIII that the Dependencies of this layer list for this section.

Locators: OAI26lib SF/Seed/Auxiliary/Roots.lean (sum_grid, root, sum_root, sep_root, inj_root, root_padAlg, twist_root, fixed_root, probe); SF/Seed/Auxiliary/Template.lean (template).

*Status:* T1; proved in the collection's Lean development.

**Checks.**

- *The count of roots is the count of zeros.* The roots number Σ k_i² = m² = dim Sects(m, 1), the number of zeros of a split section of Sects(m, 1) (EllipticCurveTorsorPointsPartIII §2.2(a)).
- *The sum over a grid.* For k = 2, E[2] = {0, τ₁, τ₂, τ₁ + τ₂} has sum 2τ₁ + 2τ₂ = 0. For k = 1, E[1] = {0}.

### 4.16 Local targets

(a) f ∈ Sects(m, 1) is *locally split* at a pad e at q (for T) if fee_e f ≤ 1, f is split, and for some j ∈ ℕ every g fixing padQ e and fixing E[ℓ(q)^j] pointwise has g∗R = R for every zero R of f.

(b) f₀ is a *target of precision* n at e if f₀ ∈ Sects(m, 1), f₀(g∗Q) = g(f₀(Q)) for every g fixing padQ e, and every f ∈ Sects(m, 1) twist-equivariant over ℚ with fee_e(f − f₀) ≤ r_q^n is locally split at e.

(c) Let T be killed by m, and f twist-equivariant over ℚ. If f is locally split at e′ and PadIso(e, e′, g), then f is locally split at e.

(d) Let T be killed by m ≥ 1. A block datum for (T, m, e) with r_q^b·s_e ≤ 1 and 1 + (ν + 4 + 2b)ν ≤ n gives a target of precision n at e.

(e) For all large u the following holds. For every twist T and every m ≥ 2 with T killed by m and log m ≤ P^103, every prime q and every pad e at q have a target of precision ⌊P^210⌋.

Route (T1). (d) Let f₀ be the template of 4.15(b), and f twist-equivariant over ℚ with fee_e(f − f₀) ≤ r_q^n. Then fee_e f ≤ max(fee_e f₀, fee_e(f − f₀)) ≤ 1. At each root R: fee_e(f − f₀) ≤ r_q^n ≤ r_q^(1+(ν+4+2b)ν) < fee_e f₀(Y) at the probe Y, and fee_e f₀(R) = 0. With the ultrametric law this gives fee_e f(R) < fee_e f(Y). Root location (EllipticCurveTorsorPointsPartIII §2.7(c)) with radius ϱ then gives zeros S_R with ρ_e(S_R − R) < ϱ, unique in that disc. The S_R are algebraic (EllipticCurveTorsorPointsPartIII §2.8(b), 2.4). For g as in (a), with j = c, g∗R = R (4.15(a)), and g∗S_R is a zero. Its distance to R is ρ_e(g·(S_R − R)) = ρ_e(S_R − R), since g preserves |e(·)| on padAlg e (LocalDifferentsThroughEmbeddings §2.3(e)). So g∗S_R = S_R.

(c) By the transport of canonical values under the twisted action (EllipticCurveTorsorPointsPartIII §2.8(b)), fee_e f(Q) = fee_e′ f(g∗Q). Let h fix padQ e and E[ℓ^j] pointwise. Then ghg⁻¹ fixes padQ e′ (0.23(b)) and E[ℓ^j] pointwise. For a zero R, g∗R is a zero, and g∗(h∗R) = (ghg⁻¹)∗(g∗R) = g∗R, so h∗R = R.

(e) Fix b ∈ ℕ with max(2, C_geo) ≤ 2^b. Then s_e ≤ max(2, C_geo) ≤ q^b (EllipticCurveEnvironmentsPartII §4.14(b)), and b ≤ P for large u. 4.14(c) gives ν ≤ P^104, and 1 + (P^104 + 4 + 2P)·P^104 ≤ ⌊P^210⌋. Apply (d).

*Needs:* §§0.23, 4.14–4.15; EllipticCurveEnvironments §4.11; and the sections of EllipticCurveTorsorPoints, EllipticCurveTorsorPointsPartIII, LocalDifferentsThroughEmbeddings and EllipticCurveEnvironmentsPartII that the Dependencies of this layer list for this section.

Locators: OAI26lib SF/Seed/Auxiliary/Local.lean (LocalSplit, prec, Target, LocalSplit.transport, Blocks.target, targets).

*Status:* T1; proved in the collection's Lean development.

**Checks.**

- *A small instance of (d).* For m = 2 (ν = 4, 4.14 Checks) and b = 1 the precision 1 + (4 + 4 + 2)·4 = 41 suffices.

### 4.17 The auxiliary origin

(a) *Theorem.* The auxiliary statement (4.13(a)) holds.

(b) *Without hardness* (argued here). The weak auxiliary statement (4.13(b)) holds; (a) follows.

Route (T1). The route below proves (b); it uses Input′ only, so it proves (a) too. EllipticCurveTorsorPointsPartIII §2.9(c) gives a constant C₃ with the following property. Let T be killed by m, and F₀ a number field with 0 ∈ T(F₀) and E[m] ⊆ E(F₀). For H ≥ log[F₀ : ℚ] + adelicCost F₀ + C₃ + 2·log m, the small sections span Sects(m, 1). These are twist-equivariant over ℚ, with canonical value at most 1 at finite worlds and at most e^H at archimedean ones. Take u large: so that 4.16(e) applies, C₃ ≤ P, adelicCost ℚ ≤ P and Σ_(q∈S) log q ≤ P. Take m = M ≥ p ≥ 2. As log[F₀ : ℚ] ≤ adelicCost F₀, H = 2P^210 + P + 2P^103 ≤ P^212 works.

The approximation of sections (0.24(c)) applies over ℚ in Sects(M, 1). It uses the targets of 4.16(e) at the representative pads over S ∪ {p}, with precision ⌊P^210⌋. It gives a small section f of archimedean cost H′ = 2·log M + adelicCost ℚ + ⌊P^210⌋·(log p + Σ_(q∈S) log q) + P^212 ≤ 2P^103 + P + 3P^211 + P^212 ≤ P^214. This f is locally split at every pad over S ∪ {p} (4.16(c)).

f is equivariant over alg for Q ↦ g·Q (EllipticCurveTorsorPointsPartIII §2.8(b)). So the bound on the height of the zeros (EllipticCurveTorsorPointsPartIII §2.4(c), with the bound 0 at finite worlds and H′ at archimedean ones) gives Σ height(R) ≤ H′ over the M² zeros R. Hence some zero U has M²·height(U) ≤ P^214. Its twisted orbit over ℚ lies among the zeros. Let K = field_T(ℚ, U). Then [K : ℚ] ≤ M² (EllipticCurveTorsorPoints §3.7(c)) and log[K : ℚ] ≤ 2P^103 ≤ P^104. The root discriminant of the field of a point (EllipticCurveTorsorPointsPartIII §2.10(b)) with the small spanning family gives R_K ≤ 2(2(P^212 + P^214) + P + 1 + P^104) ≤ P^216. So adelicCost K ≤ 100(1 + P^104)² + P^216 ≤ P^220.

*Height.* log p ≥ P gives height(U) ≤ P^214·e^(−2P) ≤ e^(−P), once P^214 ≤ e^P. *Containment.* For q ∈ S ∪ {p} and e at q, take j from local splitting at e. A g fixing padQ e and E[ℓ(q)^j] pointwise has g∗U = U, hence fixes K (EllipticCurveTorsorPoints §3.7(b)). The input data used are: T killed by M, p ≤ M, log M ≤ P^103, p ∉ S and P ≤ log p ≤ 2P. Hardness is not used.

*Needs:* §§0.23–0.24, 4.13–4.16; and the sections of EllipticCurveTorsorPoints, EllipticCurveTorsorPointsPartIII and LocalDifferentsThroughEmbeddings that the Dependencies of this layer list for this section.

Locators: OAI26lib SF/Seed/Auxiliary/Proof.lean (auxiliary). Clause (b) is written here.

*Status:* (a) T1 given the instance of the class of place data, which LocalDifferentsThroughEmbeddings §3.8(g) proves; proved in the collection's Lean development. (b) T1 given the same instance; argued here.

**Checks.**

- *The chain of exponents.* The costs run P^210 (the splitting field), P^212 (small spanning), P^214 (the approximation), P^216 (the root discriminant) and P^220 (the adelic cost), each step absorbing a factor at most 8 and lower powers; with P = X^100 every step holds for every u.
- *The height needs M ≥ e^P.* With M = 2, the bound M²·height(U) ≤ P^214 would give only height(U) ≤ P^214/4. The hypothesis p ≤ M with log p ≥ P is what turns it into e^(−P).

### Examples

The digits of 13 in base 4 (4.14); the block datum for m = 2 and its precision 41 (4.14, 4.16).

### Dependencies

4.13 uses EllipticCurveTorsorPoints §§1.1, 2.4, 3.6 and 3.13 and LocalDifferentsThroughEmbeddings §§2.3 and 3.8; 4.14 uses 1.1, EllipticCurveTorsorPoints §§1.1, 2.5 and 3.6, LocalDifferentsThroughEmbeddings §4.10, EllipticCurveEnvironmentsPartII §2.7 and EllipticCurveEnvironmentsPartIII §1.1; 4.15 uses 4.14, EllipticCurveTorsorPoints §§2.5 and 3.6, EllipticCurveTorsorPointsPartIII §§2.1, 2.2, 2.4 and 2.8, EllipticCurveEnvironments §1.1, EllipticCurveEnvironmentsPartII §§2.7 and 4.14 and EllipticCurveEnvironmentsPartIII §1.1; 4.16 uses 0.23, 4.14–4.15, EllipticCurveTorsorPoints §3.6, EllipticCurveTorsorPointsPartIII §§2.1, 2.4, 2.7, 2.8 and 3.11, LocalDifferentsThroughEmbeddings §2.3, EllipticCurveEnvironments §4.11 and EllipticCurveEnvironmentsPartII §4.14; 4.17 uses 0.23, 0.24, 4.13–4.16, EllipticCurveTorsorPoints §§1.1, 2.4, 3.6 and 3.7, EllipticCurveTorsorPointsPartIII §§2.4, 2.7, 2.8, 2.9 and 2.10 and LocalDifferentsThroughEmbeddings §3.8.


## Layer 5: preparation, the stage and the headline

A game collects the data the stage needs: the input, a second good prime q, a cheap spanning constant and an origin of tiny height. A ready field carries the bounds on degree, root discriminant and local differents that survive the stage. The stage composes harvest and release over a ready field. The single step uses the cheap tight span; the pair step uses the sparse section and one conjugation.

### 5.18 Games, wallets and preparation

(a) A *game* (E, S, u, p, M, T, κ, q, U) consists of data with the following properties:
- Input(S, u, p, M, T), and every prime outside S is good;
- #S ≤ L and Σ_(p′∈S) log p′ ≤ L;
- E has cheap spanning with κ ≤ L;
- q is a good prime with log q ≤ L;
- height(U) ≤ e^(−P).

Then p is good, p ≠ q (as log q ≤ L < P ≤ log p), and log p′ ≤ L for every p′ ∈ S.

(b) A *wallet* (S, u, p, K, α), for a number field K and α ∈ ℝ, means: Unram(K, p), log[K : ℚ] ≤ α·P^104, R_K ≤ α·P^220, and localDiff(K, e) ≤ α·10^15·L for every pad e at every p′ ∈ S. Wallets add under composita: wallets (S, u, p, K, α) and (S, u, p, K′, α′) give a wallet (S, u, p, K ⊔ K′, α + α′). They pass from K to g(K) for g ∈ AutC with the same α. K is *ready* (for S, u, p, T, U) if it carries a wallet with α = 4, U ∈ T(K) and E[D] ⊆ E(K). Then adelicCost K ≤ 100(1 + 4P^104)² + 4P^220 ≤ P^230.

(c) *Theorem (preparation).* Let E be a metrized theta model and S a finite set of primes with every prime outside S good. Then for all large u, for every prime p, M ∈ ℕ and twist T with Input(S, u, p, M, T), there are κ, q, U and a number field F with the following properties: (E, S, u, p, M, T, κ, q, U) is a game, F is ready, and F^g = F ⊔ g(F) is ready for every g ∈ AutC.

(d) *Weak games* (argued here). A *weak game* is defined as a game, with Input′ (4.13(b)) in place of Input. Every game is a weak game, and the consequences listed in (a) hold for weak games, with the same proof.

(e) *Preparation without hardness* (argued here). (c) holds with Input′ in place of Input and "weak game" in place of "game". (c) follows: under Input, the weak game of (e) is a game.

Route (T1). (a) p ∉ S, so p is good; L = log P < P ≤ log p and log q ≤ L; each log p′ is at most the sum. (b) Laws 6, 8, 11 and 13, with 1.1(c) for degrees; Unram passes to composita and images (LocalDifferentsThroughEmbeddingsPartII §1.1(c)). The bound on adelicCost follows from log[K : ℚ] ≤ 4P^104 and R_K ≤ 4P^220. The route of (e), which uses Input′ only, proves (c) as well:
- *The data.* q is any prime outside S, and κ comes from 1.3(c). For large u, L is at least #S, Σ_S log p′, κ and log q. EllipticCurveTorsorPoints §3.12(d) gives F₀ with 0 ∈ T(F₀), E[M] ⊆ E(F₀) and adelicCost F₀ ≤ P^210, from M ≥ p ≥ 2, log M ≤ P^103 and T killed by M. Then 4.17(b) gives K and U.
- *A wallet of weight 1 for K.* At a pad over p, inertia fixes padQ e (LocalDifferentsThroughEmbeddings §2.4(b)). It also fixes E[ℓ(p)^j], as the division field is unramified at the good p ∤ ℓ^j (EllipticCurveTorsorPoints §3.10(c), LocalDifferentsThroughEmbeddingsPartII §1.1(c)). So inertia fixes K, and Unram(K, p) holds. log[K : ℚ] ≤ 2·log M ≤ 2P^103 ≤ P^104, and R_K ≤ adelicCost K ≤ P^220. For p′ ∈ S, localDiff(K, e) ≤ localDiff(ℚ(E[ℓ(p′)^j]), e) ≤ log p′ + 4·log 3 ≤ 10^15·L, by law 4 and EllipticCurveTorsorPoints §3.11(b).
- *A wallet of weight 1 for G = ℚ(E[D]).* G is unramified at p, as p ∤ D (1.1(c)). log[G : ℚ] ≤ 4·log D ≤ P^104 (EllipticCurveTorsorPoints §3.9(b)), and R_G ≤ Σ_S log p′ + 5·log D ≤ P^220 (EllipticCurveTorsorPoints §3.11(d)). localDiff(G, e) ≤ log p′ + 4·log D ≤ (1 + 8·10^8)·L (LocalDifferentsThroughEmbeddingsPartII §1.1(c)), as log D = 2·10^8·L.
- *F = K ⊔ G.* It carries a wallet of weight 2, and F ⊔ F = F gives weight 4; U ∈ T(F) and E[D] ⊆ E(F), so F is ready. F ⊔ g(F) carries weight 2 + 2.

*Needs:* §§1.1, 1.3, 4.13, 4.17; and the sections of EllipticCurveTorsorPoints, LocalDifferentsThroughEmbeddings and LocalDifferentsThroughEmbeddingsPartII that the Dependencies of this layer list for this section.

Locators: OAI26lib SF/Seed/Prep.lean (Game, Game.pgood, Game.ne, Game.log_le, Wallet, Ready, Ready.cost, Wallet.sup (private), Wallet.map (private), prepare). Clauses (d) and (e) are written here.

*Status:* (a), (b), (d) definitions, with their consequences T1; in the collection's Lean the laws of wallets take the class of laws of local differents as instance argument. (c) T1 given the instance of the class of place data, which LocalDifferentsThroughEmbeddings §3.8(g) proves; proved in the collection's Lean development. (e) T1 given the same instance; argued here.

**Checks.**

- *The cost of a ready field against the stage degree.* P^230 = X^23000 < J_u = 8X^30000, the comparison the stage uses.
- *p ≠ q is forced.* log q ≤ L = log P < P ≤ log p; a game with q = p would need log p ≤ log P, false.

### 5.19 The stage

(a) *Theorem.* Let (E, S, u, p, M, T, κ, q, U) be a game and K ready. Assume the following:
- n ≥ 1 with n ≤ D, and no prime outside S divides n;
- ω : ι → E[D] is injective (ι finite);
- k ≤ J_u and #ι·k + 2 ≤ J_u;
- 1 ≤ b ≤ P;
- TightSpan(K, pins of T, U, n, ω, k, J_u, 10^6·J_u·b) holds.

Then there are a number field K′ and a point Q₁ with Fine(S, u, p, T, K′, Q₁), height(Q₁) ≤ 2(e^(−P) + 10^9·b/n²) and, for each i, Often_K′(k/J_u, e ↦ ρ_e(n(Q₁ − ctr(e)) − ω_i) < 1).

(b) *For weak games* (argued here). The same holds for every weak game (5.18(d)) in place of a game; (a) follows.

Route (T1). The route uses no hardness, so it proves (b) and with it (a). p ∤ D (1.1(c)), and the pins are marks (1.2(c)). Apply 2.9(b) with N = D (2J_u < D²), J_u ≤ p (as p ≥ e^P), J_u even and H′ = 10^9·b. The budget holds: log J_u + adelicCost K + 3·log p + 3·log q + 10^6·J_u·b ≤ log(8X^30000) + P^230 + 6P + 3L + 10^6·J_u·b ≤ 10^9·J_u·b, as P^230 = X^23000 < J_u. Then 2.10(c), with J_u ≥ 3, gives K′ and Q₁. Fine (EllipticCurveTorsorPoints §3.13(b)):
- Q₁ ∈ T(K′); E[D] ⊆ E(K) ⊆ E(K′); Unram(K′, p).
- log[K′ : ℚ] ≤ 2·log D + log J_u + 4P^104 ≤ P^110.
- R_K′ ≤ 2(2(L·J_u + 10^9·P·J_u) + P^230 + 1 + log J_u + 4P^104) + L·(L + 2·log D) ≤ P^900, since 10^9·P·J_u ≤ X^30200 and P^900 = X^90000.
- At a pad e over p′ ∈ S, law 7 with d = n²·J_u gives localDiff(K′, e) ≤ localDiff(K, e) + log p′ + log(n²·J_u) ≤ (4·10^15 + 1 + 4·10^8 + 400)·L ≤ L·√L, as √L ≥ 10^16.

The height bound is 2.10(c) with height(U) ≤ e^(−P).

*Needs:* §§1.1–1.3, 1.8, 2.9, 2.10, 5.18; and the sections of EllipticCurveTorsorPoints and LocalDifferentsThroughEmbeddingsPartII that the Dependencies of this layer list for this section.

Locators: OAI26lib SF/Seed/Stage.lean (firstDeg, stageDeg, stageDeg_min, Game.stageDeg_le, Game.stage). Clause (b) is written here.

*Status:* (a) T1 given the instance of the class of place data, which LocalDifferentsThroughEmbeddings §3.8(g) proves; proved in the collection's Lean development, with the class of laws of local differents as instance argument. (b) T1 given the same instance; argued here.

**Checks.**

- *The stage degree.* J_u = 8X^30000 = 2^(3+30000t) is even and at least 3, and log J_u = log 8 + 300·L ≤ 400·L, the term 400 of the bound on local differents.

### 5.20 The two steps

In (a) and (b), let (E, S, u, p, M, T, κ, q, U) be a game and K ready.

(a) *Single step.* There are a number field K′ and a point Q₁ with Fine(S, u, p, T, K′, Q₁), height(Q₁) ≤ P²/D² and Often_K′(1 − P^(−200), e ↦ some τ ∈ E[D] has ρ_e(Q₁ − ctr(e) − τ) < 1).

(b) *Pair step.* If moreover K^g is ready for every g ∈ AutC, and τ ∈ E[D], there are K′ and Q₁ with Fine(S, u, p, T, K′, Q₁), height(Q₁) ≤ X^20·√X, Often_K′(X^(−40), e ↦ ρ_e(Q₁ − ctr(e)) < 1) and Often_K′(X^(−40), e ↦ ρ_e(Q₁ − ctr(e) − τ) < 1).

(c) *Single step at level n, for weak games* (argued here). Let (E, S, u, p, M, T, κ, q, U) be a weak game, K ready, and n ∈ ℕ with 1 ≤ n ≤ D and no prime outside S dividing n. Then there are K′ and Q₁ with Fine(S, u, p, T, K′, Q₁), height(Q₁) ≤ P²/n² and Often_K′(1 − P^(−200), e ↦ some τ ∈ E[n] has ρ_e(Q₁ − ctr(e) − τ) < 1). (a) is the case of a game and n = D. D = 2^(100Bt) has the single prime factor 2, which lies in S as 2 is not good.

Route (T1). (c), and (a) with it: apply 5.19(b) with n, the one offset 0, k = J_u − 2 and b = P. The span comes from 1.3(e) and (d): (J_u − 2)·log p + κ·J_u ≤ (J_u − 2)·2P + L·J_u ≤ 10^6·J_u·P. The height is 2(e^(−P) + 10^9·P/n²) ≤ P²/n², since e^(−P)·n² ≤ e^(−P)·D² ≤ 1 and P ≥ 4·10^9. The fraction is (J_u − 2)/J_u ≥ 1 − P^(−200) (1.8(a)), as J_u ≥ 2X^20000 = 2P^200. At the good p, ρ_e(n(Q₁ − ctr(e))) < 1 gives τ ∈ E[n] with ρ_e(Q₁ − ctr(e) − τ) < 1 (EllipticCurveTorsorPointsPartIII §3.11(c)).

(b) The offsets are the elements of the set {0, τ}: two offsets, or one when τ = 0, so #ι ≤ 2. Take n = 1.
- *Start.* Apply 3.11(b) with d = d_u, k = k_u ≤ J_u ≤ p and μ = m_u. The count holds: k_u·2k_u = 128X^59920 < 512X^59920 = m_u·d_u. So does the cost: log d_u + 2m_u·P + P^230 + 1 + 4P^104 + log 2 + L·d_u ≤ 10^5·d_u·X^20, where 2m_u·P = 1024·d_u·X^20.
- *Move.* Apply 3.12(b) with F = ℚ(E[D]) and η = P^(10B) from Input. Then d_u²·[F : ℚ] ≤ X^60000·D⁴ = X^(60000+8·10^10) < X^(2·10^11) = P^(10B) (EllipticCurveTorsorPoints §3.9(b)). Take Ω = 1000·d_u ≥ P^230 + 8·d_u + L. This works as height(U − g∗U) ≤ 2·height(U) + 2·height(g∗U) = 4·height(U) ≤ 4: g∗U differs from g·U by a point of E[M] (EllipticCurveTorsorPoints §2.4(b), 3.6(b)). Take n = 6·d_u, so that 2d_u + n = J_u. The cost is 1000·d_u + 10^5·d_u·X^20 + 7L·d_u ≤ 10^6·J_u·X^20.
- *Stage.* Apply 5.19(a) over K^g with n = 1, k = k_u and b = X^20 ≤ P (2k_u + 2 ≤ J_u). The height is 2(e^(−P) + 10^9·X^20) ≤ X^20·√X, and the fraction k_u/J_u = X^(−40).

Hardness enters (b) through 3.12(b) only.

*Needs:* §§1.3, 1.8, 3.11, 3.12, 5.18, 5.19; and the sections of EllipticCurveTorsorPoints and EllipticCurveTorsorPointsPartIII that the Dependencies of this layer list for this section.

Locators: OAI26lib SF/Seed/Approx.lean (Game.single (private)); SF/Seed/Pair.lean (pairCount, sparseCount, pairCount_le, pairCount_ratio, pair_start (private), pair_span, Game.pair). Clause (c) is written here.

*Status:* (a), (b) T1 given the instance of the class of place data, which LocalDifferentsThroughEmbeddings §3.8(g) proves; proved in the collection's Lean development, with the class of laws of local differents as instance argument. (c) T1 given the same instance; argued here.

**Checks.**

- *The counts.* k_u/J_u = 8X^29960/(8X^30000) = X^(−40); 2d_u + 6d_u = 8d_u = J_u; and k_u·2k_u = 128X^59920 < 512X^59920 = m_u·d_u.
- *τ = 0 in (b).* There is one offset, and the two fractions concern the same event ρ_e(Q₁ − ctr(e)) < 1.
- *n = 1 in (c).* E[1] = {0}: the point reduces to the centre at a fraction 1 − P^(−200) of the embeddings, with height at most P².

### 5.21 Headline: two prescribed reductions

*Theorem.* The approximation property of EllipticCurveTorsorPoints §3.13(d) holds. Let E be a metrized theta model and S a finite set of primes with every prime outside S good. Then for all large u, for every prime p, M ∈ ℕ and twist T with Input(S, u, p, M, T) (p ∉ S; P ≤ log p ≤ 2P; p ≤ M; log M ≤ P^103; T killed by M; T P^(10B)-hard):

(a) (*ordinary request*) some number field K ∈ Amb and point Q have Fine(S, u, p, T, K, Q), height(Q) ≤ P²/D² and Often_K(1 − P^(−200), e ↦ some τ ∈ E[D] has ρ_e(Q − ctr(e) − τ) < 1);

(b) (*switch*) for every τ ∈ E[D] some K and Q, depending on τ, have Fine(S, u, p, T, K, Q), height(Q) ≤ X^20·√X, Often_K(X^(−40), e ↦ ρ_e(Q − ctr(e)) < 1) and Often_K(X^(−40), e ↦ ρ_e(Q − ctr(e) − τ) < 1).

(c) (*the ordinary request without hardness, at every admissible level*; argued here) Let E and S be as above. Then for all large u the following holds for every prime p, M ∈ ℕ and twist T with Input′(S, u, p, M, T) (4.13(b)), and every n ∈ ℕ with 1 ≤ n ≤ D whose prime factors all lie in S. Some K and Q have Fine(S, u, p, T, K, Q), height(Q) ≤ P²/n² and Often_K(1 − P^(−200), e ↦ some τ ∈ E[n] has ρ_e(Q − ctr(e) − τ) < 1). (a) is the case n = D under Input.

Here Fine(S, u, p, T, K, Q) means: Q ∈ T(K), E[D] ⊆ E(K), Unram(K, p), log[K : ℚ] ≤ P^110, R_K ≤ P^900, and localDiff(K, e) ≤ L·√L at every pad e over every prime of S. In the collection's Lean the theorem takes one class argument, the class of laws of local differents, closed by LocalDifferentsThroughEmbeddingsPartII §1.3. Its route passes through the instance of the class of place data, which the collection proves and LocalDifferentsThroughEmbeddings §3.8(g) states with its proof; this roadmap does not state that proof.

Route (T1). For all large u, 5.18(c) gives a game and a ready F with every F^g ready. The ordinary request is 5.20(a) with K = F, and the switch for τ is 5.20(b). For (c), 5.18(e) gives a weak game and a ready F, and 5.20(c) concludes. Hardness (P^(10B)) is used only in (b), through 3.12(b).

*Needs:* §§5.18, 5.20; and the sections of EllipticCurveTorsorPoints, LocalDifferentsThroughEmbeddings and LocalDifferentsThroughEmbeddingsPartII that the Dependencies of this layer list for this section.

Locators: OAI26lib SF/Seed/Approx.lean (approx); SF/Twist/Approx.lean (Input, Fine, Often, Approx), the property, which EllipticCurveTorsorPoints §3.13 states. Clause (c) is written here.

*Status:* (a), (b) proved in the collection's Lean development; T1 given the instance of the class of place data, which LocalDifferentsThroughEmbeddings §3.8(g) proves. (c) T1 given the same instance; argued here.

**Checks.**

- *The two height bounds.* X^20·√X = X^20.5 = P^0.205, far above P²/D² = P^(2−2B); and X^(−40) = P^(−2/5).
- *(a) lies in (c).* D is a power of 2, and 2 ∈ S because 2 is not good, so n = D is admissible in (c), with height bound P²/D².
- *Input′ is weaker.* The trivial twist (cocycle 0, every centre 0) is killed by every M, and the orbit of 0 under its twisted action is {0}, so it is η-hard only for η ≤ 1 < P^(10B). For p and M satisfying the other clauses it satisfies Input′ but not Input: clause (c) applies to it, the switch does not.

### Examples

The trivial twist under Input′ (5.21, Checks); the level n = 1 (5.20, Checks).

### Dependencies

5.18 uses 1.1, 1.3, 4.13, 4.17, EllipticCurveTorsorPoints §§1.1, 2.4, 3.6, 3.9, 3.10, 3.11, 3.12 and 3.13, LocalDifferentsThroughEmbeddings §2.4 and LocalDifferentsThroughEmbeddingsPartII §§1.1 and 1.3; 5.19 uses 1.1–1.3, 1.8, 2.9, 2.10, 5.18, EllipticCurveTorsorPoints §§1.1 and 3.13 and LocalDifferentsThroughEmbeddingsPartII §§1.1 and 1.3; 5.20 uses 1.3, 1.8, 3.11, 3.12, 5.18, 5.19, EllipticCurveTorsorPoints §§1.1, 2.4, 3.6, 3.8, 3.9 and 3.13 and EllipticCurveTorsorPointsPartIII §3.11; 5.21 uses 5.18, 5.20, EllipticCurveTorsorPoints §3.13, LocalDifferentsThroughEmbeddings §3.8 and LocalDifferentsThroughEmbeddingsPartII §1.3.


## Relation to the manuscript

The manuscript's Proposition 2.4 (OAI26TSF, p. 18) is the counterpart of 5.21 for abelian varieties of any dimension g ≥ 1 with a principal polarisation; its §§2.4–2.8 (pp. 28–37) carry out the construction. The differences:

- *Setting.* The manuscript treats abelian varieties over a number field; here, as in the collection's Lean, an elliptic curve over ℚ on T², with torsors presented as cocycles on AutC.
- *The prime.* The manuscript chooses p splitting completely, by Chebotarev, with P = log p of size (log M)^(1/102) (Proposition 2.4). Here 5.21 holds for every prime p ∉ S with P ≤ log p ≤ 2P, p ≤ M and log M ≤ P^103.
- *Period.* The manuscript asks the period to exceed C_per·D^(2g)·l^g for switches only. Input asks P^(10B)-hardness for both requests, and only the switch uses it (3.12); 5.21(c) removes it from the ordinary request.
- *Heights.* For a point t with M(σt − t) = 0, the manuscript bounds ĥ(z − t) by a constant times P/D² for the ordinary request and by a constant times 1 + P·f^(1+1/g), with f = P^(−2/5), for a switch. Here the bounds are P²/D² and X^20·√X, with fraction X^(−40) = P^(−2/5).
- *Torsion level.* The manuscript allows every integer 1 ≤ D ≤ P^B for a fixed B ≥ 1. The collection fixes D = P^B with B = 2·10^8; 5.21(c) allows every level n ≤ D whose prime factors lie in S.
- *Fields.* The manuscript bounds log[L_z : ℚ] by a constant times P^103, and bounds the differents and last upper breaks of the normal closure, with the estimate (2.1) (p. 18). Fine asks log degree at most P^110, root discriminant logarithm at most P^900 and local differents at most L·√L over S, with no counterpart of (2.1).
- *Frequencies.* The manuscript conditions on each embedding of F′ (Definition 2.2, p. 17); Often counts all embeddings of K.
- *Origin.* Lemma 2.13 (p. 28) gives an origin of height a constant times (log n)/n², through Lemma 2.11 (p. 23) and a Jacobian. Here templates of torsion blocks (4.14–4.16) and the root discriminant of a point give height at most e^(−P).
- *One orbit.* Lemma 2.14 (p. 32) makes the special fibre at a second prime a single Frobenius orbit; here an Eisenstein-type section is prescribed at q (1.7).
- *Spanning.* Lemma 2.16 (p. 34) uses Proposition 2.6 (p. 19) and a Koszul complex; here one conjugate and the pencil (3.12).
- *Lifting at p.* The manuscript's §2.7 (pp. 35–36) rescales and applies Hensel's lemma. Here k ≤ p samples at mutual distance 1/p are placed, and roots are located by comparing canonical values (1.5, 1.6, 3.11).
- *Ordinary request.* The manuscript sums j roots on a curve and divides by D. Here the marks are placed after multiplication by D, and one division follows (2.10(b)).

The manuscript states Lemma 2.11, the estimate (2.1) and Definition 2.17 (p. 37) with no counterpart here.

## Downstream consumers

- *EllipticCurveTorsorPointsPartV* applies 5.21: its hypothesis that the approximation property holds is this theorem. It also applies the monotonicity of fractions of embeddings in the form of 1.8(a).
- *SmallSectionsOnAmbientAbelianVarietiesPartIII* applies the covering criterion in the form of 1.8(b).
- *AbelianTorsorPointsPartVI* applies fractions of embeddings in the forms of 1.8: the monotonicity of 1.8(a) and the covering criterion of 1.8(b).
- *AbelianTorsorPointsPartIII* and *AbelianTorsorPointsPartIV* compare their constructions for abelian varieties with 1.3, 3.11, 3.12 and 4.13–4.17; these are comparisons, with no dependency.
- *TateShafarevichFiniteness* reduces the finiteness of Tate–Shafarevich groups to a bound on periods, the end goal the Summary names; the manuscript's route to that bound through points of torsors lies outside its scope, and 5.21 is the elliptic case over ℚ of the manuscript's Proposition 2.4 on that route.

## Scope and ownership

This roadmap owns 0.23–5.21: representative pads and isometries of pads, approximation at finitely many places, equivariant functions and the approximation of sections, small integers spanning a number field and Siegel's lemma with congruences, the distance and samples at a pad, marks and pins, cheap and tight sections with their spans, nearness, forcing and prescription, cluster sets, landing, bulk, fractions of embeddings with their monotonicity and covering criterion, harvest and release, sparse sections, one conjugation, the auxiliary statement with its weak form, blocks, roots, templates and local targets, the auxiliary origin, games, wallets, readiness and preparation, the stage, the two steps and the theorem that the approximation property holds, with its form without hardness at every admissible level. The statements of Layer 0 and of 1.8 belong with LocalDifferentsThroughEmbeddingsPartIII, the part of the family of LocalDifferentsThroughEmbeddings planned for approximation, Siegel's lemma, equivariant functions and fractions of embeddings in number fields inside ℂ; they are stated here, in its generality.

It leaves to named roadmaps:
- *EllipticCurveTorsorPoints*: the parameter and its sizes, heights and the Green function, twists, centres, the twisted action, fields of definition, hardness, division and splitting fields with their ramification, Input, Fine, Often and the statement of the approximation property (EllipticCurveTorsorPoints §§1.1, 2.2–2.5 and 3.6–3.13). This roadmap proves the property and defines nothing that roadmap defines.
- *EllipticCurveTorsorPointsPartIII*: sections of theta bundles as functions on points, canonical values, factorisation and prescribed zeros, the total height of zeros, Weierstrass monomials, the pencil, root location, twisted sections, small spanning sections, root discriminants from sections, green scaling and the isometries of worlds (EllipticCurveTorsorPointsPartIII §§2.1–2.10 and 3.11).
- *LocalDifferentsThroughEmbeddings* and its Part II: Amb, AutC, pads, padQ and padAlg, density of a field in its compositum with padQ e, inertia, local differents, places and divisors of a number field, adelic cost, worlds, the class of place data with the proof of its instance (LocalDifferentsThroughEmbeddings §3.8(g)), and the class of laws of local differents with the proof that it holds (LocalDifferentsThroughEmbeddingsPartII §1.3).
- *PressureLawsAndTaggedPacketsPartIII*: the integral form of weak approximation at the embeddings of a number field into ℂ_p (PressureLawsAndTaggedPacketsPartIII §3.6(c)), which 0.25(b) applies.
- *EllipticCurveEnvironments* and its Parts II and III: theta models, metrics at all places, the disc function, the slack, good primes, the local parameter, the separation of torsion and packing (EllipticCurveEnvironments §§1.1 and 4.11, EllipticCurveEnvironmentsPartII §§2.7 and 4.14, EllipticCurveEnvironmentsPartIII §§1.1 and 1.2).
- *Mathlib*: the degree of a compositum and of a conjugate field (1.1(c)), the house of an algebraic number (3.11(b)), spans and bases (0.24, 0.25, 1.3), the number of embeddings of a number field (0.23, 1.8), integral bases (0.25) and the pigeonhole principle (0.25), by the declarations listed under From Mathlib below.

This roadmap does not treat the manuscript's Proposition 2.4 for principally polarised abelian varieties of any dimension over a number field; the closing comparison records how it differs.

## Exact supplier contracts

### From Mathlib

- `IntermediateField` and `NumberField`: the subfields of ℂ that make up Amb, and the number fields among them (Conventions).
- `Module.finrank`: the degree [K : ℚ] of a field K ∈ Amb (throughout).
- `IntermediateField.finrank_sup_le`: the degree of a compositum of intermediate fields is at most the product of the degrees (1.1(c)).
- `IntermediateField.equivMap`: an intermediate field is isomorphic, as an algebra, to its image under an algebra map (1.1(c)).
- `NumberField.house`: the largest absolute value of the conjugates of an algebraic number (3.11(b)).
- `Submodule.span`: spans of families of sections (1.3).
- `exists_linearIndependent`: a spanning set of a vector space contains a basis (0.24(c), 0.25(d)).
- `NumberField.Embeddings.card`: a number field K has [K : ℚ] ring maps into an algebraically closed field of characteristic 0, such as ℂ or ℂ_p (0.23(c), 1.8).
- `NumberField.RingOfIntegers.basis` and `NumberField.RingOfIntegers.rank`: a ℤ-basis of O_K, of [K : ℚ] elements (0.25(c)).
- `Fintype.exists_ne_map_eq_of_card_lt`: the pigeonhole principle (0.25(c)).
- `Real.log`, with log 0 = 0 (Conventions).

### From Tau Ceti

Nothing directly; the elliptic canonical heights of Tau Ceti enter through EllipticCurveTorsorPoints.

### From TauCetiRoadmap.EllipticCurveTorsorPoints

1.1 (the parameter and the sizes t, X, P, L, B, D, "for all large u"); 2.2 (points over subfields, algebraic points, nP algebraic iff P); 2.3 (green, the chord, nonvanishing, transport of green under worlds); 2.4 (the height and its laws: quadratic, nonnegative, height(nP) = n²·height(P), invariant under AutC and torsion translation); 2.5(b) (a point of E(padQ e) of every depth p^(−n)); 3.6 (twists, the twisted action, centres and their two laws, T(K), killed by m, η-hard, algebraicity); 3.7 (fields of definition and orbits, [field_T(K, Q) : ℚ] = #O_K(Q)·[K : ℚ]); 3.8(c) (moving finite sets apart under hardness); 3.9(b) (the division field is a number field of degree at most m⁴); 3.10(b)–(c) (inertia at good primes fixes algebraic points moved by prime-to-p torsion; division fields unramified at good p ∤ m); 3.11(b), (d) (local differents and root discriminants of division fields); 3.12(d) (a field of adelic cost at most P^210 splitting a twist killed by M, from the bounds on M alone); 3.13(a)–(d) (Input, Fine, Often and the approximation property).

### From TauCetiRoadmap.EllipticCurveTorsorPointsPartIII

2.1 (Sects(m, d), its dimension, products, canonical values, the ultrametric law); 2.2 (factorisation, split sections, prescribed zeros with sum 0); 2.3(c)–(d) (x_E^(d/2) at good pads; paired translation); 2.4(b)–(d) (the distribution relation; the total height of the zeros); 2.5(e)–(f) (conjugates of sections; cheap spanning by Weierstrass monomials); 2.6(a), (c) (a spanning set has a member nonzero at a point; the pencil); 2.7(b)–(c) (root location); 2.8(a)–(b) (twisted conjugation, twisted transport of canonical values, equivariance over alg); 2.9(c) (small spanning sections); 2.10(b) (the root discriminant of the field of a point); 3.11(a)–(e) (green at a good pad as an absolute value, green scaling, division and avoidance at a good pad, isometries of worlds).

### From TauCetiRoadmap.LocalDifferentsThroughEmbeddings

1.1(a), (d) (automorphisms of ℂ extending embeddings; z ∈ K exactly when every g fixing K fixes z); 1.2(a)–(b) (composita and images of number fields are number fields; every ring map K → ℂ_p is e|_K for a pad e); 2.3(a), (d)–(f) (padQ e and padAlg e; two pads with one absolute value on K are related by some g fixing K, and pads with one absolute value on ℂ have one padMap; automorphisms fixing padQ e preserve |e(·)| on padAlg e; density of K in K ⊔ padQ e); 2.4(a)–(b) (local differents; inertia fixes padQ e); 3.5(b), (d)–(e) (the degree psum; integrality from the absolute values at the finite places, |p| = 1/p; the ring maps inducing a prime of O_K number its local degree); 3.7(a)–(c) (divisors, prin and arch, their degrees, covering); 3.8(a)–(b), (f)–(g) (adelicCost; the class of place data, its statement 1 of approximation; approximation at the cost log[K : ℚ] + R_K + log 2; the instance); 3.9(b) (equal absolute values on K exactly for ring maps with one centre); 4.10(a) (|n|_w = 1 at a world over p exactly when p ∤ n); 4.11 (the world w·g; (c) every ring map K → ℂ_p has [K′ : K] extensions to K′ ⊇ K).

### From TauCetiRoadmap.LocalDifferentsThroughEmbeddingsPartII

1.1(a), laws 1, 3, 4, 6, 7, 8, 10, 11, 12 and 13; 1.1(c) (Unram through inertia, under composita and images; localDiff(K, e) ≤ log p + log[K : ℚ]); 1.3 (the class of laws holds).

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIII

§3.6(c) (the integral form of weak approximation: for a ring map v : K → ℂ_p, x ∈ K with |v(x)| ≤ 1 and radii r_w > 0, some y ∈ O_K has |w(y − x)| < r_w at every ring map w : K → ℂ_p inducing the absolute value of v and |w(y)| < r_w at every other one), applied in 0.25(b).

### From TauCetiRoadmap.EllipticCurveEnvironments

§1.1(b) (the grids E[n] with n² points); §4.11 (places of ℂ, good primes, metrized theta models).

### From TauCetiRoadmap.EllipticCurveEnvironmentsPartII

2.7(a)–(b) (the disc function, its bounds and its ultrametric law at a world over a prime); 4.14(b)–(c) (the slack; δ = ρ at a pad over a good prime, ρ ≤ s·δ and δ ≤ s·ρ).

### From TauCetiRoadmap.EllipticCurveEnvironmentsPartIII

1.1(a), (d), (e) (the local parameter; ρ(nP) = |n|·ρ(P) when ρ(P)⁴ < |n|, and ρ(nP) = ρ(P) when ρ(P) < 1 and |n| = 1; ρ = 1 on nonzero points of E[n] with |n| = 1); 1.2(d) (packing).

## References

- OAI26TSF: OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, OpenAI Math Release preprint, December 19, 2026 edition, machine-written and not refereed. Definition 2.2 (p. 17); Proposition 2.4 and display (2.1) (p. 18); Proposition 2.6 (p. 19); Lemma 2.11 (p. 23); §2.4 with Lemma 2.13 (p. 28); §2.5 with Lemma 2.14 (p. 32); §2.6 (p. 33) with Lemma 2.16 (p. 34); §2.7 (pp. 35–36); §2.8 (p. 36); Definition 2.17 and the conclusion of the proof of Proposition 2.4 (p. 37). Cited for the comparison after Layer 5.
- OAI26lib: OpenAI, formal library accompanying the OpenAI Math Release preprints (openai/math, commit 25d68c0, folder lean/OAI/NumberTheory), machine-written and not refereed. The files SF/Adelic/{CRT, Modulus, Sections, Conjugate, Covariant, Small, Entropy}.lean, SF/Pad/Iso.lean, SF/Seed/*.lean, SF/Seed/Auxiliary/*.lean and the definition of Often in SF/Twist/Approx.lean, cited by path and declaration name on the Locators lines; the rest of SF/Twist/Approx.lean and RC/Place/Complete.lean are located only.
