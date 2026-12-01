/-
Copyright (c) 2026 Benjamin Stanley Frohman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Benjamin Stanley Frohman
-/

module

public import FrohmanianSymplecticTether.FinalProductTheorem
public import FrohmanianSymplecticTether.CasimirCoupling
public import FrohmanianSymplecticTether.AnalyticPipeline

/-!
# Paper statements outside the Master Product Theorem

One theorem per theorem-like environment of the paper that is not the Master Product Theorem:

* `casimir_nondegeneracy`: Theorem "Casimir non-degeneracy of `𝒦_FT`" (items 1-4);
* `polarization_from_diagonal_agreement`: Theorem "Polarization from diagonal agreement";
* `FinalProductTheorem.p1_hypothesis_class_nonempty_iff`: the Proposition (already a single theorem);
* `AnalyticPipeline.youngs_absorption_elimination`: Theorem "Young absorption step" (already a single
  theorem).

Each statement is assembled from theorems proved elsewhere in the library. The Truth Gate lock
`FrohmanianSymplecticTether/SemanticsRest.lean` transcribes the paper's English independently and
proves the correspondence.
-/

open InnerProductSpace MeasureTheory
open NavierStokes3D ArnoldGeometric ForMathlib FrohmanianTether
open FrohmanianSymplecticTether.CasimirCoupling

namespace FrohmanianSymplecticTether.PaperStatements

/-- Theorem "Casimir non-degeneracy of `𝒦_FT`", items 1-4, for `κ > 0`. -/
public theorem casimir_nondegeneracy {κ : ℝ} (hκ : 0 < κ) :
    (∀ (ω : VorticityField) (v : VelocityField), casimirPerp ω (casimirPerp ω v) = casimirPerp ω v) ∧
    (∀ (ω : VorticityField) (v w : VelocityField) (x : T3),
      inner ℝ (casimirPerp ω v x) (w x) = inner ℝ (v x) (casimirPerp ω w x)) ∧
    (∀ (ω : VorticityField) (c : VelocityField) (lam : T3 → ℝ),
      (∀ x, c x = lam x • ω x) → casimirPerp ω c = 0) ∧
    (∀ (ω : VorticityField) (v : VelocityField) (x : T3), casimirDensity κ ω v x ≤ 0) ∧
    (∀ (ω : VorticityField) (v : VelocityField), -κ * casimirKernel ω v v ≤ 0) ∧
    (∀ (ω : VorticityField) (v c : VelocityField) (lam : T3 → ℝ), (∀ x, c x = lam x • ω x) →
      kksForm ω v c - κ * casimirKernel ω v c = kksForm ω v c ∧ kksForm ω v c = 0) ∧
    (∀ (ω : VorticityField) (v : VelocityField) (x : T3),
      ω x ≠ 0 → casimirPerp ω v x ≠ 0 → casimirDensity κ ω v x < 0) ∧
    (∀ (ω : VorticityField) (v : VelocityField),
      0 < (∫ x, ‖ω x‖ ^ 2 * ‖casimirPerp ω v x‖ ^ 2 ∂NavierStokes3D.volume) →
      -κ * casimirKernel ω v v < 0) :=
  ⟨casimirPerp_idem, casimirPerp_inner_comm, casimirPerp_of_parallel,
    casimirDensity_nonpos hκ, casimirKernel_diag_neg_nonpos hκ,
    fun ω v c lam hc => casimir_bracket_of_parallel κ ω v c lam hc,
    fun ω v x hω hP => casimirDensity_neg hκ ω v x hω hP,
    fun ω v hdef => casimirKernel_diag_neg_of_defect_pos hκ ω v hdef⟩

/-- Theorem "Polarization from diagonal agreement": polarization from diagonal agreement, the
nonemptiness criterion for the hypothesis class of (P1)(a), and uniqueness of a form given by the
canonical kernel density. -/
public theorem polarization_from_diagonal_agreement {kappa : ℝ} :
    (∀ B : CoadjointOrbit → Functional → Functional → ℝ,
      SaturatesTetherQuadratic kappa B → Polarizes B → Polarizes (TetherKernel kappa) →
      ∀ (ω : CoadjointOrbit) (F G : Functional), B ω F G = TetherKernel kappa ω F G) ∧
    ((∃ B : CoadjointOrbit → Functional → Functional → ℝ,
      (∀ ω F G, B ω F G = B ω G F) ∧ InvariantUnderCoadjointAction B ∧
      DegenerateWRTKineticEnergy B ∧ ProducesControllableNegativeFeedback kappa B ∧
      SaturatesTetherQuadratic kappa B ∧ Polarizes B ∧ Polarizes (TetherKernel kappa)) ↔
      DegenerateWRTKineticEnergy (TetherKernel kappa) ∧ Polarizes (TetherKernel kappa)) ∧
    (∀ (B : CoadjointOrbit → Functional → Functional → ℝ) (α : CoadjointOrbit → T3 → ℝ),
      HasTetherKernelDensity B α → (∀ ω x, α ω x = canonicalTetherDensity kappa ω x) →
      ∀ (ω : CoadjointOrbit) (F G : Functional), B ω F G = TetherKernel kappa ω F G) :=
  ⟨fun B => uniqueness_of_tether_by_polarization B,
    FinalProductTheorem.p1_hypothesis_class_nonempty_iff,
    fun B α => uniqueness_of_kernel_density B α⟩

end FrohmanianSymplecticTether.PaperStatements
