# `frohmanian-symplectic-tether-regularity` — The Frohmanian Symplectic Tether: Canonical 5-Step Uniqueness on Divergence-Free Vorticity Fields on $\mathbb{R}^3$, Metriplectic Structure, and Conditional Global Regularity in Lean 4

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25374373.svg)](https://doi.org/10.5281/zenodo.25374373) [![Lean certificate](https://github.com/BenFrohman/frohmanian-symplectic-tether-regularity/actions/workflows/certify.yml/badge.svg?branch=main)](https://github.com/BenFrohman/frohmanian-symplectic-tether-regularity/actions/workflows/certify.yml) [![Kernel certificate](https://github.com/BenFrohman/frohmanian-symplectic-tether-regularity/actions/workflows/kernel-certificate.yml/badge.svg?branch=main)](https://github.com/BenFrohman/frohmanian-symplectic-tether-regularity/actions/workflows/kernel-certificate.yml) [![Layout and headers](https://github.com/BenFrohman/frohmanian-symplectic-tether-regularity/actions/workflows/layout.yml/badge.svg?branch=main)](https://github.com/BenFrohman/frohmanian-symplectic-tether-regularity/actions/workflows/layout.yml) [![Lean header](https://github.com/BenFrohman/frohmanian-symplectic-tether-regularity/actions/workflows/lean-header.yml/badge.svg?branch=main)](https://github.com/BenFrohman/frohmanian-symplectic-tether-regularity/actions/workflows/lean-header.yml) [![truth-gate](https://github.com/BenFrohman/frohmanian-symplectic-tether-regularity/actions/workflows/truth-gate.yml/badge.svg?branch=main)](https://github.com/BenFrohman/frohmanian-symplectic-tether-regularity/actions/workflows/truth-gate.yml) [![License: Apache-2.0](https://img.shields.io/badge/License-Apache%202.0-blue.svg)](LICENSE) [![ORCID](https://img.shields.io/badge/ORCID-0009--0006--7068--3718-brightgreen.svg)](https://orcid.org/0009-0006-7068-3718)

Author: [Benjamin Stanley Frohman](https://orcid.org/0009-0006-7068-3718) (ORCID 0009-0006-7068-3718). Licensed under [Apache-2.0](LICENSE); see [NOTICE](NOTICE) and [CITATION.cff](CITATION.cff). Zenodo DOI: [10.5281/zenodo.25374373](https://doi.org/10.5281/zenodo.25374373).


## Current official CI kernel certificate

[certificates/kernel-certificate-run48290161936-02ecd5ac/](certificates/kernel-certificate-run48290161936-02ecd5ac/) holds the unmodified CI artifact from [run 48290161936](https://github.com/BenFrohman/frohmanian-symplectic-tether-regularity/actions/runs/48290161936) on commit `02ecd5ac` (main), whose Lean sources match this branch. Quoted from its files:
- `lean-toolchain: leanprover/lean4:v4.30.0-rc1`
- `Build completed successfully (2775 jobs).`
- `RESULT: 0 hits`
- `AUDIT PASS: 650 theorems in 25 modules depend only on propext, Classical.choice, Quot.sound (or on no axioms)`
- `RESULT: 27 of 27 modules replayed through the kernel, 0 failures`

The earlier certificate files in `certificates/` (run 43937880141) are kept unchanged as history.

## Kernel certificate

[certificates/CERTIFICATE.md](certificates/CERTIFICATE.md): commit `c75337f`, `leanprover/lean4:v4.30.0-rc1`. `lake build` passes; the sorry/axiom scan finds 0 hits; **595 theorems depend only on `propext`, `Classical.choice`, `Quot.sound`**; 22 of 22 modules replayed through the kernel, 0 failures ([CI run](https://github.com/BenFrohman/frohmanian-symplectic-tether-regularity/actions/runs/43937880141)).

**Author:** Benjamin Stanley Frohman ([ORCID: 0009-0006-7068-3718](https://orcid.org/0009-0006-7068-3718))  
**Zenodo DOI (v1.3.1):** [`10.5281/zenodo.25374373`](https://doi.org/10.5281/zenodo.25374373) | **Concept DOI:** [`10.5281/zenodo.23652842`](https://doi.org/10.5281/zenodo.23652842) | **v1.0.0 DOI:** [`10.5281/zenodo.23652843`](https://doi.org/10.5281/zenodo.23652843)  
**License:** Apache-2.0 (`Copyright (c) 2026 Benjamin Stanley Frohman`)  
**Toolchain:** `leanprover/lean4:v4.30.0-rc1` + Mathlib 4 (`2775` build jobs; **573 `theorem`/`lemma` declarations in source across 26 modules** (comment-aware count); `AxiomAudit.lean` reports 650 compiled theorem constants, all using only `[propext, Classical.choice, Quot.sound]`; **0 `sorry`**)  
**Paper PDF:** [`Frohmanian_Symplectic_Tether_Uniqueness_and_Global_Regularity_2026.pdf`](Frohmanian_Symplectic_Tether_Uniqueness_and_Global_Regularity_2026.pdf)

---

## The Model: Velocity-Slot Tether (`VelocityTether.lean`)

The tether is `TetherKernelVel`: it projects the velocity slot $\operatorname{curl}(\delta F/\delta\omega)$ transverse to $u$. The older ψ-slot forms (`TetherKernel` and results built on it) are scaffolding: C2 fails for them (`shear_C2_fails`). They still compile and are marked as scaffolding in their docstrings. `FieldMetriplectic.lean` already uses the velocity slot.

Assumptions of each result:
- Unconditional: symmetry `tetherKernelVel_comm`, quadratic form `tetherKernelVel_quadratic_form`, sign `tetherKernelVel_diag_nonpos` (κ ≥ 0), `velPointwiseDensity_strict_neg`, C3 `tetherKernelVel_C3`, `tetherKernelVel_feedbackAtMost`, `metriplecticPairingVel_diag`, `tetheredBracketVel_energy`.
- C2 (`tetherKernelVel_C2_at`, `tetherKernelVel_degenerate`): assumes `KineticEnergyCurlIdentity` (hcurl: $\operatorname{curl}(\delta H/\delta\omega)=u$) and integrability.
- Polarization (`tetherKernelVel_polarizes_at`, `tetherKernelVel_polarizes`): assumes additivity of the projected slot and integrability.
- Uniqueness (`uniqueness_vel`): C1–C3 with `FeedbackAtMostVel`, plus polarization hypotheses.
- Non-uniqueness (`c1_c3_not_unique_vel`, `c1_c3_not_unique_vel_of_curl`): assumes C1 of `TetherKernelVel`, C2 (or hcurl) and `hne` (some $\omega,F$ with nonzero pairing).
- Scaling (`velSlot_scale`, `step2_degree_vel`, `step5_tetherKernelVel`): assume scale invariance of $\delta F/\delta\omega$.
- Product theorem `velocity_tether_product_theorem`: assumes κ ≥ 0; gives P1Vel ∧ P2Vel ∧ P3 ∧ P4.

**Not proved:** hcurl itself. `FunctionalDerivative` is a `Classical.choose` of a non-unique Gâteaux representative, and the repo has no Biot–Savart Gâteaux calculus, so it stays a named hypothesis. `hne` likewise needs an explicit functional derivative and stays a hypothesis. None of this claims regularity for plain Navier–Stokes.

## Supporting Facts (unconditional)

Attained-maximum ⇒ `BddAbove` and sup-norm equality; Bochner and polar Pythagoras identities, now *derived* from `HasDerivAt` along coordinate lines (`Stage6Calculus.lean`); the near/far cutoff absorption algebra; Burgers-strain exclusion on 𝕋³; the comparison-ODE ceiling; and a genuinely non-constant exact periodic shear Beltrami mode `e^{-4π²νt}(sin 2πz, cos 2πz, 0)` checked component-wise.

## What Is Proved (`FinalProductTheorem.lean`, ψ-slot scaffolding, status as of 2026-10-30)

The theorem `frohmanian_metriplectic_system_canonical_uniqueness_and_global_regularity_product_theorem` proves `P₁ ∧ P₂ ∧ P₃ ∧ P₄` with `0 sorry` and only the standard axioms `[propext, Classical.choice, Quot.sound]`. The tether strength $\kappa$ is a parameter. The theorem takes the single hypothesis $0<\kappa$. Each conjunct says exactly the following.

**P₁ (the tether kernel from saturation and polarization).** (a) A form $B$ that satisfies symmetry, (C1)–(C3), quadratic saturation $B(\omega,F,F)=\mathcal{T}_\kappa(\omega,F,F)$ and polarization, with $\mathcal{T}_\kappa$ = `TetherKernel κ` also polarizing, equals $\mathcal{T}_\kappa$. (b) The same holds from saturation and polarization alone (`uniqueness_of_saturation_and_polarization`), so (Sym) and (C1)–(C3) are not used in (a). (c) A form given by a kernel density $\alpha(\omega,x)=-\kappa\|\omega(x)\|^2$ equals $\mathcal{T}_\kappa$. (d) If $c\neq0$, $\omega'(x)=c\,\omega(x)$ and $\delta F$, $\delta G$ take the same value at $\omega'$ and $\omega$, then $\mathcal{T}_\kappa(\omega',F,G)=c^2\mathcal{T}_\kappa(\omega,F,G)$. The class of forms in (a) is nonempty if and only if $\mathcal{T}_\kappa$ satisfies (C2) and polarizes (`p1_hypothesis_class_nonempty_iff`). (C1) is equivariance under the rigid motions $g=(R,a)$ of $\mathbb{R}^3$, $R\in SO(3)$: $B(g\cdot\omega,g_*F,g_*G)=B(\omega,F,G)$ with $(g\cdot\omega)(x)=R\,\omega(R^{-1}(x-a))$ (`CoadjointAction`) and $(g_*F)(\eta)=F(g^{-1}\cdot\eta)$; orbit points have differentiable coordinates so that rigid motions act on them. The action of all of SDiff is not formalized. The class in (a) is nonempty if and only if $\mathcal{T}_\kappa=0$ (`p1_class_and_polarization`); neither $\mathcal{T}_\kappa=0$ nor $\mathcal{T}_\kappa\neq0$ is proved, so whether the class is empty or nonempty is not decided and is not claimed. The Master Product Theorem (P₁)–(P₄) is the main Truth Gate lock; the paper's other theorems (Casimir non-degeneracy, polarization, the two (P₁)(a) class propositions, Young absorption) are the additional lock `remaining-theorems` in `SemanticsRest.lean` (`TRUTH_GATE.md`).

**P₂ (metriplectic structure).** The tethered bracket is metriplectic, not Lie–Poisson. Its antisymmetric KKS part is skew and satisfies the cyclic Jacobi identity (`kksSymplecticForm_skew`, `kksPointwise_cyclic_jacobi_identity`; on trigonometric-polynomial fields, `jacF_eq_zero` in `FieldMetriplectic.lean`). Its tether part is symmetric (`tetF_symm`), degenerate in the energy direction $dH=u$ (`tetF_energy_left`, `tetF_energy_right`), and nonpositive on every real field when $\kappa w\ge0$ (`dissF_nonpos`). It is strictly negative at points where $\omega\neq0$ and the transverse projection is nonzero. The full bracket does not satisfy Jacobi. At $u=(\sin x,0,0)$ the mixed cyclic sum has coefficient $\tfrac32\kappa w\neq0$ (`shearX_mixed_ne_zero`). At $u=(\sin y,0,0)$ with the divergence-free triple $(0,0,\sin x)$ the coefficient is $\tfrac{3i}{8}\kappa w\neq0$ (`shearY_transverse_ne_zero`). The lemma `tethered_jacobi_identity_conditional` derives Jacobi from its hypotheses `hident` and `hvanish` and does not prove them. A Casimir/entropy degeneracy for the classical part is not proved.

**P₃ (Young absorption).** With $\varepsilon=\kappa/4$, the quartic stretching term is absorbed by $-\kappa I_6$, which leaves $-\tfrac34\kappa I_6$. At an attained spatial maximum of $\|\omega\|$, the 3D polar Pythagoras / Bochner identity and the near/far Biot–Savart cutoff algebra absorb near-field stretching into the viscous term $-\nu M^2\|\nabla\xi\|^2$. The Sobolev/Hölder constant enters as an explicit parameter $C_{\mathrm{Sob}}>0$ with $(\int 1)^{1/3}\le C_{\mathrm{Sob}}$; it is not fixed to a placeholder value. $\kappa$ is a free parameter with $0<\kappa$. The constant $C_{\mathrm{CZ}}(3)=\tfrac{3}{8\pi}\cdot4\pi=\tfrac32$ is a separate fact (`CalderonZygmundConstant3D_eq_three_halves`); results that need $\kappa=C_{\mathrm{CZ}}$ take it as the hypothesis `hκCZ`. Step 4 (`step4_coefficient`) proves that feedback at any strength $k>0$ makes the diagonal of $B$ nonpositive. These are algebraic and pointwise facts. They do not bound any solution of a PDE.

**P₄ (ODE ceiling).** Every differentiable $y$ on $[0,\infty)$ with $y'\le Cy^2-\kappa''y^3$ ($C,\kappa''>0$) satisfies $y(t)\le\max(y(0),C/\kappa'')$. This is a fact about real functions. That the vorticity of an actual flow obeys this inequality is not proved.

**Global regularity for general data is conditional.** `global_regularity_for_NS` (`GlobalRegularity.lean`, and in the same form in `ClosureBlueprint.lean`) proves that a smooth, divergence-free, finite-energy $u_0$ with $\nu>0$ has a global smooth solution, unique among admissible smooth solutions. It takes four hypotheses:
- `w : KatoLocalWitness`, a local-existence witness. It gives $T^\ast>0$.
- `hRiccati : FrohmanianTetherBound`, a time-uniform bound on $\|\omega\|_\infty$. It is used through its finite-horizon consequence `PhysicalFiniteTimeVorticityBound`, which gives $\int_0^T\|\omega\|_\infty<\infty$ for every $T$. Both are open.
- `hcrit : PhysicalBKMContinuationCriterionFor`, the Beale–Kato–Majda continuation criterion: if $T^\ast$ is finite, $\|\omega\|_\infty$ is not integrable on $[0,T^\ast]$. Classical, not formalized here.
- `huniq : KatoUniquenessOnExistenceTimes`, local uniqueness. Classical, not formalized here.

$T^\ast=\infty$ is derived from $T^\ast>0$, `hcrit` and the integrability (`NavierStokes3D.Tstar_eq_top_of_bkm`).

These hypotheses are discharged only at $u_0\equiv0$. **Model caveat:** the spatial type `T3` is `EuclideanSpace ℝ (Fin 3)`, i.e. $\mathbb{R}^3$ with Lebesgue measure, not the torus. The finite-energy hypothesis $\int_{\mathbb{R}^3}\|u_0\|^2<\infty$ fails for every nonzero $\mathbb{Z}^3$-periodic field, so `global_regularity_for_NS` does not model genuine periodic data (code comments saying that smooth data on $\mathbb{T}^3$ are automatically integrable are wrong in this encoding). Nothing in this repository proves global regularity for plain 3D Navier–Stokes, and nothing here solves the Clay Millennium Problem.

**Named hypotheses.** Every open analytic hypothesis is a named `Prop` taken as an explicit argument:
- Finite-horizon vorticity control, the form Clay statement (B) needs. (B) asks for smoothness on $[0,\infty)$ with bounded energy, not for a bound on $\|\omega(t)\|_\infty$ uniform in $t$.
  - `TetheredLyapunov.FiniteTimeVorticityBound u₀ ν`: for every $T\ge0$ there is $C(T)$ with $\sup_{t\in[0,T]}\|\omega(t)\|_\infty\le C(T)$, and $t\mapsto\|\omega(t)\|_\infty$ is continuous. `PhysicalFiniteTimeVorticityBound u₀ ν` is the same on `IsPhysicalNSSolution` paths. Open.
  - `TetheredLyapunov.BKMIntegrability u₀ ν` and `PhysicalBKMIntegrability u₀ ν`: $\int_0^T\|\omega\|_\infty\,dt<\infty$ for every $T$. Open.
  - Proved bridges: `finiteTimeVorticityBound_of_uniform`, `physicalFiniteTimeVorticityBound_of_uniform` (uniform ⇒ finite-horizon) and `bkmIntegrability_of_finiteTime`, `physicalBKMIntegrability_of_finiteTime` (finite-horizon ⇒ BKM integrability).
  - BKM step. `NavierStokes3D.beale_kato_majda` takes `LocalExistenceTime u ν` ($T^\ast>0$), `BKMContinuationCriterion u ν`, `PathBKMIntegrable u` and `SmoothBelowTstar u ν`, and proves smoothness for all $t\ge0$. $T^\ast=\infty$ is derived from the first three (`Tstar_eq_top_of_bkm`), and the integrability is needed: `bkm_criterion_without_integrability_not_top` exhibits $T^\ast=1$, $f(t)=1/t$ satisfying the criterion and $T^\ast>0$ with $T^\ast\ne\infty$. `BKMContinuationCriterion`, `SmoothBelowTstar` and `LocalExistenceTime` are named `Prop`s; the first two are classical and not formalized here. The u₀-level versions are `BKMContinuationCriterionFor`, `PhysicalBKMContinuationCriterionFor` and `SmoothBelowTstarFor`.
  - Theorems through this BKM step: `global_regularity` (`FiniteTimeVorticityBound`), `global_regularity_of_bkmIntegrability` (`BKMIntegrability`), `global_regularity_of_bkm_uniqueness` and both `global_regularity_for_NS` (`PhysicalFiniteTimeVorticityBound`, with `KatoUniquenessOnExistenceTimes`), `AnalyticPipeline.bkm_regularity_pipeline`, `ClosureBlueprint.beale_kato_majda_criterion`, `regularity_from_riccati_majorant` and `type_composition_sequence`.
  - Scaffolding that does not use integrability: `beale_kato_majda_scaffold` takes `TstarIsTop u ν` and `SmoothBelowTstar u ν`; `beale_kato_majda_scaffold_integrability_unused` proves its conclusion from those two alone. `global_regularity_scaffold` and `ClosureBlueprint.continuation_under_global_existence` take `TstarIsTop` for every path. `global_regularity_of_restart`, `global_regularity_of_kato_estimates` and `global_regularity_of_constructions_conditional` derive $T^\ast=\infty$ from `KatoUniformRestart u₀ ν τ` alone (`Tstar_top_of_restart_without_vorticity_bound`), so their vorticity hypothesis is not used for global existence.
- Stronger uniform variants, kept: `TetheredLyapunov.UniformVorticityCeiling u₀ ν`, `PhysicalUniformVorticityCeiling u₀ ν` and `PhysicalVorticityCubicRate u₀ ν`. `FrohmanianTetherBound` and `FrohmanianTetherRate` imply the physical versions (`physicalUniformVorticityCeiling_of_tetherBound`, `physicalVorticityCubicRate_of_tetherRate`). `global_regularity_of_constructions_conditional` takes `PhysicalVorticityCubicRate`. A cubic sink $M'\le CM^2-\kappa''M^3$ on $[0,\infty)$ yields a uniform ceiling $\max(M(0),C/\kappa'')$, which the theorem converts to the finite-horizon form before use. These bounds are open.
- `ClosureBlueprint.RiccatiMajorantExists u₀ ν` (`type_composition_sequence`): a majorant $y$ on $[0,\infty)$ obeying the cubic Riccati inequality. It is kept in this form because the majorant ODE is stated on $[0,\infty)$. Open.
- `NavierStokes3D.PointwiseStrainSupBound u ω C x`: `‖∇u(x)‖ ≤ C‖ω‖_∞`. This is false in general: Calderón–Zygmund fails at $p=\infty$. `strain_sup_le_of_CZ`, `convective_norm_le_of_CZ`, `stretching_inner_le`, `stretching_inner_le_at_max`, `stretching_quartic_le`, `calderon_zygmund_stretching_bound` and `ConjecturedUnmodifiedTetherPairing` are conditional on a bound that is false in general.
- `FrohmanianTether.GateauxRepresentativeUnique F ω dH` and `FrohmanianTether.StreamFunctionRepresentative ω` (scaffolding) are false. A Gâteaux representative is tested only through integrals $\int\langle\delta,\varepsilon\rangle$, so changing it on a Lebesgue-null set gives another representative: `not_gateauxRepresentativeUnique` proves $\neg$`GateauxRepresentativeUnique F ω dH` whenever `dH` is a representative, and `not_streamFunctionRepresentative` proves $\neg$`StreamFunctionRepresentative ω` for every $\omega$. Also, if $\omega$ is not differentiable everywhere, every field is a representative (`isGateauxRepresentative_of_not_differentiable`). The model space is `NavierStokes3D.T3 = EuclideanSpace ℝ (Fin 3)`, that is $\mathbb{R}^3$, not the torus.
- Regular representatives (`GateauxRepresentative.lean`): `RegularField` (continuous, differentiable, divergence-free, $L^2$) and `RegularRep`. Two regular representatives at a differentiable $\omega$ are equal (`regularRep_unique`, proved). `RegularFunctionalDerivative` is the choice among regular representatives (`regularFunctionalDerivative_eq`, proved). `KineticEnergyCurlIdentityReg ω` ($\operatorname{curl}(\delta H/\delta\omega)=u$ for that derivative) follows from the named `Prop` `RegularStreamRepresentative ω`: there is a regular representative $\psi$ of the kinetic energy at $\omega$ with $\operatorname{curl}\psi=u$ (`kineticEnergyCurlIdentityReg_of_regularStream`). `RegularStreamRepresentative` is the remaining $\mathbb{R}^3$ Biot–Savart fact (integration by parts and decay for the real-space Biot–Savart integral) and is not proved here. `KineticEnergyCurlIdentity` (choice over all representatives) remains a named hypothesis of C2, uniqueness, Step 5 and `velocity_tether_product_theorem`.

---

## Modules (650 compiled theorem constants as reported by `AxiomAudit.lean`, `0 sorry`)

| Module | Key Declarations | Status | Mathematical Content |
|---|---|---|---|
| `FinalProductTheorem.lean` | `frohmanian_metriplectic_system_canonical_uniqueness_and_global_regularity_product_theorem`, `vorticity_sup_norm_eq_of_isSpatialMax`, `polar_pythagoras_3d_sum`, `bochner_laplacian_3d_identity`, `concrete_bochner_polar_viscous_damping_at_max`, `beltrami_casimir_projection_zero`, `nonzero_smooth_ns_solution_exists`, `near_field_stretching_absorbed_by_viscous_direction_damping`, `constantin_fefferman_near_far_cutoff_bridge` | **PROVED (Unconditional, 26 theorems)** | Master 4-conjunct product theorem ($P_1 \wedge P_2 \wedge P_3 \wedge P_4$), KKS skew-symmetry and cyclic Jacobi identity for the classical part, Stage 2 `BddAbove`/`sSup` pinning, Stage 3 concrete 3D vector Bochner–polar identities, Stage 4 Beltrami Casimir projection vanishing & non-zero smooth NS flow inhabitation (`u_0 = c \neq 0`), and Stage 5 Constantin–Fefferman near/far cutoff bridge. |
| `ForMathlib/Projection.lean` | `orthogonalProjectionOrthogonal`, idempotence, self-adjointness, kernel characterization | **PROVED (Unconditional, 7 theorems)** | Pointwise orthogonal projection $P_w^\perp v = v - \frac{\langle v,w\rangle}{\|w\|^2}w$ onto $w^\perp$. |
| `ArnoldGeometric.lean` | `BiotSavart`, `KineticEnergyHamiltonian`, `classical_bracket_reproduces_Euler`, `RigidMotion`, `CoadjointAction`, `div_rigidVal` | **PROVED (Unconditional, 62 theorems)** | Lie–Poisson bracket on divergence-free vorticity fields on $\mathbb{R}^3$ and Biot–Savart Gâteaux derivative. |
| `SymplecticTether.lean` | `CalderonZygmundConstant3D_eq_three_halves`, `kappa_pos_of_eq_CZ`, `tetherPointwiseDensity_nonpos`, `tetherPointwiseDensity_strict_neg_of_noncasimir`, `tetherKernel_diagonal_nonpos`, `tetherKernel_strict_neg_of_orthogonal_component`, `tetherKernel_nondegenerate_on_casimir_defect` | **PROVED (Unconditional, 37 theorems)** | Construction of $\mathcal{K}_{\mathrm{FT}}$, exact Casimir conservation ($P_{\delta C}^\perp \omega = 0$), diagonal non-positivity, and **strict negativity on every non-Casimir transverse perturbation** $P_{\delta C}^\perp v \neq 0$ where $\omega \neq 0$. |
| `Uniqueness.lean` | `uniqueness_of_minimal_tether`, `uniqueness_of_minimal_symmetric_tether`, `uniqueness_of_kernel_density`, `uniqueness_of_kernel_density_fun`, `tetherKernel_has_canonical_density`, `step2_degree_of_ne_zero`, `step5_higher_order` | **PROVED (Unconditional, 19 theorems)** | 5-step canonical classification proving $\mathcal{K}_{\mathrm{FT}}$ is the unique minimal-degree (degree 2 in $\omega$) Casimir-preserving symmetric metriplectic kernel up to $\kappa > 0$. |
| `AnalyticPipeline.lean` | `youngs_absorption_elimination`, `holder_I4`, `comparison_ode_stability`, `comparison_ode_nonneg` | **PROVED (Unconditional, 14 theorems)** | Quartic $4 = 4$ Young absorption ($p = 4/3, q = 4$) cancelling $C_{\mathrm{CZ}}|\omega|^3$ into $-\frac{\nu}{3}|\omega|^2 - \frac{\kappa}{4}|\omega|^6$, and ODE comparison ceiling. |
| `TetheredLyapunov.lean` | `hasDerivAt_quartic_tether_weight`, `quartic_weight_source_eq`, `riccati_ceiling_of_vorticity_di`, `global_regularity_of_restart` | **PROVED (58 theorems; continuation results conditional on stated local-existence, BKM and restart hypotheses)** | Quartic tethered Lyapunov functional $S_\varepsilon(t) = \int (\frac{1}{2}|\omega_\varepsilon|^2 + \frac{\kappa}{4}|\omega_\varepsilon|^4 \varphi_\varepsilon)\,dx$, material accumulation differentiation, and continuation from explicit Kato–BKM hypotheses. |
| `GlobalRegularity.lean` | `stepField_not_physical`, `repaired_hInt`, `repaired_huniq_at_zero`, `frohmanianTetherBound_zero`, `frohmanianTetherRate_zero`, `global_regularity_for_NS_nonvacuous_at_zero`, `frohmanian_tether_theorem`, `global_regularity_for_NS` | **PROVED (11 theorems; `global_regularity_for_NS` and `frohmanian_tether_theorem` conditional on `w`, `hRiccati`, `hcrit`, `huniq`)** | Exclusion of step-jump pathology via `IsPhysicalNSSolution`, the hypotheses discharged at $u_0 \equiv 0$, and global regularity under the four stated hypotheses. |
| `ClosureBlueprint.lean`, `IndependentMajorant.lean`, `NS_Equations.lean` | Supporting Navier–Stokes kinematics, Sobolev/BKM foundations, and Lyapunov closure lemmas | **PROVED (172 theorems; `type_composition_sequence` conditional on `hRiccati`, `hcrit`, `hbelow`)** | Navier–Stokes kinematics, Sobolev/BKM foundations and Lyapunov closure lemmas, 0 `sorry`. |
| `Stage6Calculus.lean` | `polar_pythagoras_of_hasDerivAt`, `bochner_leibniz_of_hasDerivAt`, `shear_beltrami`, `shearU_heat` | **PROVED (Unconditional, 16 theorems)** | Bochner and polar Pythagoras identities from `HasDerivAt`; exact periodic shear Beltrami mode. |
| `FieldMetriplectic.lean` | `jacF_eq_zero`, `tetF_symm`, `tetF_energy_left`, `tetF_energy_right`, `dissF_nonpos`, `shearX_mixed_ne_zero`, `shearY_transverse_ne_zero` | **PROVED (Unconditional, 100 theorems)** | Metriplectic bracket on trigonometric-polynomial fields: Jacobi for the KKS part, symmetric energy-degenerate nonpositive tether part, explicit Jacobi failure of the full bracket. |
| `ForMathlib/PiUL2.lean` | `PiL2`, `PiL2_apply`, `PiL2_idem`, `PiL2_selfAdjoint`, `PiL2_norm_le`, `PiL2_ker`, `PiL2_range`, `Pi_u_ae_eq_PiL2` | **PROVED** | $\Pi_u$ on $L^2(\mathbb{R}^3;\mathbb{R}^3)$ is Mathlib's orthogonal projection onto $(\mathrm{span}\{u\})^\perp$: linear, idempotent, self-adjoint, norm $\le1$, kernel $\mathrm{span}\{u\}$, range $(\mathrm{span}\{u\})^\perp$; equal a.e. to the pointwise `Pi_u`. |
| `ForMathlib/Leray.lean` | `LerayProj.ofSubspace`, `divFreeL2`, `lerayL2`, `lerayL2_fixes_test` | **PROVED** | Leray projection built from the orthogonal projection onto the closure of smooth, compactly supported, divergence-free fields; self-adjointness and idempotence are theorems. |
| `UniquenessC123.lean` | `c1_c3_not_unique`, `uniqueness_of_two_sided_feedback`, `step5_higher_order_vanishes`, `step5_tetherKernel` | **PROVED** | C1–C3 and symmetry do not determine `TetherKernel`: if it satisfies C1 and C2 and is nonzero somewhere, `2·TetherKernel` also satisfies C1–C3. Adding the minimality bound $B(F,F)\ge-\kappa\int|\omega|^2\|\Pi_u\delta F\|^2$ forces the quadratic form, and polarization gives uniqueness. A degree $n\ge3$ homogeneous remainder of a degree-2 kernel vanishes; for `TetherKernel` this gives $B=$ `TetherKernel`. |
| `ForMathlib/LeibnizGaussian.lean` | `hasDerivAt_inner_curve`, `hasDerivAt_norm_sq_curve`, `hasDerivAt_norm_pow_four_curve`, `integral_heatKernel1D` | **PROVED** | Product rules for $\langle f,g\rangle$, $\|f\|^2$, $\|f\|^4$ along curves; the 1D heat kernel is positive with unit mass. |
| `VelocityTether.lean` | `velocity_tether_product_theorem`, `uniqueness_vel`, `tetherKernelVel_polarizes`, `step5_tetherKernelVel` | **PROVED (assumptions as listed above, 27 theorems)** | The model tether: the velocity-slot redo of symmetry, sign, polarization, C1–C3 uniqueness, non-uniqueness, scaling, metriplectic and product results. |
| `C2Analysis.lean` | `tetherKernel_C2_of_parallel`, `shear_C2_fails`, `tetherKernelVel_C2` | **PROVED** | C2 for `TetherKernel` is not true in general. $\delta H/\delta\omega$ is the stream function $\psi$, not $u$. C2 holds when $\psi\parallel u$ (Beltrami). It fails on the shear $u=(\sin z+\sin 2z,\cos z+\cos 2z,0)$, where $\operatorname{curl}\psi=u$, $\operatorname{curl}u=\omega$ and the $H$–$H$ tether pairing is $-\tfrac34\kappa\pi\neq0$. Projecting the velocity slot $\operatorname{curl}(\delta F/\delta\omega)$ (`TetherKernelVel`) restores C2. |
| `CasimirCoupling.lean` | `casimirPerp`, `casimirKernel`, `casimirDensity`, `kksForm`, `casimirPerp_inner_omega`, `casimirPerp_idem`, `casimirKernel_diag`, `casimirKernel_diag_neg_nonpos`, `casimirKernel_diag_neg_of_defect_pos`, `casimir_bracket_of_parallel` | **PROVED (Unconditional, 11 theorems)** | The paper's Casimir coupling: $P_{\delta C}^\perp v=v-\frac{\langle v,\omega\rangle}{\|\omega\|^2}\omega$ (identity where $\omega=0$), $\mathcal{K}_{\mathrm{FT}}(\omega)(v,w)=\int\|\omega\|^2\langle P_{\delta C}^\perp v,P_{\delta C}^\perp w\rangle$, its nonpositive diagonal, strict negativity on a Casimir defect, and vanishing of the KKS form on fields parallel to $\omega$. It is not identified in Lean with the $\Pi_{u_\omega}$-based $\mathcal{T}_\kappa$ of the Master Product Theorem. |
| `PaperStatements.lean` | `casimir_nondegeneracy`, `polarization_from_diagonal_agreement` | **PROVED (2 theorems)** | The paper's Casimir and polarization theorems as single Lean statements; locked to the paper in `SemanticsRest.lean`. |
| `RigidMotionDivergence.lean` | `div_omega0`, `div_omegaRot_zero`, `rotation_not_div_free` | **PROVED** | Why orbit points have differentiable coordinates: with `div` written with `fderiv` (which is $0$ where a coordinate is not differentiable), $\omega_0(x)=(x_2+|x_3|,|x_3|,0)$ has $\operatorname{div}\omega_0=0$ everywhere, but $x\mapsto R\,\omega_0(R^{-1}x)$ for the rotation $R$ by $\pi/4$ about the $x_3$-axis has divergence $-1/2$ at the origin. |
| `TetherPolarization.lean` | `polarizes_tetherKernel_iff`, `tetherKernel_C1_of_polarizes` | **PROVED** | $\mathcal{T}_\kappa$ satisfies (Pol) if and only if $\mathcal{T}_\kappa=0$: the functional $N(\eta)=|\eta(0)_1-\omega(0)_1|$ has no Gâteaux representative at $\omega$, and (Pol) for $H=kN+(H-kN)$ ($k=1$ or $2$) gives $\mathcal{T}_\kappa(\omega,H,H)=0$. |
| `P1ClassEmptiness.lean` | `p1_class_nonempty_iff_tetherKernel_eq_zero`, `p1_class_plain_invariant_nonempty_iff`, `p1_class_and_polarization` | **PROVED** | With (C1) the rigid-motion equivariance $B(g\cdot\omega,g_*F,g_*G)=B(\omega,F,G)$, and also with plain invariance $B(g\cdot\omega,F,G)=B(\omega,F,G)$, the hypothesis class of (P$_1$)(a) is nonempty if and only if $\mathcal{T}_\kappa=0$. Neither $\mathcal{T}_\kappa=0$ nor $\mathcal{T}_\kappa\neq0$ is proved (both depend on the field `Classical.choose` picks in `FunctionalDerivative`), so the class is not shown empty and not shown nonempty. |

---

## Verbatim Lean 4 Kernel Audit Output (`lake build && lake env lean AxiomAudit.lean`)

```text
FrohmanianSymplecticTether.ForMathlib.Projection: theorems=7 nonstandard=0
FrohmanianSymplecticTether.IndependentMajorant: theorems=2 nonstandard=0
FrohmanianSymplecticTether.TetheredLyapunov: theorems=58 nonstandard=0
FrohmanianSymplecticTether.Uniqueness: theorems=18 nonstandard=0
FrohmanianSymplecticTether.Stage6Calculus: theorems=16 nonstandard=0
FrohmanianSymplecticTether.ForMathlib.PiUL2: theorems=11 nonstandard=0
FrohmanianSymplecticTether.ClosureBlueprint: theorems=22 nonstandard=0
FrohmanianSymplecticTether.ForMathlib.Leray: theorems=9 nonstandard=0
FrohmanianSymplecticTether.FieldMetriplectic: theorems=100 nonstandard=0
FrohmanianSymplecticTether.TetherPolarization: theorems=6 nonstandard=0
FrohmanianSymplecticTether.P1ClassEmptiness: theorems=3 nonstandard=0
FrohmanianSymplecticTether.RigidMotionDivergence: theorems=10 nonstandard=0
FrohmanianSymplecticTether.GlobalRegularity: theorems=11 nonstandard=0
FrohmanianSymplecticTether.ArnoldGeometric: theorems=62 nonstandard=0
FrohmanianSymplecticTether.NS_Equations: theorems=148 nonstandard=0
FrohmanianSymplecticTether.UniquenessC123: theorems=7 nonstandard=0
FrohmanianSymplecticTether.FinalProductTheorem: theorems=29 nonstandard=0
FrohmanianSymplecticTether.VelocityTether: theorems=27 nonstandard=0
FrohmanianSymplecticTether.AnalyticPipeline: theorems=14 nonstandard=0
FrohmanianSymplecticTether.SymplecticTether: theorems=37 nonstandard=0
FrohmanianSymplecticTether.C2Analysis: theorems=18 nonstandard=0
FrohmanianSymplecticTether.GateauxRepresentative: theorems=17 nonstandard=0
FrohmanianSymplecticTether.PaperStatements: theorems=2 nonstandard=0
FrohmanianSymplecticTether.ForMathlib.LeibnizGaussian: theorems=5 nonstandard=0
FrohmanianSymplecticTether.CasimirCoupling: theorems=11 nonstandard=0
TOTAL theorems=650 nonstandard=0
'FrohmanianSymplecticTether.FinalProductTheorem.frohmanian_metriplectic_system_canonical_uniqueness_and_global_regularity_product_theorem' depends on axioms: [propext, Classical.choice, Quot.sound]
```

---

## Cryptographic Verification & IP Containment Suite (`titan-audit` + `sealguard` + `sentinel-gate`)

1. **`titan-audit` ([DOI: 10.5281/zenodo.23630648](https://doi.org/10.5281/zenodo.23630648)):** In-kernel `Lean.collectAxioms` walker (`AxiomAudit.lean`) and Ed25519-signed attestation ([`audit/report.json`](audit/report.json), [`audit/report.md`](audit/report.md), [`audit/TITAN_AUDIT_CERTIFICATE.json`](audit/TITAN_AUDIT_CERTIFICATE.json)).
2. **`sealguard` ([DOI: 10.5281/zenodo.23631670](https://doi.org/10.5281/zenodo.23631670)):** 4-plane cryptographic Merkle-root provenance and classified parameter containment ([`audit/SEALGUARD_CLASSIFIED_MANIFEST.json`](audit/SEALGUARD_CLASSIFIED_MANIFEST.json), [`PROVENANCE_MERKLE_ROOT.json`](PROVENANCE_MERKLE_ROOT.json)).
3. **`sentinel-gate` ([DOI: 10.5281/zenodo.23632766](https://doi.org/10.5281/zenodo.23632766)):** Deterministic pre-execution policy guardrail receipt embedded in [`ip_pipeline/seal_and_verify.py`](ip_pipeline/seal_and_verify.py).

## Contact

- **Author:** Benjamin Stanley Frohman
- **ORCID:** [0009-0006-7068-3718](https://orcid.org/0009-0006-7068-3718)
- **Email:** `frohmanbenjamin@gmail.com`
- **X / GitHub:** `@Frohmanian` / `BenFrohman` (`Bit21`)

## Provenance of Ingredients

Dates below are verified from files in the `NS_Millennium_Proof` git history (first commit 2026-06-19, which imported a snapshot directory `historical/previous_implementations/complete_implementation_2026-05-28/`). No April 2026 file was found in the repositories; earlier dates are not asserted.

| Ingredient | Earliest verified date | Source | Status |
|---|---|---|---|
| Young absorption | 2026-05-28 snapshot | `historical/previous_implementations/complete_implementation_2026-05-28/docs/Frohmanian_Tether_NS_Proof_Conversation_Summary.md` | original scaffolding |
| Cubic majorant / Riccati comparison | 2026-05-28 snapshot | `.../complete_implementation_2026-05-28/Modules/IndependentMajorant.lean`, `Skeleton/PaperOverview.lean` | original scaffolding |
| Frohmanian tether | 2026-05-28 snapshot | `.../complete_implementation_2026-05-28/docs/05_Step_Uniqueness_Proof_Structure.md` | original scaffolding |
| Biot–Savart (mentions) | 2026-05-28 snapshot | `.../complete_implementation_2026-05-28/docs/Phase0_Phase1_Implementation_Plan.md` | original scaffolding |
| Bochner–Weitzenböck | 2026-06-19 (git `236244d`) | `NS_Millennium_Proof/Modules/NS_Equations.lean` | classical (Bochner), pinned and cited; concrete 3D form added Oct 2026 (Grok-assisted scaffolding) |
| Constantin–Fefferman direction depletion | 2026-06-19 (git `236244d`) | `NS_Millennium_Proof/Modules/TetheredLyapunov.lean` | classical (Constantin–Fefferman 1993), pinned and cited |
| Attained max / `BddAbove` guards | 2026-08-27 (git `04eb613`) | Lean sources | added Aug 2026 |
| Polar Pythagoras | 2026-10-28 (git `acf5883`) | `Modules/FinalProductTheorem.lean` stages | added Oct 2026 (Grok-assisted scaffolding) |
| Beltrami (Lamb vector, shear mode) | 2026-10-28 (git `acf5883`) | Stage 4 / `Stage6Calculus.lean` | classical (Beltrami flows), pinned and cited; Lean added Oct 2026 (Grok-assisted scaffolding) |
| Near/far Biot–Savart cutoff bridge | 2026-10-28 (git `acf5883`) | Stage 5 | added Oct 2026 (Grok-assisted scaffolding), after Constantin–Fefferman 1993 |
| Reduction theorem `clay_reduces_to_direction_curvature_bound` | 2026-10-28 | `MainTheorem.lean` | added Oct 2026 (Grok-assisted scaffolding); earlier conditional reductions `clay_B_exact_of_*` predate it |

See [`NAMING.md`](NAMING.md) for the canonical names (Frohmanian Tether Hypothesis, symbol 𝔉𝕋) and the old-name glossary.

## AI Assistance Disclosure

Grok (xAI), via the Grok Bot assistant, provided scaffolding, drafting, and collaboration support on formalization, code, and papers in this repository. Benjamin Stanley Frohman is the sole author: he directed, reviewed, and is responsible for all of the work. Grok is not a coauthor.

## Zenodo archive

- [![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.23867486.svg)](https://doi.org/10.5281/zenodo.23867486) The Frohmanian Symplectic Tether: Canonical Uniqueness on Coadjoint Orbits of SDiff(T3), Non-Degenerate Casimir Coupling, and Conditional Global Regularity via Quartic Young Absorption in Lean 4 — all versions: [10.5281/zenodo.23867486](https://doi.org/10.5281/zenodo.23867486); latest version: [10.5281/zenodo.23867487](https://doi.org/10.5281/zenodo.23867487)

## Zenodo records: current versions

Zenodo records cited above or linking to this repository, with their concept DOI and the current version on Zenodo. Version DOIs cited elsewhere in this README for a specific earlier version are left as they were.

- The Frohmanian Tether for 3D Navier-Stokes: Part I, Geometry on Coadjoint Orbits; Part II, Conditional Regularity and an Audit: concept DOI (all versions) [10.5281/zenodo.23629498](https://doi.org/10.5281/zenodo.23629498); current version 2.0.1 (2026-12-03) [10.5281/zenodo.24810517](https://doi.org/10.5281/zenodo.24810517).
- A Conditional Reduction of 3D Navier–Stokes Regularity to a Uniform Vorticity Bound: Lean 4 Formalization: concept DOI (all versions) [10.5281/zenodo.23627609](https://doi.org/10.5281/zenodo.23627609); current version 2.6.0 (2026-11-17) [10.5281/zenodo.24302372](https://doi.org/10.5281/zenodo.24302372).
- Conditional Reduction of Periodic 3D Navier-Stokes Regularity to a Single High-Set Direction-Curvature Bound in Lean 4: concept DOI (all versions) [10.5281/zenodo.23749844](https://doi.org/10.5281/zenodo.23749844); current version (2026-11-11) [10.5281/zenodo.24144852](https://doi.org/10.5281/zenodo.24144852).
- Homological Certificate Topologies on Conflict-Clause Poset Lattices: A Lean 4–Verified Step-Counting Framework for Sub-Exponential 3-SAT Cost Bounds (ConflictClauseLattice v1.1.1): concept DOI (all versions) [10.5281/zenodo.23747591](https://doi.org/10.5281/zenodo.23747591); current version (2026-10-31) [10.5281/zenodo.23845207](https://doi.org/10.5281/zenodo.23845207).
- The Frohmanian Symplectic Tether: A Canonical Minimal Metric Correction to the Arnold Lie–Poisson Bracket on the Coadjoint Orbit: concept DOI (all versions) [10.5281/zenodo.21856429](https://doi.org/10.5281/zenodo.21856429); current version 1.0.0 (2026-08-19) [10.5281/zenodo.21856430](https://doi.org/10.5281/zenodo.21856430).
- Dyadic Littlewood-Paley Projections, Bony Paraproduct Decomposition, and Calderon-Zygmund Riccati Closure in the Frohmanian Navier-Stokes Formalization (v2): concept DOI (all versions) [10.5281/zenodo.23632787](https://doi.org/10.5281/zenodo.23632787); current version 1.0.0 (2026-08-18) [10.5281/zenodo.23632788](https://doi.org/10.5281/zenodo.23632788).
- The Frohman Symplectic and Holographic Dual Regularization Conjecture: Master Functional Reduction and Metriplectic Enstrophy Control: concept DOI (all versions) [10.5281/zenodo.23632785](https://doi.org/10.5281/zenodo.23632785); current version 1.0.0 (2026-06-01) [10.5281/zenodo.23632786](https://doi.org/10.5281/zenodo.23632786).
- A Cubic Source for the Vorticity Maximum, the Unmodified-to-Tether Pairing Reduction, and the Recorded Analytical Gap in 3D Navier-Stokes: concept DOI (all versions) [10.5281/zenodo.23632783](https://doi.org/10.5281/zenodo.23632783); current version 1.0.0 (2026-10-07) [10.5281/zenodo.23632784](https://doi.org/10.5281/zenodo.23632784).
- What Is Actually Proved in Lean 4, and What Fefferman's Clay Statements (A) and (B) Ask: Conditional Regularity Routes on R^3 and T^3: concept DOI (all versions) [10.5281/zenodo.23632781](https://doi.org/10.5281/zenodo.23632781); current version 1.0.0 (2026-10-07) [10.5281/zenodo.23632782](https://doi.org/10.5281/zenodo.23632782).
- Direction of vorticity on the high set: what is closed, what is false, and the remaining Campanato bound: concept DOI (all versions) [10.5281/zenodo.22240548](https://doi.org/10.5281/zenodo.22240548); current version 1.0.0 (2026-09-01) [10.5281/zenodo.22240549](https://doi.org/10.5281/zenodo.22240549).
- Direction of vorticity in 3D Navier–Stokes: closed identities, a geometric reduction, and a scale-sharp remaining estimate: concept DOI (all versions) [10.5281/zenodo.22240167](https://doi.org/10.5281/zenodo.22240167); current version 1.0.0 (2026-09-01) [10.5281/zenodo.22240168](https://doi.org/10.5281/zenodo.22240168).
