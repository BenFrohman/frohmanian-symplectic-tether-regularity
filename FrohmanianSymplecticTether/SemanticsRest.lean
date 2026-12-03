/-
Copyright (c) 2026 Benjamin Stanley Frohman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Benjamin Stanley Frohman
-/

import FrohmanianSymplecticTether.PaperStatements
import FrohmanianSymplecticTether.P1ClassEmptiness

/-!
# Truth Gate: semantics lock for the paper's remaining theorems (see `TRUTH_GATE.md`)

PAPER_PATH: paper/Frohmanian_Symplectic_Tether_Uniqueness_and_Global_Regularity_2026.tex
PAPER_SHA256: 5edeafdc257f42234df4dfa3507317a68bcdb8aa49214e52d52c68ce8ff9c950
PAPER_SECTION: Section 1 Propositions prop:p1-class and prop:pol-zero; Section 2 Theorem thm:casimir; Section 3 Theorem thm:polarization; Section 4 Theorem thm:young

Locked paper claims, quoted verbatim (one quote per claim: `casimir`, `polarization`,
`p1class`, `polzero`, `young`, in the order below):

PAPER_QUOTE_BEGIN
\begin{theorem}[Casimir non-degeneracy of $\mathcal{K}_{\mathrm{FT}}$]\label{thm:casimir}
Let $\kappa>0$. Points $x$ range over \texttt{T3}, which is $\mathbb{R}^3$ with Lebesgue measure, and all integrals are over \texttt{T3}. For fields $\omega,v,w:\texttt{T3}\to\mathbb{R}^3$ write $P_{\delta C}^\perp v(x)=v(x)-\frac{\langle v(x),\omega(x)\rangle}{\|\omega(x)\|^2}\,\omega(x)$ if $\omega(x)\neq0$ and $P_{\delta C}^\perp v(x)=v(x)$ if $\omega(x)=0$; $\mathcal{K}_{\mathrm{FT}}(v,w;\omega)=\int\|\omega(x)\|^2\langle P_{\delta C}^\perp v(x),P_{\delta C}^\perp w(x)\rangle\,dx$; $d_{\mathrm{FT}}(\kappa,\omega,v,x)=-\kappa\|\omega(x)\|^2\|P_{\delta C}^\perp v(x)\|^2$; and $\omega_{\mathrm{KKS}}(\omega)(v,w)=\int\langle\omega(x),v(x)\times w(x)\rangle\,dx$. Then for all fields $\omega,v,w,c$:
\begin{enumerate}
  \item \textbf{Projection (\texttt{casimirPerp\_idem}, \texttt{casimirPerp\_inner\_comm}, \texttt{casimirPerp\_of\_parallel}):} $P_{\delta C}^\perp(P_{\delta C}^\perp v)=P_{\delta C}^\perp v$; $\langle P_{\delta C}^\perp v(x),w(x)\rangle=\langle v(x),P_{\delta C}^\perp w(x)\rangle$ for all $x$; and if $c(x)=\lambda(x)\,\omega(x)$ for all $x$, for some $\lambda:\texttt{T3}\to\mathbb{R}$, then $P_{\delta C}^\perp c=0$.
  \item \textbf{Diagonal non-positivity (\texttt{casimirDensity\_nonpos}, \texttt{casimirKernel\_diag\_neg\_nonpos}):} $d_{\mathrm{FT}}(\kappa,\omega,v,x)\le0$ for all $x$, and $-\kappa\,\mathcal{K}_{\mathrm{FT}}(v,v;\omega)\le0$.
  \item \textbf{Casimir invariance (\texttt{casimir\_bracket\_of\_parallel}):} if $c(x)=\lambda(x)\,\omega(x)$ for all $x$, for some $\lambda:\texttt{T3}\to\mathbb{R}$, then $\omega_{\mathrm{KKS}}(\omega)(v,c)-\kappa\,\mathcal{K}_{\mathrm{FT}}(v,c;\omega)=\omega_{\mathrm{KKS}}(\omega)(v,c)$ and $\omega_{\mathrm{KKS}}(\omega)(v,c)=0$.
  \item \textbf{Strict negativity (\texttt{casimirDensity\_neg}, \texttt{casimirKernel\_diag\_neg\_of\_defect\_pos}):} if $\omega(x)\neq0$ and $P_{\delta C}^\perp v(x)\neq0$, then $d_{\mathrm{FT}}(\kappa,\omega,v,x)<0$; and if $\int\|\omega(x)\|^2\|P_{\delta C}^\perp v(x)\|^2\,dx>0$, then $-\kappa\,\mathcal{K}_{\mathrm{FT}}(v,v;\omega)<0$.
\end{enumerate}
\end{theorem}
PAPER_QUOTE_END

PAPER_QUOTE_BEGIN
\begin{theorem}[Polarization from diagonal agreement: \texttt{uniqueness\_of\_tether\_by\_polarization}]\label{thm:polarization}
Let $\kappa\in\mathbb{R}$. If $B$ agrees with $T=\texttt{TetherKernel}\,\kappa$ on the diagonal ($B(\omega,F,F)=T(\omega,F,F)$ for every $\omega,F$) and both $B$ and $T$ satisfy the polarization identity $2B(\omega,F,G)=B(\omega,F+G,F+G)-B(\omega,F,F)-B(\omega,G,G)$ (and likewise for $T$), then $B(\omega,F,G)=T(\omega,F,G)$ for every $\omega,F,G$. The class of forms satisfying symmetry, C1--C3, saturation and polarization (with polarization of \texttt{TetherKernel}\,$\kappa$) is nonempty if and only if \texttt{TetherKernel}\,$\kappa$ satisfies C2 and polarizes (\texttt{p1\_hypothesis\_class\_nonempty\_iff}); here C1 is the rigid-motion equivariance (C1) of the Master Product Theorem. Separately, if $B$ is given by a kernel density $\alpha$ equal pointwise to $-\kappa\|\omega(x)\|^2$, then $B=\texttt{TetherKernel}\,\kappa$ (\texttt{uniqueness\_of\_kernel\_density}).
\end{theorem}
PAPER_QUOTE_END

PAPER_QUOTE_BEGIN
\begin{proposition}[\texttt{p1\_hypothesis\_class\_nonempty\_iff}]\label{prop:p1-class}
For every $\kappa\in\mathbb{R}$, there is a map $B$ satisfying all hypotheses of (P$_1$)(a) if and only if $\mathcal{T}_\kappa$ satisfies (C2) and (Pol).
\end{proposition}
PAPER_QUOTE_END

PAPER_QUOTE_BEGIN
\begin{proposition}[\texttt{p1\_class\_and\_polarization}]\label{prop:pol-zero}
For every $\kappa\in\mathbb{R}$: $\mathcal{T}_\kappa$ satisfies (Pol) if and only if $\mathcal{T}_\kappa(\omega,F,G)=0$ for all $\omega,F,G$; and there is a map $B$ satisfying all hypotheses of (P$_1$)(a) if and only if $\mathcal{T}_\kappa(\omega,F,G)=0$ for all $\omega,F,G$.
\end{proposition}
PAPER_QUOTE_END

PAPER_QUOTE_BEGIN
\begin{theorem}[Young absorption step, \texttt{youngs\_absorption\_elimination}]\label{thm:young}
Let $C_{\mathrm{CZ}}=\texttt{CalderonZygmundConstant3D}$, which equals $3/2$ (\texttt{CalderonZygmundConstant3D\_eq\_three\_halves}), and let $\kappa\in\mathbb{R}$. For real $M, I_4, I_6, \|\phi\|, C_{\mathrm{abs}}$ with $I_6\ge0$, if $4C_{\mathrm{CZ}}MI_4\le\frac{\kappa}{4}I_6+C_{\mathrm{abs}}M^3\|\phi\|^{3/2}$ then
\begin{equation}
  4C_{\mathrm{CZ}}MI_4-\kappa I_6\le C_{\mathrm{abs}}M^3\|\phi\|^{3/2}-\tfrac34\kappa I_6.
  \label{eq:young-4-eq-4}
\end{equation}
The Young bound itself is a hypothesis; no Navier--Stokes estimate is derived from it here.
\end{theorem}
PAPER_QUOTE_END

Reading of the paper's terms (fixed here, once):
* "field" is a map `T3 → EuclideanSpace ℝ (Fin 3)`; `⟨·,·⟩` is `inner ℝ`; `×` is `cross`;
  `∫ … dx` is the integral over `T3` against `NavierStokes3D.volume` (Lebesgue measure);
* `P_{δC}^⊥`, `𝒦_FT`, `d_FT` and `ω_KKS` are written out from the displayed formulas of
  Theorem thm:casimir; "for some `λ`" is an existential over `λ : T3 → ℝ`;
* `T = TetherKernel κ` and `𝒯_κ` are the displayed integral of the Master Product Theorem,
  `-κ ∫ ‖ω(x)‖² ⟨Π_{u_ω} δF(ω)(x), Π_{u_ω} δG(ω)(x)⟩ dx`; "orbit point", "functional", `δF(ω)`,
  `u_ω`, `Π_u`, `H` are `CoadjointOrbit`, `Functional`, `FunctionalDerivative F ω`,
  `velocity_from_vorticity ω`, `Pi_u`, `KineticEnergyHamiltonian`;
* (C1) is written out as in the Master Product Theorem: for `R : T3 ≃ₗᵢ[ℝ] T3` with
  `LinearMap.det R = 1` and `a : T3`, the orbit point `gω` with `gω(x) = R ω(R⁻¹(x - a))` stands
  for `g·ω`, and `gF`, `gG` with `gF(η) = F(ζ)`, `gG(η) = G(ζ)` whenever
  `ζ(x) = R⁻¹ η(R x + a)` stand for `g_*F`, `g_*G`;
* "`𝒯_κ(ω,F,G) = 0` for all `ω,F,G`" is `∀ ω F G, 𝒯_κ ω F G = 0`;
* symmetry, (C1), (C2), (C3), saturation (Sat) and polarization (Pol) are the conditions as
  stated in the Master Product Theorem; "the hypotheses of (P1)(a)" are (Sym), (C1), (C2),
  (C3), (Sat) and (Pol) of `B` together with (Pol) of `𝒯_κ`;
* `C_CZ = 3/2`; `‖φ‖` is a real variable written `φ`; `‖φ‖^{3/2}` is `φ ^ ((3 : ℝ) / 2)`;
  `C_abs M³ ‖φ‖^{3/2}` is `C_abs * M ^ 3 * φ ^ ((3 : ℝ) / 2)`.

`formal_claim_X` is the statement of the corresponding library theorem:
`PaperStatements.casimir_nondegeneracy`, `PaperStatements.polarization_from_diagonal_agreement`,
`FinalProductTheorem.p1_hypothesis_class_nonempty_iff`, `P1ClassEmptiness.p1_class_and_polarization`,
`AnalyticPipeline.youngs_absorption_elimination`.

Scope: (C1) is equivariance under the rigid motions of `ℝ³`, not under all of `SDiff`.
Proposition prop:pol-zero says the hypothesis class of (P1)(a) is nonempty if and only if
`𝒯_κ = 0`; neither `𝒯_κ = 0` nor `𝒯_κ ≠ 0` is proved, so nothing here says the class is empty
or nonempty (Remark rem:c1-open). No Navier--Stokes regularity is claimed, and no Clay Millennium
claim is made.
-/

open InnerProductSpace MeasureTheory
open scoped InnerProductSpace BigOperators
open NavierStokes3D ArnoldGeometric ForMathlib FrohmanianTether
open FrohmanianSymplecticTether.CasimirCoupling FrohmanianSymplecticTether.PaperStatements

namespace TruthGateRest

-- TRUTH-GATE LOCK BEGIN
/-- Lean statement of Theorem thm:casimir: `PaperStatements.casimir_nondegeneracy`. -/
def formal_claim_casimir : Prop :=
  ∀ {κ : ℝ}, 0 < κ →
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
      -κ * casimirKernel ω v v < 0)

/-- Paper: `P_{δC}^⊥ v(x) = v(x) - (⟨v(x),ω(x)⟩/‖ω(x)‖²) ω(x)` if `ω(x) ≠ 0`, and `v(x)` if `ω(x) = 0`. -/
noncomputable def paper_Pperp (ω v : T3 → EuclideanSpace ℝ (Fin 3)) (x : T3) :
    EuclideanSpace ℝ (Fin 3) :=
  if ω x ≠ 0 then v x - (inner ℝ (v x) (ω x) / ‖ω x‖ ^ 2) • ω x else v x

/-- Paper: `𝒦_FT(v, w; ω) = ∫ ‖ω(x)‖² ⟨P_{δC}^⊥ v(x), P_{δC}^⊥ w(x)⟩ dx`. -/
noncomputable def paper_KFT (v w ω : T3 → EuclideanSpace ℝ (Fin 3)) : ℝ :=
  ∫ x, ‖ω x‖ ^ 2 * inner ℝ (paper_Pperp ω v x) (paper_Pperp ω w x) ∂NavierStokes3D.volume

/-- Paper: `d_FT(κ, ω, v, x) = -κ ‖ω(x)‖² ‖P_{δC}^⊥ v(x)‖²`. -/
noncomputable def paper_dFT (κ : ℝ) (ω v : T3 → EuclideanSpace ℝ (Fin 3)) (x : T3) : ℝ :=
  -κ * ‖ω x‖ ^ 2 * ‖paper_Pperp ω v x‖ ^ 2

/-- Paper: `ω_KKS(ω)(v, w) = ∫ ⟨ω(x), v(x) × w(x)⟩ dx`. -/
noncomputable def paper_omegaKKS (ω v w : T3 → EuclideanSpace ℝ (Fin 3)) : ℝ :=
  ∫ x, inner ℝ (ω x) (cross (v x) (w x)) ∂NavierStokes3D.volume

/-- Theorem thm:casimir, written out from its English (items 1-4, for all fields `ω, v, w, c`). -/
def paper_claim_casimir : Prop :=
  ∀ κ : ℝ, 0 < κ → ∀ ω v w c : T3 → EuclideanSpace ℝ (Fin 3),
    -- 1. projection
    ((paper_Pperp ω (paper_Pperp ω v) = paper_Pperp ω v) ∧
      (∀ x, inner ℝ (paper_Pperp ω v x) (w x) = inner ℝ (v x) (paper_Pperp ω w x)) ∧
      ((∃ lam : T3 → ℝ, ∀ x, c x = lam x • ω x) → paper_Pperp ω c = 0)) ∧
    -- 2. diagonal non-positivity
    ((∀ x, paper_dFT κ ω v x ≤ 0) ∧ -κ * paper_KFT v v ω ≤ 0) ∧
    -- 3. Casimir invariance
    ((∃ lam : T3 → ℝ, ∀ x, c x = lam x • ω x) →
      paper_omegaKKS ω v c - κ * paper_KFT v c ω = paper_omegaKKS ω v c ∧
        paper_omegaKKS ω v c = 0) ∧
    -- 4. strict negativity
    ((∀ x, (ω x ≠ 0 ∧ paper_Pperp ω v x ≠ 0) → paper_dFT κ ω v x < 0) ∧
      ((∫ x, ‖ω x‖ ^ 2 * ‖paper_Pperp ω v x‖ ^ 2 ∂NavierStokes3D.volume) > 0 →
        -κ * paper_KFT v v ω < 0))

/-- The paper's `P_{δC}^⊥` is the library's `casimirPerp` (case split on `ω(x) = 0`). -/
theorem paper_Pperp_eq (ω v : T3 → EuclideanSpace ℝ (Fin 3)) :
    paper_Pperp ω v = casimirPerp ω v := by
  funext x
  unfold paper_Pperp casimirPerp
  by_cases h : ω x = 0
  · rw [if_pos h, if_neg (not_not.mpr h)]
  · rw [if_neg h, if_pos h]

/-- The fixed correspondence for Theorem thm:casimir. -/
theorem intended_correspondence_casimir : formal_claim_casimir ↔ paper_claim_casimir := by
  have hP : paper_Pperp = fun ω v => casimirPerp ω v := by
    funext ω v; exact paper_Pperp_eq ω v
  have hK : ∀ v w ω, paper_KFT v w ω = casimirKernel ω v w := by
    intro v w ω; unfold paper_KFT casimirKernel; rw [hP]
  have hd : ∀ κ ω v x, paper_dFT κ ω v x = casimirDensity κ ω v x := by
    intro κ ω v x; unfold paper_dFT casimirDensity; rw [hP]
  have hB : ∀ ω v w, paper_omegaKKS ω v w = kksForm ω v w := by
    intro ω v w; rfl
  constructor
  · intro hf κ hκ ω v w c
    obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8⟩ := hf hκ
    simp only [hK, hd, hB, hP]
    refine ⟨⟨h1 ω v, fun x => h2 ω v w x, fun ⟨lam, hc⟩ => h3 ω c lam hc⟩,
      ⟨fun x => h4 ω v x, h5 ω v⟩, fun ⟨lam, hc⟩ => h6 ω v c lam hc,
      ⟨fun x hx => h7 ω v x hx.1 hx.2, fun hpos => h8 ω v hpos⟩⟩
  · intro hp κ hκ
    have H := hp κ hκ
    simp only [hK, hd, hB, hP] at H
    refine ⟨fun ω v => (H ω v 0 0).1.1, fun ω v w x => (H ω v w 0).1.2.1 x,
      fun ω c lam hc => (H ω 0 0 c).1.2.2 ⟨lam, hc⟩, fun ω v x => (H ω v 0 0).2.1.1 x,
      fun ω v => (H ω v 0 0).2.1.2, fun ω v c lam hc => (H ω v 0 c).2.2.1 ⟨lam, hc⟩,
      fun ω v x hω hPx => (H ω v 0 0).2.2.2.1 x ⟨hω, hPx⟩,
      fun ω v hpos => (H ω v 0 0).2.2.2.2 hpos⟩

/-- Lean statement of Theorem thm:polarization: `PaperStatements.polarization_from_diagonal_agreement`. -/
def formal_claim_polarization : Prop :=
  ∀ {kappa : ℝ},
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
      ∀ (ω : CoadjointOrbit) (F G : Functional), B ω F G = TetherKernel kappa ω F G)

/-- Paper: `𝒯_κ(ω,F,G) = -κ ∫ ‖ω(x)‖² ⟨Π_{u_ω} δF(ω)(x), Π_{u_ω} δG(ω)(x)⟩ dx` (`TetherKernel κ`). -/
noncomputable def paper_T (κ : ℝ) (ω : CoadjointOrbit) (F G : Functional) : ℝ :=
  -κ * ∫ x, ‖ω.val x‖ ^ 2 *
    inner ℝ (Pi_u (velocity_from_vorticity ω) (FunctionalDerivative F ω) x)
      (Pi_u (velocity_from_vorticity ω) (FunctionalDerivative G ω) x) ∂NavierStokes3D.volume

/-- Paper (Pol): `2B(ω,F,G) = B(ω,F+G,F+G) - B(ω,F,F) - B(ω,G,G)` for all `ω, F, G`. -/
def paper_Pol (B : CoadjointOrbit → Functional → Functional → ℝ) : Prop :=
  ∀ ω F G, 2 * B ω F G = B ω (fun ω' => F ω' + G ω') (fun ω' => F ω' + G ω') - B ω F F - B ω G G

/-- Paper: the hypotheses of (P1)(a) for `B`: (Sym), (C1), (C2), (C3), (Sat), (Pol) of `B`,
and (Pol) of `𝒯_κ`. -/
def paper_P1a_hyps (κ : ℝ) (B : CoadjointOrbit → Functional → Functional → ℝ) : Prop :=
  (∀ ω F G, B ω F G = B ω G F) ∧
  (∀ (R : T3 ≃ₗᵢ[ℝ] T3) (a : T3), LinearMap.det (R.toLinearEquiv : T3 →ₗ[ℝ] T3) = 1 →
    ∀ (ω gω : CoadjointOrbit) (F G gF gG : Functional),
      (∀ x, gω.val x = R (ω.val (R.symm (x - a)))) →
      (∀ η ζ : CoadjointOrbit, (∀ x, ζ.val x = R.symm (η.val (R x + a))) →
        gF η = F ζ ∧ gG η = G ζ) →
      B gω gF gG = B ω F G) ∧
  (∀ ω F, B ω F KineticEnergyHamiltonian = 0) ∧
  (∀ ω F, B ω F F ≤ -κ * ∫ x, ‖ω.val x‖ ^ 2 *
      ‖Pi_u (velocity_from_vorticity ω) (FunctionalDerivative F ω) x‖ ^ 2 ∂NavierStokes3D.volume) ∧
  (∀ ω F, B ω F F = paper_T κ ω F F) ∧ paper_Pol B ∧ paper_Pol (paper_T κ)

/-- Theorem thm:polarization, written out from its English. -/
def paper_claim_polarization : Prop :=
  ∀ κ : ℝ,
    (∀ B : CoadjointOrbit → Functional → Functional → ℝ,
      ((∀ ω F, B ω F F = paper_T κ ω F F) ∧ paper_Pol B ∧ paper_Pol (paper_T κ)) →
        ∀ ω F G, B ω F G = paper_T κ ω F G) ∧
    ((∃ B, paper_P1a_hyps κ B) ↔
      ((∀ ω F, paper_T κ ω F KineticEnergyHamiltonian = 0) ∧ paper_Pol (paper_T κ))) ∧
    (∀ (B : CoadjointOrbit → Functional → Functional → ℝ) (α : CoadjointOrbit → T3 → ℝ),
      ((∀ ω F G, B ω F G = ∫ x, α ω x *
          inner ℝ (Pi_u (velocity_from_vorticity ω) (FunctionalDerivative F ω) x)
            (Pi_u (velocity_from_vorticity ω) (FunctionalDerivative G ω) x)
          ∂NavierStokes3D.volume) ∧
        (∀ ω x, α ω x = -κ * ‖ω.val x‖ ^ 2)) →
      ∀ ω F G, B ω F G = paper_T κ ω F G)

/-- The paper's class of (P1)(a) hypotheses is the library's conjunction. -/
theorem paper_P1a_hyps_iff (κ : ℝ) (B : CoadjointOrbit → Functional → Functional → ℝ) :
    paper_P1a_hyps κ B ↔
      ((∀ ω F G, B ω F G = B ω G F) ∧ InvariantUnderCoadjointAction B ∧
        DegenerateWRTKineticEnergy B ∧ ProducesControllableNegativeFeedback κ B ∧
        SaturatesTetherQuadratic κ B ∧ Polarizes B ∧ Polarizes (TetherKernel κ)) := by
  constructor
  · rintro ⟨hs, h1, h2, h3, hsat, hpB, hpT⟩
    exact ⟨hs, (invariantUnderCoadjointAction_iff B).mpr h1, fun F ω => h2 ω F, fun F ω => h3 ω F,
      fun F ω => hsat ω F, hpB, hpT⟩
  · rintro ⟨hs, h1, h2, h3, hsat, hpB, hpT⟩
    exact ⟨hs, (invariantUnderCoadjointAction_iff B).mp h1, fun ω F => h2 F ω, fun ω F => h3 F ω,
      fun ω F => hsat F ω, hpB, hpT⟩

/-- The fixed correspondence for Theorem thm:polarization. -/
theorem intended_correspondence_polarization :
    formal_claim_polarization ↔ paper_claim_polarization := by
  constructor
  · intro hf κ
    obtain ⟨hpol, hiff, hdens⟩ := @hf κ
    refine ⟨fun B h => hpol B (fun F ω => h.1 ω F) h.2.1 h.2.2, ?_, ?_⟩
    · constructor
      · rintro ⟨B, hB⟩
        obtain ⟨h2, hpT⟩ := hiff.mp ⟨B, (paper_P1a_hyps_iff κ B).mp hB⟩
        exact ⟨fun ω F => h2 F ω, hpT⟩
      · rintro ⟨h2, hpT⟩
        obtain ⟨B, hB⟩ := hiff.mpr ⟨fun F ω => h2 ω F, hpT⟩
        exact ⟨B, (paper_P1a_hyps_iff κ B).mpr hB⟩
    · intro B α h
      exact hdens B α h.1 h.2
  · intro hp kappa
    obtain ⟨hpol, hiff, hdens⟩ := hp kappa
    refine ⟨fun B hsat hpB hpT => hpol B ⟨fun ω F => hsat F ω, hpB, hpT⟩, ?_, ?_⟩
    · constructor
      · rintro ⟨B, hB⟩
        obtain ⟨h2, hpT⟩ := hiff.mp ⟨B, (paper_P1a_hyps_iff kappa B).mpr hB⟩
        exact ⟨fun F ω => h2 ω F, hpT⟩
      · rintro ⟨h2, hpT⟩
        obtain ⟨B, hB⟩ := hiff.mpr ⟨fun ω F => h2 F ω, hpT⟩
        exact ⟨B, (paper_P1a_hyps_iff kappa B).mp hB⟩
    · intro B α hB hα
      exact hdens B α ⟨hB, hα⟩

/-- Lean statement of the Proposition prop:p1-class: `FinalProductTheorem.p1_hypothesis_class_nonempty_iff`. -/
def formal_claim_p1class : Prop :=
  ∀ {kappa : ℝ},
    (∃ B : CoadjointOrbit → Functional → Functional → ℝ,
      (∀ ω F G, B ω F G = B ω G F) ∧ InvariantUnderCoadjointAction B ∧
      DegenerateWRTKineticEnergy B ∧ ProducesControllableNegativeFeedback kappa B ∧
      SaturatesTetherQuadratic kappa B ∧ Polarizes B ∧ Polarizes (TetherKernel kappa)) ↔
    DegenerateWRTKineticEnergy (TetherKernel kappa) ∧ Polarizes (TetherKernel kappa)

/-- Proposition prop:p1-class, written out from its English. -/
def paper_claim_p1class : Prop :=
  ∀ κ : ℝ, (∃ B : CoadjointOrbit → Functional → Functional → ℝ, paper_P1a_hyps κ B) ↔
    ((∀ ω F, paper_T κ ω F KineticEnergyHamiltonian = 0) ∧ paper_Pol (paper_T κ))

/-- The fixed correspondence for Proposition prop:p1-class. -/
theorem intended_correspondence_p1class : formal_claim_p1class ↔ paper_claim_p1class := by
  constructor
  · intro hf κ
    constructor
    · rintro ⟨B, hB⟩
      obtain ⟨h2, hpT⟩ := (@hf κ).mp ⟨B, (paper_P1a_hyps_iff κ B).mp hB⟩
      exact ⟨fun ω F => h2 F ω, hpT⟩
    · rintro ⟨h2, hpT⟩
      obtain ⟨B, hB⟩ := (@hf κ).mpr ⟨fun F ω => h2 ω F, hpT⟩
      exact ⟨B, (paper_P1a_hyps_iff κ B).mpr hB⟩
  · intro hp kappa
    constructor
    · rintro ⟨B, hB⟩
      obtain ⟨h2, hpT⟩ := (hp kappa).mp ⟨B, (paper_P1a_hyps_iff kappa B).mpr hB⟩
      exact ⟨fun F ω => h2 ω F, hpT⟩
    · rintro ⟨h2, hpT⟩
      obtain ⟨B, hB⟩ := (hp kappa).mpr ⟨fun ω F => h2 F ω, hpT⟩
      exact ⟨B, (paper_P1a_hyps_iff kappa B).mp hB⟩

/-- Lean statement of Proposition prop:pol-zero: `P1ClassEmptiness.p1_class_and_polarization`. -/
def formal_claim_polzero : Prop :=
  ∀ {kappa : ℝ},
    (Polarizes (TetherKernel kappa) ↔ TetherKernel kappa = 0) ∧
    ((∃ B : CoadjointOrbit → Functional → Functional → ℝ,
      (∀ ω F G, B ω F G = B ω G F) ∧ InvariantUnderCoadjointAction B ∧
      DegenerateWRTKineticEnergy B ∧ ProducesControllableNegativeFeedback kappa B ∧
      SaturatesTetherQuadratic kappa B ∧ Polarizes B ∧ Polarizes (TetherKernel kappa)) ↔
    TetherKernel kappa = 0)

/-- Proposition prop:pol-zero, written out from its English. -/
def paper_claim_polzero : Prop :=
  ∀ κ : ℝ,
    (paper_Pol (paper_T κ) ↔ ∀ ω F G, paper_T κ ω F G = 0) ∧
    ((∃ B : CoadjointOrbit → Functional → Functional → ℝ, paper_P1a_hyps κ B) ↔
      ∀ ω F G, paper_T κ ω F G = 0)

/-- `𝒯_κ = 0` as a function is `𝒯_κ(ω,F,G) = 0` for all `ω,F,G`. -/
theorem tetherKernel_eq_zero_iff (κ : ℝ) :
    TetherKernel κ = 0 ↔ ∀ ω F G, paper_T κ ω F G = 0 := by
  constructor
  · intro h ω F G
    show TetherKernel κ ω F G = 0
    rw [h]; rfl
  · intro h
    funext ω F G
    exact h ω F G

/-- The fixed correspondence for Proposition prop:pol-zero. -/
theorem intended_correspondence_polzero : formal_claim_polzero ↔ paper_claim_polzero := by
  constructor
  · intro hf κ
    obtain ⟨h1, h2⟩ := @hf κ
    refine ⟨?_, ?_⟩
    · constructor
      · intro hP
        exact (tetherKernel_eq_zero_iff κ).mp (h1.mp hP)
      · intro hz
        exact h1.mpr ((tetherKernel_eq_zero_iff κ).mpr hz)
    · constructor
      · rintro ⟨B, hB⟩
        exact (tetherKernel_eq_zero_iff κ).mp (h2.mp ⟨B, (paper_P1a_hyps_iff κ B).mp hB⟩)
      · intro hz
        obtain ⟨B, hB⟩ := h2.mpr ((tetherKernel_eq_zero_iff κ).mpr hz)
        exact ⟨B, (paper_P1a_hyps_iff κ B).mpr hB⟩
  · intro hp kappa
    obtain ⟨h1, h2⟩ := hp kappa
    refine ⟨?_, ?_⟩
    · constructor
      · intro hP
        exact (tetherKernel_eq_zero_iff kappa).mpr (h1.mp hP)
      · intro hz
        exact h1.mpr ((tetherKernel_eq_zero_iff kappa).mp hz)
    · constructor
      · rintro ⟨B, hB⟩
        exact (tetherKernel_eq_zero_iff kappa).mpr (h2.mp ⟨B, (paper_P1a_hyps_iff kappa B).mpr hB⟩)
      · intro hz
        obtain ⟨B, hB⟩ := h2.mpr ((tetherKernel_eq_zero_iff kappa).mp hz)
        exact ⟨B, (paper_P1a_hyps_iff kappa B).mp hB⟩

/-- Lean statement of Theorem thm:young: `AnalyticPipeline.youngs_absorption_elimination`. -/
def formal_claim_young : Prop :=
  ∀ {kappa : ℝ} (M I₄ I₆ phi_norm C_abs : ℝ), 0 ≤ I₆ →
    4 * CalderonZygmundConstant3D * M * I₄ ≤
      (kappa / 4) * I₆ + C_abs * (M ^ 3 * phi_norm ^ ((3 : ℝ) / 2)) →
    4 * CalderonZygmundConstant3D * M * I₄ - kappa * I₆ ≤
      C_abs * (M ^ 3 * phi_norm ^ ((3 : ℝ) / 2)) - (3 / 4 : ℝ) * kappa * I₆

/-- Theorem thm:young, written out from its English (`C_CZ = 3/2`). -/
def paper_claim_young : Prop :=
  ∀ κ M I₄ I₆ φ C_abs : ℝ, I₆ ≥ 0 →
    4 * (3 / 2 : ℝ) * M * I₄ ≤ κ / 4 * I₆ + C_abs * M ^ 3 * φ ^ ((3 : ℝ) / 2) →
    4 * (3 / 2 : ℝ) * M * I₄ - κ * I₆ ≤ C_abs * M ^ 3 * φ ^ ((3 : ℝ) / 2) - 3 / 4 * κ * I₆

/-- The fixed correspondence for Theorem thm:young (uses `C_CZ = 3/2`). -/
theorem intended_correspondence_young : formal_claim_young ↔ paper_claim_young := by
  have hCZ : CalderonZygmundConstant3D = 3 / 2 := CalderonZygmundConstant3D_eq_three_halves
  have hassoc : ∀ C_abs M φ : ℝ,
      C_abs * (M ^ 3 * φ ^ ((3 : ℝ) / 2)) = C_abs * M ^ 3 * φ ^ ((3 : ℝ) / 2) := by
    intro C_abs M φ; ring
  constructor
  · intro hf κ M I₄ I₆ φ C_abs h6 hy
    have key := @hf κ M I₄ I₆ φ C_abs h6 (by rw [hCZ, hassoc]; linarith)
    rw [hCZ, hassoc] at key
    linarith
  · intro hp kappa M I₄ I₆ phi_norm C_abs h6 hy
    rw [hCZ, hassoc] at hy ⊢
    have key := hp kappa M I₄ I₆ phi_norm C_abs h6 (by linarith)
    linarith
-- TRUTH-GATE LOCK END

/-- `PaperStatements.casimir_nondegeneracy` proves `formal_claim_casimir`. -/
theorem formal_claim_casimir_holds : formal_claim_casimir :=
  fun hκ => casimir_nondegeneracy hκ

/-- Theorem thm:casimir, transported across the correspondence. -/
theorem paper_claim_casimir_holds : paper_claim_casimir :=
  intended_correspondence_casimir.mp formal_claim_casimir_holds

/-- `PaperStatements.polarization_from_diagonal_agreement` proves `formal_claim_polarization`. -/
theorem formal_claim_polarization_holds : formal_claim_polarization :=
  polarization_from_diagonal_agreement

/-- Theorem thm:polarization, transported across the correspondence. -/
theorem paper_claim_polarization_holds : paper_claim_polarization :=
  intended_correspondence_polarization.mp formal_claim_polarization_holds

/-- `FinalProductTheorem.p1_hypothesis_class_nonempty_iff` proves `formal_claim_p1class`. -/
theorem formal_claim_p1class_holds : formal_claim_p1class :=
  FrohmanianSymplecticTether.FinalProductTheorem.p1_hypothesis_class_nonempty_iff

/-- Proposition prop:p1-class, transported across the correspondence. -/
theorem paper_claim_p1class_holds : paper_claim_p1class :=
  intended_correspondence_p1class.mp formal_claim_p1class_holds

/-- `P1ClassEmptiness.p1_class_and_polarization` proves `formal_claim_polzero`. -/
theorem formal_claim_polzero_holds : formal_claim_polzero :=
  FrohmanianSymplecticTether.P1ClassEmptiness.p1_class_and_polarization

/-- Proposition prop:pol-zero, transported across the correspondence. -/
theorem paper_claim_polzero_holds : paper_claim_polzero :=
  intended_correspondence_polzero.mp formal_claim_polzero_holds

/-- `AnalyticPipeline.youngs_absorption_elimination` proves `formal_claim_young`. -/
theorem formal_claim_young_holds : formal_claim_young :=
  fun M I₄ I₆ phi_norm C_abs h6 hy =>
    AnalyticPipeline.youngs_absorption_elimination M I₄ I₆ phi_norm C_abs h6 hy

/-- Theorem thm:young, transported across the correspondence. -/
theorem paper_claim_young_holds : paper_claim_young :=
  intended_correspondence_young.mp formal_claim_young_holds

end TruthGateRest
