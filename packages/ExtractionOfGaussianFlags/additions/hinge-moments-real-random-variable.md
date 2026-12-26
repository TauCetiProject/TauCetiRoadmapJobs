### 1.13 Hinge moments of a real random variable

Let `X` be a real random variable on a probability space `(Ω, P)` with `E|X|^p < ∞` for a real
`1 ≤ p < ∞`, and write `‖X‖_p = (E|X|^p)^(1/p)`. For `σ, a ∈ ℝ` the hinge moment of order `p` is
`h_p(σ, a) = (E max(σX + a, 0)^p)^(1/p)`, finite because `max(σX + a, 0) ≤ |σ||X| + |a|`. At
`σ = 1` and `a = −t`, its `p`-th power `E max(X − t, 0)^p` is the stop-loss transform of degree `p`
of the law of `X` at `t`. Prove that:

- `h_p(σ, a) ≥ 0`, and `h_p(0, a) = max(a, 0)`;
- `h_p` is positively homogeneous: `h_p(tσ, ta) = t·h_p(σ, a)` for every `t ≥ 0`;
- `h_p` is subadditive: `h_p(σ + τ, a + b) ≤ h_p(σ, a) + h_p(τ, b)`;
- `h_p(σ, a)` is nondecreasing in `a`;
- `h_p(σ, a) ≤ |σ|·‖X‖_p + |a|` and `|h_p(σ, a) − h_p(τ, b)| ≤ |σ − τ|·‖X‖_p + |a − b|`;
- `h_1(σ, a) ≤ h_p(σ, a)`;
- if `E e^(pσX) < ∞`, then `h_p(σ, a) ≤ e^a·(E e^(pσX))^(1/p)`.

For `X` of law `ProbabilityTheory.gaussianReal 0 1`, `‖X‖_1 = √(2/π) ≤ 1` (§1.10 at `n = 1`),
`‖X‖_2 = 1` and `E e^(2σX) = e^(2σ²)`; so `h_1 ≤ h_2 ≤ |σ| + |a|`, both `h_1` and `h_2` are
1-Lipschitz for the distance `|σ − τ| + |a − b|`, and `h_2(σ, a) ≤ e^(a + σ²)`.

*Proof route.* Subadditivity: `max(x + y, 0) ≤ max(x, 0) + max(y, 0)` pointwise, and Minkowski's
inequality (`MeasureTheory.eLpNorm_add_le`, for `1 ≤ p`). Homogeneity: `max(tx, 0) = t·max(x, 0)`
for `t ≥ 0`. Monotonicity in `a` is pointwise, and at `σ = 0` the variable is the constant
`max(a, 0)`. The two bounds: `h_p(s, c) ≤ ‖sX + c‖_p ≤ |s|·‖X‖_p + |c|`, since `max(y, 0) ≤ |y|`;
then subadditivity at `(σ, a) = (σ, 0) + (0, a)`, and at `(σ, a) = (τ, b) + (σ − τ, a − b)` and
`(τ, b) = (σ, a) + (τ − σ, b − a)`. `h_1 ≤ h_p` is the monotonicity of the `L^p` seminorm in `p`
under a probability measure (`MeasureTheory.eLpNorm_le_eLpNorm_of_exponent_le`). The exponential
bound: `max(y, 0) ≤ e^y` (from `y + 1 ≤ e^y`, `Real.add_one_le_exp`), so
`max(σX + a, 0)^p ≤ e^(pa)·e^(pσX)`; integrate and take the `p`-th root. The Gaussian values:
§1.10 (`TauCeti.Probability.integral_abs_gaussianReal` at `v = 1`), the variance
`ProbabilityTheory.variance_id_gaussianReal` with mean `0`, and the moment generating function
`ProbabilityTheory.mgf_gaussianReal` at `t = 2σ`.

*Needs:* Mathlib `MeasureTheory.eLpNorm`, `MeasureTheory.eLpNorm_add_le`,
`MeasureTheory.eLpNorm_le_eLpNorm_of_exponent_le`, `Real.add_one_le_exp`,
`ProbabilityTheory.variance_id_gaussianReal`, `ProbabilityTheory.mgf_gaussianReal`; §1.10.

**Checks.**

- For `X` standard Gaussian, `h_1(1, 0) = E max(X, 0) = 1/√(2π) ≈ 0.39894` (half of `E|X|`) and
  `h_2(1, 0) = √(E max(X, 0)²) = 1/√2 ≈ 0.70711`, so `h_1 ≤ h_2 ≤ |σ| + |a| = 1` reads
  `0.39894 ≤ 0.70711 ≤ 1`, and the exponential bound reads `0.70711 ≤ e ≈ 2.71828`.
- For `X` Rademacher (`±1` with probability `1/2` each), `h_1(1, 0) = 1/2` and
  `h_2(1, 0) = 1/√2 ≈ 0.70711`: the orders differ, and `h_1 ≤ h_2` is strict.
- Without the `p`-th root, `E max(σX + a, 0)^p` is homogeneous of degree `p`, not `1`: at `p = 2`,
  `σ = 0` and `a = 2` it is `4`, while `h_2(0, 2) = max(2, 0) = 2`.
