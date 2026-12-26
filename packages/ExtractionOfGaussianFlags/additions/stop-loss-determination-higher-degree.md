### 4.6 Determination by stop-loss transforms of higher degree

**Target** (`eq_of_integral_max_sub_pow_eq`). Let `n ≥ 1` be an integer and `μ, ν` laws on `ℝ`
with finite `n`-th moments. If `∫ max (x − t) 0 ^ n dμ = ∫ max (x − t) 0 ^ n dν` for every
`t ∈ ℝ`, then `μ = ν`. At `n = 1` this is the antisymmetry of the increasing convex order through
its stop-loss form (4.1); at `n = 2` the hypothesis says that the squared hinges
`a ↦ ∫ max (x + a) 0 ^ 2 dμ` of the two laws agree.

**Proof route.** For `1 ≤ k ≤ n` put `Φ_k(t) = ∫ max (x − t) 0 ^ k dμ`, and likewise `Ψ_k` for `ν`;
both are finite, the `k`-th moments being finite. For `2 ≤ k ≤ n`, `Φ_k` is differentiable with
`Φ_k′ = −k·Φ_(k−1)`: for increments `h` with `|h| ≤ 1` the difference quotients of the integrand
are bounded by `k (|x| + |t| + 1)^(k−1)`, which is `μ`-integrable since the `(k − 1)`-th moment is
finite, and differentiation under the integral sign applies
(`hasDerivAt_integral_of_dominated_loc_of_deriv_le`). So `Φ_n = Ψ_n` gives `Φ_(n−1) = Ψ_(n−1)`,
and descending, `Φ_1 = Ψ_1`. Then `IncreasingConvexOrderLE μ ν` and `IncreasingConvexOrderLE ν μ`
by the stop-loss form of 4.1, and antisymmetry on integrable laws (4.1) gives `μ = ν`. A second
route to the last step: equal degree-one transforms have equal right derivatives, and the right
derivative of `Φ_1` at `t` is `−μ((t, ∞))`; so the survival functions agree everywhere, and so do
the laws.

*Needs:* 4.1; `hasDerivAt_integral_of_dominated_loc_of_deriv_le`.

**Checks.**

- One threshold does not suffice: `N(0, 1)` and the Rademacher law have equal degree-2 transforms
  at `t = 0` (both `1/2`), and different ones at `t = 1`: `(1 + 1)·Φ̄(1) − φ(1) ≈ 2·0.158655 −
  0.241971 = 0.075339` for `N(0, 1)`, with `Φ̄` its survival function and `φ` its density, and `0`
  for the Rademacher law.
- The derivative rule at a point mass: for `μ = δ_2`, `Φ_2(t) = (2 − t)²` and `Φ_1(t) = 2 − t` for
  `t < 2`, so `Φ_2′(1) = −2 = −2·Φ_1(1)`.
- The moment hypothesis is needed: two Cauchy laws of different scales have no finite first
  moment, every stop-loss integrand `max (x − t) 0 ^ n` with `n ≥ 1` fails to be integrable, and
  with the convention that the integral of a non-integrable function is `0` both sides of the
  hypothesis vanish at every `t` while the laws differ.
