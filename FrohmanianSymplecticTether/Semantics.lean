/-
Copyright (c) 2026 Benjamin Stanley Frohman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Benjamin Stanley Frohman
-/

import FrohmanianSymplecticTether.FinalProductTheorem

/-!
# Truth Gate: semantics lock (see `TRUTH_GATE.md`)

PAPER_PATH: paper/Frohmanian_Symplectic_Tether_Uniqueness_and_Global_Regularity_2026.tex
PAPER_SECTION: Section 1 "Introduction and Single-Sentence Final Product Form", Theorem "Master Product Theorem", all four conjuncts (P1)-(P4)
PAPER_SHA256: 5edeafdc257f42234df4dfa3507317a68bcdb8aa49214e52d52c68ce8ff9c950

Locked paper claim, quoted verbatim:

PAPER_QUOTE_BEGIN
\begin{theorem}[Master Product Theorem: \texttt{frohmanian\_metriplectic\_system\_canonical\_uniqueness\_and\_global\_regularity\_product\_theorem}]
Fix $\kappa>0$. Points $x$ range over Lean's \texttt{T3}, which is $\mathbb{R}^3$ with Lebesgue measure; all integrals are over \texttt{T3}. An orbit point $\omega$ is a field $\omega:\texttt{T3}\to\mathbb{R}^3$ whose coordinates are differentiable at every point, with $\operatorname{div}\omega=0$ everywhere (\texttt{CoadjointOrbit}); a functional is a map $F$ from orbit points to $\mathbb{R}$, and $F+G$ is the pointwise sum. Write $\delta F(\omega)$ for \texttt{FunctionalDerivative}~$F$~$\omega$, $u_\omega$ for \texttt{velocity\_from\_vorticity}~$\omega$, $\Pi_u v=v-\bigl(\int\langle v,u\rangle\big/\int\|u\|^2\bigr)u$ for \texttt{Pi\_u}, $H$ for \texttt{KineticEnergyHamiltonian}, and $\{F,G\}(\omega)$ for \texttt{ClassicalBracket}~$F$~$G$~$\omega$. A rigid motion $g=(R,a)$ is a pair of $R\in SO(3)$, a linear isometry of $\mathbb{R}^3$ with $\det R=1$, and $a\in\mathbb{R}^3$; $g\cdot\omega$ is the orbit point $(g\cdot\omega)(x)=R\,\omega(R^{-1}(x-a))$ (\texttt{CoadjointAction}~$g$~$\omega$), and $g_*F$ is the functional $(g_*F)(\eta)=F(g^{-1}\cdot\eta)$, where $(g^{-1}\cdot\eta)(x)=R^{-1}\eta(Rx+a)$. Write
\[
\mathcal{T}_\kappa(\omega,F,G)=-\kappa\int\|\omega(x)\|^2\,\bigl\langle\Pi_{u_\omega}\delta F(\omega)(x),\,\Pi_{u_\omega}\delta G(\omega)(x)\bigr\rangle\,dx
\]
for \texttt{TetherKernel}~$\kappa$. For a map $B$ sending an orbit point and two functionals to a real number, consider the conditions: (Sym) $B(\omega,F,G)=B(\omega,G,F)$; (C1) $B(g\cdot\omega,g_*F,g_*G)=B(\omega,F,G)$ for every rigid motion $g$; (C2) $B(\omega,F,H)=0$; (C3) $B(\omega,F,F)\le-\kappa\int\|\omega(x)\|^2\|\Pi_{u_\omega}\delta F(\omega)(x)\|^2\,dx$; (Sat) $B(\omega,F,F)=\mathcal{T}_\kappa(\omega,F,F)$; (Pol) $2B(\omega,F,G)=B(\omega,F+G,F+G)-B(\omega,F,F)-B(\omega,G,G)$; each for all $\omega,F,G$. Then the following hold.

\textbf{(P$_1$)} (a) If $B$ satisfies (Sym), (C1), (C2), (C3), (Sat) and (Pol), and $\mathcal{T}_\kappa$ satisfies (Pol), then $B(\omega,F,G)=\mathcal{T}_\kappa(\omega,F,G)$ for all $\omega,F,G$. (b) If $B$ satisfies (Sat) and (Pol), and $\mathcal{T}_\kappa$ satisfies (Pol), then $B(\omega,F,G)=\mathcal{T}_\kappa(\omega,F,G)$ for all $\omega,F,G$. (c) If $\alpha$ maps an orbit point and a point of \texttt{T3} to a real number, $B(\omega,F,G)=\int\alpha(\omega,x)\langle\Pi_{u_\omega}\delta F(\omega)(x),\Pi_{u_\omega}\delta G(\omega)(x)\rangle\,dx$ for all $\omega,F,G$, and $\alpha(\omega,x)=-\kappa\|\omega(x)\|^2$ for all $\omega,x$, then $B(\omega,F,G)=\mathcal{T}_\kappa(\omega,F,G)$ for all $\omega,F,G$. (d) If $c\neq0$, $\omega'$ is an orbit point with $\omega'(x)=c\,\omega(x)$ for all $x$, $\delta F(\omega')=\delta F(\omega)$ and $\delta G(\omega')=\delta G(\omega)$, then $\mathcal{T}_\kappa(\omega',F,G)=c^2\,\mathcal{T}_\kappa(\omega,F,G)$.

\textbf{(P$_2$)} Let $\omega_{\mathrm{KKS}}(\omega)(\xi_1,\xi_2)=\int\langle\omega(x),\xi_1(x)\times\xi_2(x)\rangle\,dx$ for fields $\xi_1,\xi_2:\texttt{T3}\to\mathbb{R}^3$. (a) $\omega_{\mathrm{KKS}}(\omega)(\xi_1,\xi_2)=-\omega_{\mathrm{KKS}}(\omega)(\xi_2,\xi_1)$. (b) $\langle\omega(x),\xi_1(x)\times(\xi_2(x)\times\xi_3(x))\rangle+\langle\omega(x),\xi_2(x)\times(\xi_3(x)\times\xi_1(x))\rangle+\langle\omega(x),\xi_3(x)\times(\xi_1(x)\times\xi_2(x))\rangle=0$ for all $\omega,\xi_1,\xi_2,\xi_3,x$. (c) For all $\omega,F$: $\omega_{\mathrm{KKS}}(\omega)(\delta F(\omega),\delta F(\omega))+\mathcal{T}_\kappa(\omega,F,F)=\mathcal{T}_\kappa(\omega,F,F)$ and $\mathcal{T}_\kappa(\omega,F,F)\le0$. (d) If $\delta H(\omega)=u_\omega$, $\operatorname{div}u_\omega=0$ everywhere and $\|u_\omega\|^2$ is integrable, then $\{F,H\}(\omega)+\mathcal{T}_\kappa(\omega,F,H)=\{F,H\}(\omega)$ for every $F$. (e) For every field $u$ and every $\lambda\in\mathbb{R}$, if $\int\|u\|^2\neq0$ then $\Pi_u(\lambda u)=0$. (f) If $\omega(x)\neq0$ and $\Pi_{u_\omega}\delta F(\omega)(x)\neq0$, then $-\kappa\|\omega(x)\|^2\|\Pi_{u_\omega}\delta F(\omega)(x)\|^2<0$.

\textbf{(P$_3$)} (a) For real $M,I_4,I_6,\phi,C_{\mathrm{abs}}$: if $I_6\ge0$ and $6MI_4\le\frac{\kappa}{4}I_6+C_{\mathrm{abs}}M^3\phi^{3/2}$, then $6MI_4-\kappa I_6\le C_{\mathrm{abs}}M^3\phi^{3/2}-\frac34\kappa I_6$. Here $6=4C_{\mathrm{CZ}}$ with $C_{\mathrm{CZ}}=\texttt{CalderonZygmundConstant3D}=3/2$, and $\phi^{3/2}$ is the real power. (b) For every field $\omega:\texttt{T3}\to\mathbb{R}^3$, every $x_{\max}$ and every $M$: if $M=\|\omega(x_{\max})\|$ and $\|\omega(x)\|\le M$ for all $x$, then $\sup_x\|\omega(x)\|=M$. (c) For real $\nu,\rho$, vectors $\omega,\xi\in\mathbb{R}^3$, vectors $d\omega_j,d^2\omega_j,d\xi_j\in\mathbb{R}^3$ and reals $d\rho_j,d^2h_j$ ($j=1,2,3$): if $\nu\ge0$, $\|\xi\|=1$, $\langle\xi,d\xi_j\rangle=0$, $d\omega_j=d\rho_j\,\xi+\rho\,d\xi_j$, $d^2h_j=\|d\omega_j\|^2+\langle\omega,d^2\omega_j\rangle$, $d\rho_j=0$ for each $j$, and $\sum_jd^2h_j\le0$, then $\nu\langle\omega,\sum_jd^2\omega_j\rangle\le-\nu\rho^2\sum_j\|d\xi_j\|^2$. (d) For real $\nu,C_{\mathrm{near}},C,r,M,G,\kappa'',S,S_{\mathrm{near}},S_{\mathrm{far}},L$: if $\nu>0$, $S\le S_{\mathrm{near}}+S_{\mathrm{far}}$, $S_{\mathrm{near}}\le C_{\mathrm{near}}rM^3G$, $S_{\mathrm{far}}\le CM^3$, $\nu L\le-\nu M^2G^2$, $C_{\mathrm{near}}^2r^2/(2\nu)\le\kappa''/2$ and $\kappa''M^2\le\frac{\nu}{2}G^2$, then $S+\nu L\le CM^3-\frac{\kappa''}{2}M^4$.

\textbf{(P$_4$, \texttt{P4\_UnconditionalLyapunovCeiling})} For $C,\kappa''>0$, every $y:\mathbb{R}\to\mathbb{R}$ differentiable at every $s\ge0$ with $y'(s)\le Cy(s)^2-\kappa''y(s)^3$ for $s\ge0$ satisfies $y(t)\le\max(y(0),C/\kappa'')$ for all $t\ge0$. This is a scalar comparison fact; that the vorticity of a Navier--Stokes flow obeys this inequality is not proved.
\end{theorem}
PAPER_QUOTE_END

Reading of the paper's terms (fixed here, once):
* "orbit point", "functional", `δF(ω)`, `u_ω`, `Π_u`, `H` and `{F,G}` are the Lean objects
  `CoadjointOrbit`, `Functional`, `FunctionalDerivative F ω`, `velocity_from_vorticity ω`, `Pi_u`,
  `KineticEnergyHamiltonian` and `ClassicalBracket F G ω` named in the theorem;
* "`R ∈ SO(3)`, a linear isometry of `ℝ³` with `det R = 1`" is `R : T3 ≃ₗᵢ[ℝ] T3` with
  `LinearMap.det R = 1`; (C1) for the rigid motion `g = (R, a)` is written with the orbit point
  `gω`, `gω(x) = R ω(R⁻¹(x - a))`, for `g·ω` and the functionals `gF`, `gG` with
  `gF(η) = F(ζ)`, `gG(η) = G(ζ)` whenever `ζ(x) = R⁻¹ η(R x + a)`, for `g_*F`, `g_*G`
  (`ζ` is `g⁻¹·η`);
* `𝒯_κ` is written out as the displayed integral; `ω'` is any orbit point with `ω'(x) = c • ω(x)`;
* (Sym), (C1), (C2), (C3), (Sat), (Pol), the kernel-density hypothesis, `ω_KKS`, the
  Frohmanian pairing, the tethered bracket, the pointwise tether density and `sup_x` are
  written out from the English of the theorem; several hypotheses of one item are one
  conjunction;
* `6 = 4 C_CZ` with `C_CZ = 3/2` is written `6`; `φ^{3/2}` is `φ ^ ((3 : ℝ) / 2)`;
* `j = 1, 2, 3` ranges over `Fin 3`.

`formal_claim` is the statement of the product theorem
`frohmanian_metriplectic_system_canonical_uniqueness_and_global_regularity_product_theorem`.

Scope: this does not prove that the vorticity of a Navier--Stokes flow obeys the (P4)
inequality, does not prove global regularity, and makes no Clay Millennium claim.
-/

open InnerProductSpace MeasureTheory
open scoped InnerProductSpace BigOperators
open NavierStokes3D ArnoldGeometric ForMathlib FrohmanianTether
open FrohmanianSymplecticTether.FinalProductTheorem

namespace TruthGate

-- TRUTH-GATE LOCK BEGIN
/-- The repository's statement: the product theorem `P1 ∧ P2 ∧ P3 ∧ P4` for every `κ > 0`. -/
def formal_claim : Prop :=
  ∀ {kappa : ℝ}, 0 < kappa →
    P1_CanonicalFiveStepUniqueness kappa ∧
    P2_MetriplecticSplitAndCasimirDamping kappa ∧
    P3_QuarticYoungAbsorption kappa ∧
    P4_UnconditionalLyapunovCeiling

/-- The paper's Master Product Theorem, written out from its English. -/
def paper_claim : Prop :=
  ∀ κ : ℝ, 0 < κ →
    let T : CoadjointOrbit → Functional → Functional → ℝ := fun ω F G =>
      -κ * ∫ x, ‖ω.val x‖ ^ 2 *
        inner ℝ (Pi_u (velocity_from_vorticity ω) (FunctionalDerivative F ω) x)
          (Pi_u (velocity_from_vorticity ω) (FunctionalDerivative G ω) x) ∂NavierStokes3D.volume
    let Pol : (CoadjointOrbit → Functional → Functional → ℝ) → Prop := fun B =>
      ∀ ω F G, 2 * B ω F G =
        B ω (fun ω' => F ω' + G ω') (fun ω' => F ω' + G ω') - B ω F F - B ω G G
    let Sat : (CoadjointOrbit → Functional → Functional → ℝ) → Prop := fun B =>
      ∀ ω F, B ω F F = T ω F F
    let kks : CoadjointOrbit → VelocityField → VelocityField → ℝ := fun ω ξ₁ ξ₂ =>
      ∫ x, pairing (ω.val x) (cross (ξ₁ x) (ξ₂ x)) ∂NavierStokes3D.volume
    -- (P1)
    ((∀ B : CoadjointOrbit → Functional → Functional → ℝ,
        ((∀ ω F G, B ω F G = B ω G F) ∧
          (∀ (R : T3 ≃ₗᵢ[ℝ] T3) (a : T3), LinearMap.det (R.toLinearEquiv : T3 →ₗ[ℝ] T3) = 1 →
            ∀ (ω gω : CoadjointOrbit) (F G gF gG : Functional),
              (∀ x, gω.val x = R (ω.val (R.symm (x - a)))) →
              (∀ η ζ : CoadjointOrbit, (∀ x, ζ.val x = R.symm (η.val (R x + a))) →
                gF η = F ζ ∧ gG η = G ζ) →
              B gω gF gG = B ω F G) ∧
          (∀ ω F, B ω F KineticEnergyHamiltonian = 0) ∧
          (∀ ω F, B ω F F ≤ -κ * ∫ x, ‖ω.val x‖ ^ 2 *
            ‖Pi_u (velocity_from_vorticity ω) (FunctionalDerivative F ω) x‖ ^ 2
              ∂NavierStokes3D.volume) ∧
          Sat B ∧ Pol B ∧ Pol T) →
        ∀ ω F G, B ω F G = T ω F G) ∧
      (∀ B : CoadjointOrbit → Functional → Functional → ℝ,
        (Sat B ∧ Pol B ∧ Pol T) → ∀ ω F G, B ω F G = T ω F G) ∧
      (∀ (B : CoadjointOrbit → Functional → Functional → ℝ) (α : CoadjointOrbit → T3 → ℝ),
        ((∀ ω F G, B ω F G = ∫ x, α ω x *
            inner ℝ (Pi_u (velocity_from_vorticity ω) (FunctionalDerivative F ω) x)
              (Pi_u (velocity_from_vorticity ω) (FunctionalDerivative G ω) x)
              ∂NavierStokes3D.volume) ∧
          (∀ ω x, α ω x = -κ * ‖ω.val x‖ ^ 2)) →
        ∀ ω F G, B ω F G = T ω F G) ∧
      (∀ (c : ℝ) (F G : Functional) (ω ω' : CoadjointOrbit),
        (c ≠ 0 ∧ (∀ x, ω'.val x = c • ω.val x) ∧
          FunctionalDerivative F ω' = FunctionalDerivative F ω ∧
          FunctionalDerivative G ω' = FunctionalDerivative G ω) →
        T ω' F G = c ^ 2 * T ω F G)) ∧
    -- (P2)
    ((∀ ω ξ₁ ξ₂, kks ω ξ₁ ξ₂ = -kks ω ξ₂ ξ₁) ∧
      (∀ (ω : CoadjointOrbit) (ξ₁ ξ₂ ξ₃ : VelocityField) (x : T3),
        pairing (ω.val x) (cross (ξ₁ x) (cross (ξ₂ x) (ξ₃ x))) +
          pairing (ω.val x) (cross (ξ₂ x) (cross (ξ₃ x) (ξ₁ x))) +
          pairing (ω.val x) (cross (ξ₃ x) (cross (ξ₁ x) (ξ₂ x))) = 0) ∧
      (∀ ω F, (kks ω (FunctionalDerivative F ω) (FunctionalDerivative F ω) + T ω F F =
          T ω F F) ∧ T ω F F ≤ 0) ∧
      (∀ (ω : CoadjointOrbit) (F : Functional),
        (FunctionalDerivative KineticEnergyHamiltonian ω = velocity_from_vorticity ω ∧
          (∀ x, div (velocity_from_vorticity ω) x = 0) ∧
          Integrable (fun y => ‖velocity_from_vorticity ω y‖ ^ 2)) →
        ClassicalBracket F KineticEnergyHamiltonian ω + T ω F KineticEnergyHamiltonian =
          ClassicalBracket F KineticEnergyHamiltonian ω) ∧
      (∀ (u : VelocityField) (lam : ℝ),
        (∫ y, ‖u y‖ ^ 2 ∂NavierStokes3D.volume) ≠ 0 → Pi_u u (fun x => lam • u x) = 0) ∧
      (∀ (ω : CoadjointOrbit) (F : Functional) (x : T3),
        (ω.val x ≠ 0 ∧ Pi_u (velocity_from_vorticity ω) (FunctionalDerivative F ω) x ≠ 0) →
        -κ * ‖ω.val x‖ ^ 2 *
          ‖Pi_u (velocity_from_vorticity ω) (FunctionalDerivative F ω) x‖ ^ 2 < 0)) ∧
    -- (P3)
    ((∀ M I₄ I₆ φ C_abs : ℝ,
        (0 ≤ I₆ ∧ 6 * M * I₄ ≤ (κ / 4) * I₆ + C_abs * (M ^ 3 * φ ^ ((3 : ℝ) / 2))) →
        6 * M * I₄ - κ * I₆ ≤ C_abs * (M ^ 3 * φ ^ ((3 : ℝ) / 2)) - (3 / 4 : ℝ) * κ * I₆) ∧
      (∀ (ω : VorticityField) (x_max : T3) (M : ℝ),
        (M = ‖ω x_max‖ ∧ ∀ x : T3, ‖ω x‖ ≤ M) → (⨆ x, ‖ω x‖) = M) ∧
      (∀ (ν ρ : ℝ) (ω ξ : T3) (dω d2ω dξ : Fin 3 → T3) (dρ d2h : Fin 3 → ℝ),
        (0 ≤ ν ∧ ‖ξ‖ = 1 ∧ (∀ j, inner ℝ ξ (dξ j) = 0) ∧
          (∀ j, dω j = (dρ j) • ξ + ρ • (dξ j)) ∧
          (∀ j, d2h j = ‖dω j‖ ^ 2 + inner ℝ ω (d2ω j)) ∧ (∀ j, dρ j = 0) ∧
          (∑ j, d2h j) ≤ 0) →
        ν * inner ℝ ω (∑ j, d2ω j) ≤ -(ν * ρ ^ 2 * (∑ j, ‖dξ j‖ ^ 2))) ∧
      (∀ (ν C_near C r M G κ'' S S_near S_far L : ℝ),
        (0 < ν ∧ S ≤ S_near + S_far ∧ S_near ≤ C_near * r * M ^ 3 * G ∧ S_far ≤ C * M ^ 3 ∧
          ν * L ≤ -(ν * M ^ 2 * G ^ 2) ∧ C_near ^ 2 * r ^ 2 / (2 * ν) ≤ κ'' / 2 ∧
          κ'' * M ^ 2 ≤ (ν / 2) * G ^ 2) →
        S + ν * L ≤ C * M ^ 3 - (κ'' / 2) * M ^ 4)) ∧
    -- (P4)
    (∀ C κ'' : ℝ, (0 < C ∧ 0 < κ'') → ∀ y : ℝ → ℝ,
      (∀ s : ℝ, 0 ≤ s → DifferentiableAt ℝ y s ∧ deriv y s ≤ C * y s ^ 2 - κ'' * y s ^ 3) →
      ∀ t : ℝ, 0 ≤ t → y t ≤ max (y 0) (C / κ''))

/-- The fixed correspondence between the formal statement and the paper's claim. -/
theorem intended_correspondence : formal_claim ↔ paper_claim := by
  have hCZ : ∀ M I₄ : ℝ, 4 * CalderonZygmundConstant3D * M * I₄ = 6 * M * I₄ := by
    intro M I₄; rw [CalderonZygmundConstant3D_eq_three_halves]; ring
  constructor
  · intro hf κ hκ
    obtain ⟨⟨p1a, p1b, p1c, p1d⟩, ⟨p2a, p2b, p2c, p2d, p2e, p2f⟩,
      ⟨p3a, p3b, p3c, p3d⟩, p4⟩ := hf hκ
    refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_, ?_⟩, ?_⟩
    · intro B h
      exact p1a B h.1 ((invariantUnderCoadjointAction_iff B).mpr h.2.1) (fun F ω => h.2.2.1 ω F)
        (fun F ω => h.2.2.2.1 ω F) (fun F ω => h.2.2.2.2.1 ω F) h.2.2.2.2.2.1 h.2.2.2.2.2.2
    · intro B h
      exact p1b B (fun F ω => h.1 ω F) h.2.1 h.2.2
    · intro B α h
      exact p1c B α h.1 h.2
    · intro c F G ω ω' h
      obtain ⟨hc, hω', hF, hG⟩ := h
      cases ω' with
      | mk v p d =>
        have hv : v = fun x => c • ω.val x := funext hω'
        subst hv
        exact p1d F G ω c hc hF hG
    · exact p2a
    · exact p2b
    · intro ω F
      exact p2c ω F
    · intro ω F h
      exact p2d F ω h.1 h.2.1 h.2.2
    · exact p2e
    · intro ω F x h
      exact p2f ω F x h.1 h.2
    · intro M I₄ I₆ φ C_abs h
      have key := p3a M I₄ I₆ φ C_abs h.1 (by rw [hCZ]; exact h.2)
      rw [hCZ] at key
      exact key
    · intro ω x_max M h
      exact p3b ω x_max M h.1 h.2
    · intro ν ρ ω ξ dω d2ω dξ dρ d2h h
      exact p3c ν ρ ω ξ dω d2ω dξ dρ d2h h.1 h.2.1 h.2.2.1 h.2.2.2.1 h.2.2.2.2.1
        h.2.2.2.2.2.1 h.2.2.2.2.2.2
    · intro ν C_near C r M G κ'' S S_near S_far L h
      exact p3d ν C_near C r M G κ'' S S_near S_far L h.1 h.2.1 h.2.2.1 h.2.2.2.1
        h.2.2.2.2.1 h.2.2.2.2.2.1 h.2.2.2.2.2.2
    · intro C κ'' hC y hy t ht
      exact p4 C κ'' hC.1 hC.2 y (fun s hs => (hy s hs).1) (fun s hs => (hy s hs).2) t ht
  · intro hp kappa hκ
    obtain ⟨⟨p1a, p1b, p1c, p1d⟩, ⟨p2a, p2b, p2c, p2d, p2e, p2f⟩,
      ⟨p3a, p3b, p3c, p3d⟩, p4⟩ := hp kappa hκ
    refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_, ?_⟩, ?_⟩
    · intro B hs h1 h2 h3 hsat hpB hpT
      exact p1a B ⟨hs, (invariantUnderCoadjointAction_iff B).mp h1, fun ω F => h2 F ω, fun ω F => h3 F ω,
        fun ω F => hsat F ω, hpB, hpT⟩
    · intro B hsat hpB hpT
      exact p1b B ⟨fun ω F => hsat F ω, hpB, hpT⟩
    · intro B α hd hα
      exact p1c B α ⟨hd, hα⟩
    · intro F G ω c hc hF hG
      exact p1d c F G ω ⟨fun x => c • ω.val x, fun x => by
        rw [div_smul, ω.property x, mul_zero], orbit_smul_differentiable c ω⟩
        ⟨hc, fun _ => rfl, hF, hG⟩
    · exact p2a
    · exact p2b
    · intro ω F
      exact p2c ω F
    · intro F ω hδ hdiv hInt
      exact p2d ω F ⟨hδ, hdiv, hInt⟩
    · exact p2e
    · intro ω F x h1 h2
      exact p2f ω F x ⟨h1, h2⟩
    · intro M I₄ I₆ φ C_abs h6 hy
      rw [hCZ] at hy ⊢
      exact p3a M I₄ I₆ φ C_abs ⟨h6, hy⟩
    · intro ω x_max M h1 h2
      exact p3b ω x_max M ⟨h1, h2⟩
    · intro ν ρ ω ξ dω d2ω dξ dρ d2h h1 h2 h3 h4 h5 h6 h7
      exact p3c ν ρ ω ξ dω d2ω dξ dρ d2h ⟨h1, h2, h3, h4, h5, h6, h7⟩
    · intro ν C_near C r M G κ'' S S_near S_far L h1 h2 h3 h4 h5 h6 h7
      exact p3d ν C_near C r M G κ'' S S_near S_far L ⟨h1, h2, h3, h4, h5, h6, h7⟩
    · intro C κ'' hC hκ'' y hd hdot t ht
      exact p4 C κ'' ⟨hC, hκ''⟩ y (fun s hs => ⟨hd s hs, hdot s hs⟩) t ht
-- TRUTH-GATE LOCK END

/-- The product theorem proves `formal_claim`. -/
theorem formal_claim_holds : formal_claim :=
  fun hκ =>
    frohmanian_metriplectic_system_canonical_uniqueness_and_global_regularity_product_theorem hκ

/-- The paper's claim, transported across the correspondence. -/
theorem paper_claim_holds : paper_claim :=
  intended_correspondence.mp formal_claim_holds

end TruthGate
