# Final 4-sort check: PASS

- lean_status_source: `live Lean query on the built oleans`
- repo: `symp`
- commit: `f16c3ee9fcdc3a46665fa997d5fd32a63e24edd7`
- paper: `paper/Frohmanian_Symplectic_Tether_Uniqueness_and_Global_Regularity_2026.tex`
- paper_sha256: `5edeafdc257f42234df4dfa3507317a68bcdb8aa49214e52d52c68ce8ff9c950`
- claim_map: `final-check/claim-map.json`
- claim_map_sha256: `33300c8f96e98312a15a39bc317dc4ae0ee5ad632dcee20ba2616cb1472df60d`
- lean_toolchain: `leanprover/lean4:v4.30.0-rc1`
- lake_manifest_sha256: `b81d814b7d2d2d2821b03ed679324d5e7ec7da674e0a977352d01c88cbe8ccb8`
- generated: `2026-12-02 03:26:41 CST`

| class | count |
|---|---|
| OVERCLAIM | 0 |
| WRONGLY-RETRACTED | 0 |
| WORDING-DRIFT | 0 |
| UNMAPPED | 0 |
| UNJUDGED | 0 |
| MAP-ORPHAN | 0 |
| PROVED | 6 |
| EXTERNAL | 0 |
| NOT-CLAIMED | 1 |

## PROVED (6)

### `nolabel:theorem:8fe74a1afcf4` (theorem) at paper/Frohmanian_Symplectic_Tether_Uniqueness_and_Global_Regularity_2026.tex:97
- title: Master Product Theorem: \texttt{frohmanian\_metriplectic\_system\_canonical\_uniqueness\_and\_global\_regularity\_product\_theorem}
- paper statement: [Master Product Theorem: \texttt{frohmanian\_metriplectic\_system\_canonical\_uniqueness\_and\_global\_regularity\_product\_theorem}] Fix $\kappa>0$. Points $x$ range over Lean's \texttt{T3}, which is $\mathbb{R}^3$ with Lebesgue measure; all integrals are over \texttt{T3}. An orbit point $\omega$ is a field $\omega:\texttt{T3}\to\mathbb{R}^3$ whose coordinates are differentiable at every point, with $\operatorname{div}\omega=0$ everywhere (\texttt{CoadjointOrbit}); a functional is a map $F$ from orbit points to $\mathbb{R}$, and $F+G$ is the pointwise sum. Write $\delta F(\omega)$ for \texttt{FunctionalDerivative}~$F$~$\omega$, $u_\omega$ for \texttt{velocity\_from\_vorticity}~$\omega$, $\P
- Lean `TruthGate.paper_claim_holds`: `TruthGate.paper_claim` axioms ['propext', 'Classical.choice', 'Quot.sound']
- Lean `FrohmanianSymplecticTether.FinalProductTheorem.frohmanian_metriplectic_system_canonical_uniqueness_and_global_regularity_product_theorem`: `∀ {kappa : ℝ}, 0 < kappa → FrohmanianSymplecticTether.FinalProductTheorem.P1_CanonicalFiveStepUniqueness kappa ∧ FrohmanianSymplecticTether.FinalProductTheorem.P2_MetriplecticSplitAndCasimirDamping kappa ∧ FrohmanianSymplecticTether.FinalProductTheorem.P3_QuarticYoungAbsorption kappa ∧ FrohmanianSymplecticTether.FinalProductTheorem.P4_UnconditionalLyapunovCeiling` axioms ['propext', 'Classical.choice', 'Quot.sound']
- acknowledged status sentence at paper/Frohmanian_Symplectic_Tether_Uniqueness_and_Global_Regularity_2026.tex:97 (reviewed, not hidden): ['not proved']: "[Master Product Theorem: <ID> ] Fix $\kappa>0$. Points $x$ range over Lean's <ID> , which is $\mathbb{R}^3$ with Lebesgue measure; all integrals are over <ID> . An orbit point $\omega$ is a field $\om" (reason: 'not proved' is about applying P4 to Navier-Stokes vorticity, which the theorem does not claim; P4 itself (the scalar comparison fact y' <= C y^2 - kappa'' y^3 implies y(t) <= max(y(0), C/kappa'')) is what Lean proves and what the paper states. The sentence marks scope, it does not retract P4.)
- claim-map note: Locked by the main Truth Gate lock (Semantics.lean): paper_claim is an independent transcription of this environment and intended_correspondence (non-rfl) proves it equivalent to formal_claim. The environment's closing sentence says that applying P4 to Navier-Stokes vorticity is not proved; that is a scope statement, acknowledged in reviewed_status_sentences. (2026-12-02: (C1) is rigid-motion equivariance with the real action; orbit points have differentiable coordinates.)

### `prop:p1-class` (proposition) at paper/Frohmanian_Symplectic_Tether_Uniqueness_and_Global_Regularity_2026.tex:113
- title: \texttt{p1\_hypothesis\_class\_nonempty\_iff}
- paper statement: [\texttt{p1\_hypothesis\_class\_nonempty\_iff}] For every $\kappa\in\mathbb{R}$, there is a map $B$ satisfying all hypotheses of (P$_1$)(a) if and only if $\mathcal{T}_\kappa$ satisfies (C2) and (Pol).
- Lean `TruthGateRest.paper_claim_p1class_holds`: `TruthGateRest.paper_claim_p1class` axioms ['propext', 'Classical.choice', 'Quot.sound']
- Lean `FrohmanianSymplecticTether.FinalProductTheorem.p1_hypothesis_class_nonempty_iff`: `∀ {kappa : ℝ}, (∃ B, (∀ (ω : ArnoldGeometric.CoadjointOrbit) (F G : FrohmanianTether.Functional), B ω F G = B ω G F) ∧ FrohmanianTether.InvariantUnderCoadjointAction B ∧ FrohmanianTether.DegenerateWRTKineticEnergy B ∧ FrohmanianTether.ProducesControllableNegativeFeedback kappa B ∧ FrohmanianTether.SaturatesTetherQuadratic kappa B ∧ FrohmanianTether.Polarizes B ∧ FrohmanianTether.Polarizes (FrohmanianTether.TetherKernel kappa)) ↔ FrohmanianTether.DegenerateWRTKineticEnergy (FrohmanianTether.TetherKernel kappa) ∧ FrohmanianTether.Polarizes (FrohmanianTether.TetherKernel kappa)` axioms ['propext', 'Classical.choice', 'Quot.sound']
- claim-map note: Locked by additional lock remaining-theorems, claim p1class. For every kappa in R, as in Lean. Nonemptiness or emptiness of the class is NOT claimed; C1 is rigid-motion equivariance with the real action (Remark rem:c1-open).

### `prop:pol-zero` (proposition) at paper/Frohmanian_Symplectic_Tether_Uniqueness_and_Global_Regularity_2026.tex:116
- title: \texttt{p1\_class\_and\_polarization}
- paper statement: [\texttt{p1\_class\_and\_polarization}] For every $\kappa\in\mathbb{R}$: $\mathcal{T}_\kappa$ satisfies (Pol) if and only if $\mathcal{T}_\kappa(\omega,F,G)=0$ for all $\omega,F,G$; and there is a map $B$ satisfying all hypotheses of (P$_1$)(a) if and only if $\mathcal{T}_\kappa(\omega,F,G)=0$ for all $\omega,F,G$.
- Lean `TruthGateRest.paper_claim_polzero_holds`: `TruthGateRest.paper_claim_polzero` axioms ['propext', 'Classical.choice', 'Quot.sound']
- Lean `FrohmanianSymplecticTether.P1ClassEmptiness.p1_class_and_polarization`: `∀ {kappa : ℝ}, (FrohmanianTether.Polarizes (FrohmanianTether.TetherKernel kappa) ↔ FrohmanianTether.TetherKernel kappa = 0) ∧ ((∃ B, (∀ (ω : ArnoldGeometric.CoadjointOrbit) (F G : FrohmanianTether.Functional), B ω F G = B ω G F) ∧ FrohmanianTether.InvariantUnderCoadjointAction B ∧ FrohmanianTether.DegenerateWRTKineticEnergy B ∧ FrohmanianTether.ProducesControllableNegativeFeedback kappa B ∧ FrohmanianTether.SaturatesTetherQuadratic kappa B ∧ FrohmanianTether.Polarizes B ∧ FrohmanianTether.Polarizes (FrohmanianTether.TetherKernel kappa)) ↔ FrohmanianTether.TetherKernel kappa = 0)` axioms ['propext', 'Classical.choice', 'Quot.sound']
- claim-map note: Locked by additional lock remaining-theorems, claim polzero. For every kappa in R: T_kappa satisfies (Pol) iff T_kappa = 0, and the class of (P1)(a) (equivariant rigid-motion (C1)) is nonempty iff T_kappa = 0. Neither T_kappa = 0 nor T_kappa != 0 is proved or claimed.

### `thm:casimir` (theorem) at paper/Frohmanian_Symplectic_Tether_Uniqueness_and_Global_Regularity_2026.tex:203
- title: Casimir non-degeneracy of $\mathcal{K}_{\mathrm{FT}}$
- paper statement: [Casimir non-degeneracy of $\mathcal{K}_{\mathrm{FT}}$] Let $\kappa>0$. Points $x$ range over \texttt{T3}, which is $\mathbb{R}^3$ with Lebesgue measure, and all integrals are over \texttt{T3}. For fields $\omega,v,w:\texttt{T3}\to\mathbb{R}^3$ write $P_{\delta C}^\perp v(x)=v(x)-\frac{\langle v(x),\omega(x)\rangle}{\|\omega(x)\|^2}\,\omega(x)$ if $\omega(x)\neq0$ and $P_{\delta C}^\perp v(x)=v(x)$ if $\omega(x)=0$; $\mathcal{K}_{\mathrm{FT}}(v,w;\omega)=\int\|\omega(x)\|^2\langle P_{\delta C}^\perp v(x),P_{\delta C}^\perp w(x)\rangle\,dx$; $d_{\mathrm{FT}}(\kappa,\omega,v,x)=-\kappa\|\omega(x)\|^2\|P_{\delta C}^\perp v(x)\|^2$; and $\omega_{\mathrm{KKS}}(\omega)(v,w)=\int\langle\omega(x),v(
- Lean `TruthGateRest.paper_claim_casimir_holds`: `TruthGateRest.paper_claim_casimir` axioms ['propext', 'Classical.choice', 'Quot.sound']
- Lean `FrohmanianSymplecticTether.PaperStatements.casimir_nondegeneracy`: `∀ {κ : ℝ}, 0 < κ → (∀ (ω : NavierStokes3D.VorticityField) (v : NavierStokes3D.VelocityField), FrohmanianSymplecticTether.CasimirCoupling.casimirPerp ω (FrohmanianSymplecticTether.CasimirCoupling.casimirPerp ω v) = FrohmanianSymplecticTether.CasimirCoupling.casimirPerp ω v) ∧ (∀ (ω : NavierStokes3D.VorticityField) (v w : NavierStokes3D.VelocityField) (x : NavierStokes3D.T3), Inner.inner ℝ (FrohmanianSymplecticTether.CasimirCoupling.casimirPerp ω v x) (w x) = Inner.inner ℝ (v x) (FrohmanianSymplecticTether.CasimirCoupling.casimirPerp ω w x)) ∧ (∀ (ω : NavierStokes3D.VorticityField) (c : NavierStokes3D.VelocityField) (lam : NavierStokes3D.T3 → ℝ), (∀ (x : NavierStokes3D.T3), c x = lam x • ω x) ` axioms ['propext', 'Classical.choice', 'Quot.sound']
- claim-map note: Locked by additional lock remaining-theorems, claim casimir; P_{delta C}^perp is casimirPerp (CasimirCoupling.lean), items 1-4 transcribed independently.

### `thm:polarization` (theorem) at paper/Frohmanian_Symplectic_Tether_Uniqueness_and_Global_Regularity_2026.tex:218
- title: Polarization from diagonal agreement: \texttt{uniqueness\_of\_tether\_by\_polarization}
- paper statement: [Polarization from diagonal agreement: \texttt{uniqueness\_of\_tether\_by\_polarization}] Let $\kappa\in\mathbb{R}$. If $B$ agrees with $T=\texttt{TetherKernel}\,\kappa$ on the diagonal ($B(\omega,F,F)=T(\omega,F,F)$ for every $\omega,F$) and both $B$ and $T$ satisfy the polarization identity $2B(\omega,F,G)=B(\omega,F+G,F+G)-B(\omega,F,F)-B(\omega,G,G)$ (and likewise for $T$), then $B(\omega,F,G)=T(\omega,F,G)$ for every $\omega,F,G$. The class of forms satisfying symmetry, C1--C3, saturation and polarization (with polarization of \texttt{TetherKernel}\,$\kappa$) is nonempty if and only if \texttt{TetherKernel}\,$\kappa$ satisfies C2 and polarizes (\texttt{p1\_hypothesis\_class\_nonempty\_i
- Lean `TruthGateRest.paper_claim_polarization_holds`: `TruthGateRest.paper_claim_polarization` axioms ['propext', 'Classical.choice', 'Quot.sound']
- Lean `FrohmanianSymplecticTether.PaperStatements.polarization_from_diagonal_agreement`: `∀ {kappa : ℝ}, (∀ (B : ArnoldGeometric.CoadjointOrbit → FrohmanianTether.Functional → FrohmanianTether.Functional → ℝ), FrohmanianTether.SaturatesTetherQuadratic kappa B → FrohmanianTether.Polarizes B → FrohmanianTether.Polarizes (FrohmanianTether.TetherKernel kappa) → ∀ (ω : ArnoldGeometric.CoadjointOrbit) (F G : FrohmanianTether.Functional), B ω F G = FrohmanianTether.TetherKernel kappa ω F G) ∧ ((∃ B, (∀ (ω : ArnoldGeometric.CoadjointOrbit) (F G : FrohmanianTether.Functional), B ω F G = B ω G F) ∧ FrohmanianTether.InvariantUnderCoadjointAction B ∧ FrohmanianTether.DegenerateWRTKineticEnergy B ∧ FrohmanianTether.ProducesControllableNegativeFeedback kappa B ∧ FrohmanianTether.SaturatesTethe` axioms ['propext', 'Classical.choice', 'Quot.sound']
- claim-map note: Locked by additional lock remaining-theorems, claim polarization. For every kappa in R, as in Lean. The added clause 'here C1 is the rigid-motion equivariance (C1)' matches InvariantUnderCoadjointAction (real rigid-motion action), 2026-12-02.

### `thm:young` (theorem) at paper/Frohmanian_Symplectic_Tether_Uniqueness_and_Global_Regularity_2026.tex:225
- title: Young absorption step, \texttt{youngs\_absorption\_elimination}
- paper statement: [Young absorption step, \texttt{youngs\_absorption\_elimination}] Let $C_{\mathrm{CZ}}=\texttt{CalderonZygmundConstant3D}$, which equals $3/2$ (\texttt{CalderonZygmundConstant3D\_eq\_three\_halves}), and let $\kappa\in\mathbb{R}$. For real $M, I_4, I_6, \|\phi\|, C_{\mathrm{abs}}$ with $I_6\ge0$, if $4C_{\mathrm{CZ}}MI_4\le\frac{\kappa}{4}I_6+C_{\mathrm{abs}}M^3\|\phi\|^{3/2}$ then \begin{equation} 4C_{\mathrm{CZ}}MI_4-\kappa I_6\le C_{\mathrm{abs}}M^3\|\phi\|^{3/2}-\tfrac34\kappa I_6. \end{equation} The Young bound itself is a hypothesis; no Navier--Stokes estimate is derived from it here.
- Lean `TruthGateRest.paper_claim_young_holds`: `TruthGateRest.paper_claim_young` axioms ['propext', 'Classical.choice', 'Quot.sound']
- Lean `AnalyticPipeline.youngs_absorption_elimination`: `∀ {kappa : ℝ} (M I₄ I₆ phi_norm C_abs : ℝ), 0 ≤ I₆ → 4 * FrohmanianTether.CalderonZygmundConstant3D * M * I₄ ≤ kappa / 4 * I₆ + C_abs * (M ^ 3 * phi_norm ^ (3 / 2)) → 4 * FrohmanianTether.CalderonZygmundConstant3D * M * I₄ - kappa * I₆ ≤ C_abs * (M ^ 3 * phi_norm ^ (3 / 2)) - 3 / 4 * kappa * I₆` axioms ['propext', 'Classical.choice', 'Quot.sound']
- claim-map note: Locked by additional lock remaining-theorems, claim young; C_CZ = CalderonZygmundConstant3D = 3/2, kappa in R, as in Lean.

## NOT-CLAIMED (1)

### `rem:c1-open` (remark) at paper/Frohmanian_Symplectic_Tether_Uniqueness_and_Global_Regularity_2026.tex:119
- title: Status of (C1) and of the hypothesis class of (P$_1$)(a)
- paper statement: [Status of (C1) and of the hypothesis class of (P$_1$)(a)] (C1) is equivariance under the rigid motions of $\mathbb{R}^3$, $g\cdot\omega(x)=R\,\omega(R^{-1}(x-a))$ with $R\in SO(3)$; this is the coadjoint action of $\mathrm{SDiff}$ restricted to the rigid motions, and the action of all of $\mathrm{SDiff}$ is not formalized. Orbit points are required to have differentiable coordinates so that rigid motions map orbit points to orbit points. The Lean development contains no proof that $\mathcal{T}_\kappa(\omega,F,G)=0$ for all $\omega,F,G$ and none that $\mathcal{T}_\kappa(\omega,F,G)\neq0$ for some $\omega,F,G$: $\delta F(\omega)$ is chosen by \texttt{Classical.choose} among G\^ateaux represen
- claim-map note: Status remark: (C1) is rigid-motion equivariance (the SDiff coadjoint action restricted to rigid motions; all of SDiff is not formalized); neither T_kappa = 0 nor T_kappa != 0 is proved, so emptiness or nonemptiness of the (P1)(a) class is not claimed. Claims nothing proved.

## Scope

This check compares recorded paper-vs-Lean alignments, kernel status (sorryAx, non-standard axioms, def vs theorem) and status wording. Whether a Lean statement says what the English says is a human judgment, recorded in the claim map with pinned hashes of both sides; the tool detects any later change on either side and halts. It cannot recover unwritten intent.
