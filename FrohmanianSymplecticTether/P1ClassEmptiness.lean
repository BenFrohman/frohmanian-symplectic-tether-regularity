/-
Copyright (c) 2026 Benjamin Stanley Frohman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Benjamin Stanley Frohman
-/

module

public import FrohmanianSymplecticTether.FinalProductTheorem

/-!
# P1ClassEmptiness

Is the hypothesis class of (P₁)(a) empty or nonempty? (C1) is read with the rigid motions of
`ℝ³`, `(g·ω)(x) = R ω(R⁻¹(x - a))` (`CoadjointAction`), in two forms:

* equivariance (the repository's (C1), `InvariantUnderCoadjointAction`):
  `B(g·ω, g_* F, g_* G) = B(ω, F, G)` with `(g_* F)(η) = F(g⁻¹·η)`;
* plain invariance: `B(g·ω, F, G) = B(ω, F, G)` for all `F`, `G`.

For both, the class is nonempty if and only if `𝒯_κ = 0`
(`p1_class_nonempty_iff_tetherKernel_eq_zero`, `p1_class_plain_invariant_nonempty_iff`).
Any form in the class equals `𝒯_κ` (saturation and polarization), and `𝒯_κ` polarizes only if it
is `0` (`polarizes_tetherKernel_iff`); `0` satisfies every condition.

So the class is empty if and only if `𝒯_κ ≠ 0`. Neither `𝒯_κ = 0` nor `𝒯_κ ≠ 0` is proved:
both are statements about the fields that `Classical.choose` picks in `FunctionalDerivative`.
In particular the translation counterexample to plain invariance does not give emptiness here:
it needs a value `𝒯_κ(ω, F, G) ≠ 0`.
-/

open InnerProductSpace MeasureTheory
open scoped InnerProductSpace BigOperators
open NavierStokes3D ArnoldGeometric ForMathlib FrohmanianTether
open FrohmanianSymplecticTether.FinalProductTheorem

namespace FrohmanianSymplecticTether.P1ClassEmptiness

variable {kappa : ℝ}

/-- **The (P₁)(a) class, with (C1) the rigid-motion equivariance, is nonempty if and only if
`𝒯_κ = 0`.** -/
public theorem p1_class_nonempty_iff_tetherKernel_eq_zero :
    (∃ B : CoadjointOrbit → Functional → Functional → ℝ,
      (∀ ω F G, B ω F G = B ω G F) ∧ InvariantUnderCoadjointAction B ∧
      DegenerateWRTKineticEnergy B ∧ ProducesControllableNegativeFeedback kappa B ∧
      SaturatesTetherQuadratic kappa B ∧ Polarizes B ∧ Polarizes (TetherKernel kappa)) ↔
    TetherKernel kappa = 0 := by
  rw [p1_hypothesis_class_nonempty_iff]
  constructor
  · rintro ⟨_, hP⟩
    exact polarizes_tetherKernel_iff.mp hP
  · intro h
    exact ⟨fun F ω => by simp [h], polarizes_tetherKernel_iff.mpr h⟩

/-- **The (P₁)(a) class, with (C1) the plain rigid-motion invariance
`B(g·ω, F, G) = B(ω, F, G)`, is nonempty if and only if `𝒯_κ = 0`.** -/
public theorem p1_class_plain_invariant_nonempty_iff :
    (∃ B : CoadjointOrbit → Functional → Functional → ℝ,
      (∀ ω F G, B ω F G = B ω G F) ∧
      (∀ (g : RigidMotion) ω F G, B (CoadjointAction g ω) F G = B ω F G) ∧
      DegenerateWRTKineticEnergy B ∧ ProducesControllableNegativeFeedback kappa B ∧
      SaturatesTetherQuadratic kappa B ∧ Polarizes B ∧ Polarizes (TetherKernel kappa)) ↔
    TetherKernel kappa = 0 := by
  constructor
  · rintro ⟨_, _, _, _, _, _, _, hP⟩
    exact polarizes_tetherKernel_iff.mp hP
  · intro h
    refine ⟨TetherKernel kappa, tetherKernel_symm, fun g ω F G => by simp [h],
      fun F ω => by simp [h], fun F ω => le_of_eq (tetherKernel_quadratic_form F ω),
      fun F ω => rfl, polarizes_tetherKernel_iff.mpr h, polarizes_tetherKernel_iff.mpr h⟩

/-- **Proposition prop:pol-zero.** `𝒯_κ` satisfies (Pol) if and only if `𝒯_κ = 0`, and the (P₁)(a)
class is nonempty if and only if `𝒯_κ = 0`. -/
public theorem p1_class_and_polarization :
    (Polarizes (TetherKernel kappa) ↔ TetherKernel kappa = 0) ∧
    ((∃ B : CoadjointOrbit → Functional → Functional → ℝ,
      (∀ ω F G, B ω F G = B ω G F) ∧ InvariantUnderCoadjointAction B ∧
      DegenerateWRTKineticEnergy B ∧ ProducesControllableNegativeFeedback kappa B ∧
      SaturatesTetherQuadratic kappa B ∧ Polarizes B ∧ Polarizes (TetherKernel kappa)) ↔
    TetherKernel kappa = 0) :=
  ⟨polarizes_tetherKernel_iff, p1_class_nonempty_iff_tetherKernel_eq_zero⟩

end FrohmanianSymplecticTether.P1ClassEmptiness

#print axioms FrohmanianTether.polarizes_tetherKernel_iff
#print axioms FrohmanianSymplecticTether.P1ClassEmptiness.p1_class_nonempty_iff_tetherKernel_eq_zero
#print axioms FrohmanianSymplecticTether.P1ClassEmptiness.p1_class_plain_invariant_nonempty_iff
#print axioms FrohmanianSymplecticTether.P1ClassEmptiness.p1_class_and_polarization
