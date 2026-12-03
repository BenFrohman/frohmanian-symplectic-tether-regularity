/-
Copyright (c) 2026 Benjamin Stanley Frohman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Benjamin Stanley Frohman
-/

module

public import FrohmanianSymplecticTether.Uniqueness
public import Mathlib.Analysis.Calculus.Deriv.Abs

/-!
# TetherPolarization

`polarizes_tetherKernel_iff`: `𝒯_κ` satisfies (Pol) if and only if `𝒯_κ = 0`.

At an orbit point `ω`, the functional `N(η) = |η(0)₁ - ω(0)₁|` has no Gâteaux representative:
along the constant orbit point `e₁` it is `t ↦ |t|`, not differentiable at `0`. For `k = 1` or
`k = 2` neither `k N` nor `H - k N` has a Gâteaux representative at `ω`, so both have
`δ = 0` there, and (Pol) for the splitting `H = k N + (H - k N)` gives `𝒯_κ(ω, H, H) = 0`.
(Pol) once more gives `𝒯_κ(ω, F, G) = 0`.
-/

open InnerProductSpace MeasureTheory
open scoped InnerProductSpace BigOperators
open NavierStokes3D ArnoldGeometric ForMathlib

namespace FrohmanianTether

variable {kappa : ℝ}

/-- `𝒯_κ(ω, F, G) = 0` when `δF(ω) = 0`. -/
public theorem tetherKernel_eq_zero_of_left {ω : CoadjointOrbit} {F : Functional}
    (h : FunctionalDerivative F ω = 0) (G : Functional) : TetherKernel kappa ω F G = 0 := by
  unfold TetherKernel
  rw [h, Pi_u_zero]
  simp

/-- The constant orbit point `e₁`. -/
public noncomputable def constE1 : CoadjointOrbit :=
  ⟨fun _ => EuclideanSpace.single (0 : Fin 3) (1 : ℝ), fun x => by
    unfold div
    simp, fun _ _ => differentiableAt_const _⟩

/-- A functional that is not differentiable along `ω + t e₁` at `t = 0` has no Gâteaux
representative at `ω`. -/
public theorem not_exists_rep_of_line {ω : CoadjointOrbit} (F : Functional)
    (hF : ¬ DifferentiableAt ℝ (fun t : ℝ =>
      F ⟨fun x => ω.val x + t • constE1.val x,
        fun x => orbit_add_smul_div_free ω constE1 t ω.differentiable constE1.differentiable x,
        orbit_add_smul_differentiable ω constE1 t ω.differentiable constE1.differentiable⟩) 0) :
    ¬ ∃ d, IsGateauxRepresentative F ω d := by
  rintro ⟨d, hd⟩
  exact hF (hd constE1 ω.differentiable constE1.differentiable).differentiableAt

/-- `k |t|` is not differentiable at `0` for `k ≠ 0`. -/
public theorem not_differentiableAt_const_mul_abs {k : ℝ} (hk : k ≠ 0) :
    ¬ DifferentiableAt ℝ (fun t : ℝ => k * |t|) 0 := by
  intro h
  apply not_differentiableAt_abs_zero
  have : (abs : ℝ → ℝ) = fun t => k⁻¹ * (k * |t|) := by
    funext t; field_simp
  rw [this]
  exact h.const_mul _

/-- (Pol) for `𝒯_κ` forces `𝒯_κ(ω, H, H) = 0`. -/
public theorem tetherKernel_diag_eq_zero_of_polarizes (hP : Polarizes (TetherKernel kappa))
    (ω : CoadjointOrbit) (H : Functional) : TetherKernel kappa ω H H = 0 := by
  let N : Functional := fun η => |η.val 0 0 - ω.val 0 0|
  let line : ℝ → CoadjointOrbit := fun t =>
    ⟨fun x => ω.val x + t • constE1.val x,
      fun x => orbit_add_smul_div_free ω constE1 t ω.differentiable constE1.differentiable x,
      orbit_add_smul_differentiable ω constE1 t ω.differentiable constE1.differentiable⟩
  have hN : ∀ t, N (line t) = |t| := by
    intro t
    simp [N, line, constE1]
  let h : ℝ → ℝ := fun t => H (line t)
  have hk : ∃ k : ℝ, k ≠ 0 ∧ ¬ DifferentiableAt ℝ (fun t => h t - k * |t|) 0 := by
    by_contra hcon
    push Not at hcon
    have h1 := hcon 1 one_ne_zero
    have h2 := hcon 2 two_ne_zero
    apply not_differentiableAt_abs_zero
    have : (abs : ℝ → ℝ) = fun t => (h t - 1 * |t|) - (h t - 2 * |t|) := by
      funext t; ring
    rw [this]
    exact h1.sub h2
  obtain ⟨k, hk0, hkd⟩ := hk
  let F : Functional := fun η => k * N η
  let G : Functional := fun η => H η - k * N η
  have hF0 : FunctionalDerivative F ω = 0 := by
    apply FunctionalDerivative_eq_zero_of_not
    apply not_exists_rep_of_line F
    have : (fun t : ℝ => F (line t)) = fun t => k * |t| := by
      funext t; simp only [F, hN]
    exact this ▸ not_differentiableAt_const_mul_abs hk0
  have hG0 : FunctionalDerivative G ω = 0 := by
    apply FunctionalDerivative_eq_zero_of_not
    apply not_exists_rep_of_line G
    have : (fun t : ℝ => G (line t)) = fun t => h t - k * |t| := by
      funext t; simp only [G, h, hN]
    exact this ▸ hkd
  have hsum : (fun η => F η + G η) = H := by
    funext η; simp only [F, G]; ring
  have hpol := hP ω F G
  rw [hsum, tetherKernel_eq_zero_of_left hF0, tetherKernel_eq_zero_of_left hF0,
    tetherKernel_eq_zero_of_left hG0] at hpol
  linarith

/-- **`𝒯_κ` satisfies (Pol) if and only if `𝒯_κ = 0`.** -/
public theorem polarizes_tetherKernel_iff :
    Polarizes (TetherKernel kappa) ↔ TetherKernel kappa = 0 := by
  constructor
  · intro hP
    funext ω F G
    have h := hP ω F G
    rw [tetherKernel_diag_eq_zero_of_polarizes hP, tetherKernel_diag_eq_zero_of_polarizes hP,
      tetherKernel_diag_eq_zero_of_polarizes hP] at h
    simp only [Pi.zero_apply]
    linarith
  · intro h ω F G
    simp [h]

/-- If `𝒯_κ` satisfies (Pol), it satisfies (C1), (C2) and is symmetric: it is `0`. -/
public theorem tetherKernel_C1_of_polarizes (hP : Polarizes (TetherKernel kappa)) :
    InvariantUnderCoadjointAction (TetherKernel kappa) := by
  intro g F G ω
  simp [polarizes_tetherKernel_iff.mp hP]

end FrohmanianTether
