/-
Copyright (c) 2026 Benjamin Stanley Frohman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Benjamin Stanley Frohman
-/

module

public import FrohmanianSymplecticTether.NS_Equations
public import FrohmanianSymplecticTether.ArnoldGeometric

/-!
# Casimir-coupled kernel `𝒦_FT`

The paper's abstract and its section "Construction and Non-Degenerate Casimir Coupling" use the
pointwise projection `P_{δC}^⊥` onto the plane orthogonal to the helicity Casimir gradient
`δC(ω) = ω`, and the kernel

  `𝒦_FT(v, w; ω) = ∫ ‖ω(x)‖² ⟨P_{δC}^⊥ v(x), P_{δC}^⊥ w(x)⟩ dx`.

This module defines exactly these objects on Lean's `T3` (that is `ℝ³` with Lebesgue measure,
not the torus) and proves the facts the paper states about them:

* `casimirPerp_idem`, `casimirPerp_inner_comm`, `casimirPerp_of_parallel`:
  `P_{δC}^⊥` is idempotent, self-adjoint pointwise, and annihilates every field parallel to `ω`;
* `casimirDensity_nonpos`, `casimirKernel_diag_neg_nonpos`: diagonal non-positivity;
* `casimir_bracket_of_parallel`: Casimir invariance at the level of variational fields;
* `casimirDensity_neg`, `casimirKernel_diag_neg_of_defect_pos`: strict negativity.

This is a different object from `TetherKernel` (which uses the `L²` projector `Π_{u_ω}` off the
velocity) and from `casimirTetherKernel` (a two-point expression).
-/

open InnerProductSpace MeasureTheory
open NavierStokes3D ArnoldGeometric

namespace FrohmanianSymplecticTether.CasimirCoupling

/-- `P_{δC}^⊥ v (x) = v(x) - (⟨v(x), ω(x)⟩ / ‖ω(x)‖²) ω(x)`, and `v(x)` where `ω(x) = 0`. -/
@[expose] public noncomputable def casimirPerp (ω : VorticityField) (v : VelocityField) :
    VelocityField :=
  fun x => if ω x = 0 then v x else v x - (inner ℝ (v x) (ω x) / ‖ω x‖ ^ 2) • ω x

/-- `𝒦_FT(v, w; ω) = ∫ ‖ω(x)‖² ⟨P_{δC}^⊥ v(x), P_{δC}^⊥ w(x)⟩ dx`. -/
@[expose] public noncomputable def casimirKernel (ω : VorticityField) (v w : VelocityField) : ℝ :=
  ∫ x, ‖ω x‖ ^ 2 * inner ℝ (casimirPerp ω v x) (casimirPerp ω w x) ∂NavierStokes3D.volume

/-- `d_FT(κ, ω, v, x) = -κ ‖ω(x)‖² ‖P_{δC}^⊥ v(x)‖²`. -/
@[expose] public noncomputable def casimirDensity (κ : ℝ) (ω : VorticityField) (v : VelocityField)
    (x : T3) : ℝ :=
  -κ * ‖ω x‖ ^ 2 * ‖casimirPerp ω v x‖ ^ 2

/-- `ω_KKS(ω)(v, w) = ∫ ⟨ω(x), v(x) × w(x)⟩ dx`. -/
@[expose] public noncomputable def kksForm (ω : VorticityField) (v w : VelocityField) : ℝ :=
  ∫ x, pairing (ω x) (cross (v x) (w x)) ∂NavierStokes3D.volume

/-- `⟨P_{δC}^⊥ v(x), ω(x)⟩ = 0`. -/
public theorem casimirPerp_inner_omega (ω : VorticityField) (v : VelocityField) (x : T3) :
    inner ℝ (casimirPerp ω v x) (ω x) = 0 := by
  unfold casimirPerp
  by_cases h : ω x = 0
  · simp [h]
  · have hn : ‖ω x‖ ^ 2 ≠ 0 := pow_ne_zero 2 (norm_ne_zero_iff.mpr h)
    simp only [h, if_false, inner_sub_left, real_inner_smul_left, real_inner_self_eq_norm_sq]
    field_simp
    ring

/-- `P_{δC}^⊥` is idempotent. -/
public theorem casimirPerp_idem (ω : VorticityField) (v : VelocityField) :
    casimirPerp ω (casimirPerp ω v) = casimirPerp ω v := by
  funext x
  have h0 := casimirPerp_inner_omega ω v x
  by_cases h : ω x = 0
  · simp [casimirPerp, h]
  · show (if ω x = 0 then casimirPerp ω v x else
        casimirPerp ω v x - (inner ℝ (casimirPerp ω v x) (ω x) / ‖ω x‖ ^ 2) • ω x) =
        casimirPerp ω v x
    rw [if_neg h, h0, zero_div, zero_smul, sub_zero]

/-- `P_{δC}^⊥` is self-adjoint pointwise: `⟨P v(x), w(x)⟩ = ⟨v(x), P w(x)⟩`. -/
public theorem casimirPerp_inner_comm (ω : VorticityField) (v w : VelocityField) (x : T3) :
    inner ℝ (casimirPerp ω v x) (w x) = inner ℝ (v x) (casimirPerp ω w x) := by
  unfold casimirPerp
  by_cases h : ω x = 0
  · simp [h]
  · simp only [h, if_false, inner_sub_left, inner_sub_right, real_inner_smul_left,
      real_inner_smul_right]
    rw [real_inner_comm (ω x) (w x)]
    ring

/-- `P_{δC}^⊥` annihilates every field parallel to `ω`: if `c(x) = λ(x) ω(x)` then `P c = 0`. -/
public theorem casimirPerp_of_parallel (ω : VorticityField) (c : VelocityField) (lam : T3 → ℝ)
    (hc : ∀ x, c x = lam x • ω x) : casimirPerp ω c = 0 := by
  funext x
  unfold casimirPerp
  by_cases h : ω x = 0
  · simp [h, hc x]
  · have hn : ‖ω x‖ ^ 2 ≠ 0 := pow_ne_zero 2 (norm_ne_zero_iff.mpr h)
    simp only [h, if_false, hc x, real_inner_smul_left, real_inner_self_eq_norm_sq]
    rw [mul_div_assoc, div_self hn, mul_one, sub_self]
    rfl

/-- Diagonal of `𝒦_FT`: `𝒦_FT(v, v; ω) = ∫ ‖ω(x)‖² ‖P_{δC}^⊥ v(x)‖² dx`. -/
public theorem casimirKernel_diag (ω : VorticityField) (v : VelocityField) :
    casimirKernel ω v v =
      ∫ x, ‖ω x‖ ^ 2 * ‖casimirPerp ω v x‖ ^ 2 ∂NavierStokes3D.volume := by
  unfold casimirKernel
  congr 1
  funext x
  rw [real_inner_self_eq_norm_sq]

/-- Pointwise non-positivity: `d_FT(κ, ω, v, x) ≤ 0` for `κ > 0`. -/
public theorem casimirDensity_nonpos {κ : ℝ} (hκ : 0 < κ) (ω : VorticityField)
    (v : VelocityField) (x : T3) : casimirDensity κ ω v x ≤ 0 := by
  unfold casimirDensity
  have : 0 ≤ κ * ‖ω x‖ ^ 2 * ‖casimirPerp ω v x‖ ^ 2 := by positivity
  linarith

/-- Diagonal non-positivity: `-κ 𝒦_FT(v, v; ω) ≤ 0` for `κ > 0`. -/
public theorem casimirKernel_diag_neg_nonpos {κ : ℝ} (hκ : 0 < κ) (ω : VorticityField)
    (v : VelocityField) : -κ * casimirKernel ω v v ≤ 0 := by
  rw [casimirKernel_diag]
  have : 0 ≤ ∫ x, ‖ω x‖ ^ 2 * ‖casimirPerp ω v x‖ ^ 2 ∂NavierStokes3D.volume :=
    integral_nonneg fun x => by positivity
  nlinarith

/-- Casimir invariance at the level of variational fields: if `c(x) = λ(x) ω(x)`, then
`ω_KKS(ω)(v, c) - κ 𝒦_FT(v, c; ω) = ω_KKS(ω)(v, c)` and `ω_KKS(ω)(v, c) = 0`. -/
public theorem casimir_bracket_of_parallel (κ : ℝ) (ω : VorticityField) (v c : VelocityField)
    (lam : T3 → ℝ) (hc : ∀ x, c x = lam x • ω x) :
    kksForm ω v c - κ * casimirKernel ω v c = kksForm ω v c ∧ kksForm ω v c = 0 := by
  have hK : casimirKernel ω v c = 0 := by
    unfold casimirKernel
    rw [casimirPerp_of_parallel ω c lam hc]
    simp
  have hB : kksForm ω v c = 0 := by
    unfold kksForm
    have : (fun x => pairing (ω x) (cross (v x) (c x))) = fun _ => (0 : ℝ) := by
      funext x
      rw [hc x, cross_smul_right]
      unfold pairing
      rw [real_inner_smul_right]
      have h0 := pairing_cross_self_right (v x) (ω x)
      unfold pairing at h0
      rw [h0, mul_zero]
    rw [this, integral_zero]
  exact ⟨by rw [hK, mul_zero, sub_zero], hB⟩

/-- Strict pointwise negativity: if `κ > 0`, `ω(x) ≠ 0` and `P_{δC}^⊥ v(x) ≠ 0`, then
`d_FT(κ, ω, v, x) < 0`. -/
public theorem casimirDensity_neg {κ : ℝ} (hκ : 0 < κ) (ω : VorticityField) (v : VelocityField)
    (x : T3) (hω : ω x ≠ 0) (hP : casimirPerp ω v x ≠ 0) : casimirDensity κ ω v x < 0 := by
  unfold casimirDensity
  have h1 : 0 < ‖ω x‖ ^ 2 := pow_pos (norm_pos_iff.mpr hω) 2
  have h2 : 0 < ‖casimirPerp ω v x‖ ^ 2 := pow_pos (norm_pos_iff.mpr hP) 2
  have : 0 < κ * ‖ω x‖ ^ 2 * ‖casimirPerp ω v x‖ ^ 2 := by positivity
  linarith

/-- Strict integrated negativity: if `κ > 0` and the integrated orthogonal Casimir defect
`∫ ‖ω(x)‖² ‖P_{δC}^⊥ v(x)‖² dx` is positive, then `-κ 𝒦_FT(v, v; ω) < 0`. -/
public theorem casimirKernel_diag_neg_of_defect_pos {κ : ℝ} (hκ : 0 < κ) (ω : VorticityField)
    (v : VelocityField)
    (hdef : 0 < ∫ x, ‖ω x‖ ^ 2 * ‖casimirPerp ω v x‖ ^ 2 ∂NavierStokes3D.volume) :
    -κ * casimirKernel ω v v < 0 := by
  rw [casimirKernel_diag]
  nlinarith

end FrohmanianSymplecticTether.CasimirCoupling
