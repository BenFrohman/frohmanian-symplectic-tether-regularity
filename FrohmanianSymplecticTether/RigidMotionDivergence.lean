/-
Copyright (c) 2026 Benjamin Stanley Frohman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Benjamin Stanley Frohman
-/

module

public import FrohmanianSymplecticTether.ArnoldGeometric
public import Mathlib.Analysis.Calculus.Deriv.Abs

/-!
# RigidMotionDivergence

Why `CoadjointOrbit` asks for differentiable coordinates. Without it (only `div ω = 0` at every
point), a rotation of `ℝ³` would not map orbit points to orbit points: `div` is `∑ᵢ (fderiv ℝ ωᵢ x) eᵢ` and `fderiv` is `0` at a point
where `ωᵢ` is not differentiable. The field `ω₀(x) = (x₂ + |x₃|, |x₃|, 0)` (coordinates
`x 1`, `x 2`) satisfies `div ω₀ = 0` everywhere, but its rotation by `π/4` about the `x₃`-axis,
`x ↦ R ω₀(R⁻¹ x)`, has divergence `-1/2` at the origin. With differentiable coordinates,
`div (g·ω) = 0` holds (`ArnoldGeometric.div_rigidVal`), and `(g·ω)(x) = R ω(R⁻¹(x - a))` is the
action `CoadjointAction`.
-/

namespace FrohmanianSymplecticTether.RigidMotionDivergence

open NavierStokes3D ArnoldGeometric

/-- If `f` is constant along the line `t ↦ x + t • v`, then `(fderiv ℝ f x) v = 0`
(also when `f` is not differentiable at `x`, where `fderiv` is `0`). -/
public theorem fderiv_apply_eq_zero_of_line_const {f : T3 → ℝ} {x v : T3}
    (h : ∀ t : ℝ, f (x + t • v) = f x) : fderiv ℝ f x v = 0 := by
  by_cases hd : DifferentiableAt ℝ f x
  · have hl : HasDerivAt (fun t : ℝ => x + t • v) v 0 := by
      simpa using ((hasDerivAt_id (0 : ℝ)).smul_const v).const_add x
    have h1 : HasDerivAt (fun t : ℝ => f (x + t • v)) (fderiv ℝ f x v) 0 :=
      HasFDerivAt.comp_hasDerivAt_of_eq (0 : ℝ) hd.hasFDerivAt hl (by simp)
    have h2 : HasDerivAt (fun t : ℝ => f (x + t • v)) 0 0 := by
      have hc : (fun t : ℝ => f (x + t • v)) = fun _ => f x := funext h
      rw [hc]
      exact hasDerivAt_const _ _
    exact h1.unique h2
  · simp [fderiv_zero_of_not_differentiableAt hd]

/-- `ω₀(x) = (x₂ + |x₃|, |x₃|, 0)`. -/
public noncomputable def omega0 (x : T3) : EuclideanSpace ℝ (Fin 3) :=
  WithLp.toLp 2 ![x 1 + |x 2|, |x 2|, 0]

/-- `div ω₀ = 0` at every point: `ω₀ᵢ` does not depend on `xᵢ`. -/
public theorem div_omega0 (x : T3) : div omega0 x = 0 := by
  unfold div
  rw [Fin.sum_univ_three]
  have h0 : fderiv ℝ (fun y => omega0 y 0) x (EuclideanSpace.single 0 1) = 0 :=
    fderiv_apply_eq_zero_of_line_const (fun t => by simp [omega0, PiLp.single_apply])
  have h1 : fderiv ℝ (fun y => omega0 y 1) x (EuclideanSpace.single 1 1) = 0 :=
    fderiv_apply_eq_zero_of_line_const (fun t => by simp [omega0, PiLp.single_apply])
  have h2 : fderiv ℝ (fun y => omega0 y 2) x (EuclideanSpace.single 2 1) = 0 :=
    fderiv_apply_eq_zero_of_line_const (fun t => by simp [omega0])
  rw [h0, h1, h2]
  norm_num

/-- `cos (π/4) = sin (π/4) = √2/2`. -/
public noncomputable def c45 : ℝ := Real.sqrt 2 / 2

public theorem c45_mul_self : c45 * c45 = 1 / 2 := by
  unfold c45
  have h := Real.mul_self_sqrt (show (0 : ℝ) ≤ 2 by norm_num)
  linear_combination h / 4

public theorem c45_sq : c45 ^ 2 = 1 / 2 := by
  rw [sq]; exact c45_mul_self

public theorem c45_pos : 0 < c45 := by
  unfold c45
  have := Real.sqrt_pos.mpr (show (0 : ℝ) < 2 by norm_num)
  positivity

/-- The rotation `R` by `π/4` about the `x₃`-axis. -/
public noncomputable def rot (v : EuclideanSpace ℝ (Fin 3)) : EuclideanSpace ℝ (Fin 3) :=
  WithLp.toLp 2 ![c45 * v 0 - c45 * v 1, c45 * v 0 + c45 * v 1, v 2]

/-- Its inverse `R⁻¹`, the rotation by `-π/4` about the `x₃`-axis. -/
public noncomputable def rotInv (v : EuclideanSpace ℝ (Fin 3)) : EuclideanSpace ℝ (Fin 3) :=
  WithLp.toLp 2 ![c45 * v 0 + c45 * v 1, -(c45 * v 0) + c45 * v 1, v 2]

public theorem rot_rotInv (v : EuclideanSpace ℝ (Fin 3)) : rot (rotInv v) = v := by
  ext i
  fin_cases i <;> simp [rot, rotInv] <;>
    first
    | ring1
    | (ring_nf; rw [c45_sq]; ring1)
    | linear_combination (2 * v 0) * c45_mul_self
    | linear_combination (2 * v 1) * c45_mul_self
    | linear_combination (2 * (v 1 - v 0)) * c45_mul_self
    | linear_combination (2 * (v 0 - v 1)) * c45_mul_self
    | linear_combination (2 * (v 0 + v 1)) * c45_mul_self

public theorem rotInv_rot (v : EuclideanSpace ℝ (Fin 3)) : rotInv (rot v) = v := by
  ext i
  fin_cases i <;> simp [rot, rotInv] <;>
    first
    | ring1
    | (ring_nf; rw [c45_sq]; ring1)
    | linear_combination (2 * v 0) * c45_mul_self
    | linear_combination (2 * v 1) * c45_mul_self
    | linear_combination (2 * (v 1 - v 0)) * c45_mul_self
    | linear_combination (2 * (v 0 - v 1)) * c45_mul_self
    | linear_combination (2 * (v 0 + v 1)) * c45_mul_self

/-- `R` preserves the Euclidean norm. -/
public theorem norm_rot (v : EuclideanSpace ℝ (Fin 3)) : ‖rot v‖ = ‖v‖ := by
  rw [EuclideanSpace.norm_eq, EuclideanSpace.norm_eq]
  congr 1
  simp only [rot, Fin.sum_univ_three, PiLp.toLp_apply, Real.norm_eq_abs, sq_abs]
  simp
  linear_combination (2 * (v 0 ^ 2 + v 1 ^ 2)) * c45_mul_self

/-- The rotated field `x ↦ R ω₀(R⁻¹ x)`. -/
public noncomputable def omegaRot (x : T3) : EuclideanSpace ℝ (Fin 3) :=
  rot (omega0 (rotInv x))

/-- **A rotation does not preserve `CoadjointOrbit`.** `div ω₀ = 0` everywhere, and the
rotated field `x ↦ R ω₀(R⁻¹ x)` has divergence `-1/2` at the origin. -/
public theorem div_omegaRot_zero : div omegaRot 0 = -1 / 2 := by
  unfold div
  rw [Fin.sum_univ_three]
  -- component 0 is the linear map y ↦ c (-(c y₀) + c y₁)
  have hfun0 : (fun y => omegaRot y 0) =
      ⇑(c45 • (-(c45) • EuclideanSpace.proj (0 : Fin 3) + c45 • EuclideanSpace.proj (1 : Fin 3)) :
        EuclideanSpace ℝ (Fin 3) →L[ℝ] ℝ) := by
    funext y
    simp [omegaRot, rot, rotInv, omega0]
    ring
  have h0 : fderiv ℝ (fun y => omegaRot y 0) 0 (EuclideanSpace.single 0 1) = -1 / 2 := by
    rw [hfun0, ContinuousLinearMap.fderiv]
    simp
    linear_combination -c45_mul_self
  -- component 1 is not differentiable at the origin
  have hnd : ¬ DifferentiableAt ℝ (fun y => omegaRot y 1) 0 := by
    intro hd
    have hline : DifferentiableAt ℝ (fun t : ℝ => t • EuclideanSpace.single (2 : Fin 3) (1 : ℝ)) 0 :=
      differentiableAt_id.smul_const _
    have hg : DifferentiableAt ℝ
        (fun t : ℝ => omegaRot (t • EuclideanSpace.single (2 : Fin 3) (1 : ℝ)) 1) 0 :=
      by
        have hd' : DifferentiableAt ℝ (fun y => omegaRot y 1)
            ((0 : ℝ) • EuclideanSpace.single (2 : Fin 3) (1 : ℝ)) := by simpa using hd
        exact hd'.comp (0 : ℝ) hline
    have hform : (fun t : ℝ => omegaRot (t • EuclideanSpace.single (2 : Fin 3) (1 : ℝ)) 1) =
        fun t => (2 * c45) * |t| := by
      funext t
      simp [omegaRot, rot, rotInv, omega0]
      ring
    rw [hform] at hg
    have habs : (fun t : ℝ => |t|) = fun t => (1 / (2 * c45)) * ((2 * c45) * |t|) := by
      funext t
      field_simp [c45_pos.ne']
    have : DifferentiableAt ℝ (fun t : ℝ => |t|) 0 := by
      rw [habs]
      exact hg.const_mul _
    exact not_differentiableAt_abs_zero this
  have h1 : fderiv ℝ (fun y => omegaRot y 1) 0 (EuclideanSpace.single 1 1) = 0 := by
    simp [fderiv_zero_of_not_differentiableAt hnd]
  have h2 : fderiv ℝ (fun y => omegaRot y 2) 0 (EuclideanSpace.single 2 1) = 0 :=
    fderiv_apply_eq_zero_of_line_const (fun t => by simp [omegaRot, rot, omega0])
  rw [h0, h1, h2]
  norm_num

/-- `ω₀` is divergence-free everywhere, but `x ↦ R ω₀(R⁻¹ x)` is not. -/
public theorem rotation_not_div_free :
    (∀ x, div omega0 x = 0) ∧ ¬ (∀ x, div (fun x => rot (omega0 (rotInv x))) x = 0) := by
  refine ⟨div_omega0, fun h => ?_⟩
  have := h 0
  have h' : div omegaRot 0 = 0 := this
  rw [div_omegaRot_zero] at h'
  norm_num at h'

end FrohmanianSymplecticTether.RigidMotionDivergence
