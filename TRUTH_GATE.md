# TRUTH GATE — the GOD gate. Read this first.

Author: Benjamin Stanley Frohman. This file is the root instruction for every person and every
automated agent (every bot) that touches this repository. Load it before any other file.

**Only truth and honest, kernel-proved theorems pass this gate. Nothing from this repository is
published, released, deposited on Zenodo, cited or claimed unless the `truth-gate` check is green
on the exact commit being cited.** That is why it is the GOD gate: it sits above every other
check, and no other green check can stand in for it.

## The issue this gate fixes

A paper states its claim in English. Lean can only prove `formal_claim ↔ paper_claim` once
`paper_claim` is itself written in Lean. If `paper_claim` were simply *defined to be*
`formal_claim` (or an alias of it, or something that unfolds to it), the theorem
`intended_correspondence` would be `Iff.rfl`: it would be empty and prove nothing about the
paper. A green certificate could then "certify" a statement different from the one the paper
makes (drift), whether by accident or by an injected instruction.

## The fix rule (binding, permanent)

1. `paper_claim` is an **independent Lean transcription of the paper's exact claim**, written in
   the paper's own terms, with every hypothesis the paper states. The verbatim English quote,
   the paper path, its sha256 and the section are recorded in the doc comment of
   `Semantics.lean` **and** in this file (below).
2. `paper_claim` must **not** be defined as, reference, or trivially alias `formal_claim`.
3. `intended_correspondence : formal_claim ↔ paper_claim` must have a **substantive proof**. It
   may not be `Iff.rfl`, `rfl`, `exact Iff.rfl` or similar, and it may not use the main theorem
   (it is a statement-level equivalence, not "both sides happen to be provable").
4. `formal_claim` is exactly the statement of the repository's main theorem, and
   `paper_claim_holds` is the main theorem transported across the correspondence.
5. Only `propext`, `Classical.choice` and `Quot.sound`. No `sorry`, `admit`, `native_decide` or
   new `axiom` in any Lean file. No file or directory is exempt (`draft_dirs` must be empty).
6. If the paper's English claim cannot be faithfully transcribed, or is not what Lean proves,
   the gate stays **red** and the mismatch is reported. Never patch over it: never weaken
   `paper_claim`, drop a hypothesis, or redefine it to match the formal side. If the
   formalization drifted, rewrite the formalization so it transports across the lock again.
7. Open problems stay hypotheses. No Millennium Prize problem is claimed solved; the gate only
   ensures the certificate proves precisely the locked claim and nothing else.
8. The locked region of `Semantics.lean`, the quote and `TRUTH_GATE.lock` change only with the
   author's explicit sign-off, as a PR that says "new lock" in its title.
9. Commits are authored by Benjamin Stanley Frohman only, with no AI co-author trailers. No
   force-push and no history rewriting.

## What `scripts/verify-lock.sh` checks mechanically

* `lake build` succeeds, with no `sorry` warning in any file;
* no `sorry` / `admit` / `native_decide` / `axiom` token in any Lean file under the locked roots
  (comments and strings excluded; no file is exempt);
* `Semantics.lean` has `PAPER_PATH`, `PAPER_SHA256`, `PAPER_SECTION` and a verbatim
  `PAPER_QUOTE`; the hash matches the paper file and the quote occurs in it; this file carries
  the same path, hash and quote;
* the lock region hash matches `TRUTH_GATE.lock`;
* `paper_claim`'s body does not mention `formal_claim`; the correspondence is not proved by
  `Iff.rfl`/`rfl`;
* in Lean: the bodies of `formal_claim` and `paper_claim` differ, the two are not
  definitionally equal, the correspondence proof does not reach the main theorem, the main
  theorem's statement is `formal_claim`, `paper_claim_holds` goes through the correspondence,
  and `#print axioms` shows only the three standard axioms.

What it cannot check: whether the transcription is the right reading of the English. That
reading is fixed once, in writing, below and in `Semantics.lean`, and is the author's sign-off.

## Running the gate locally

```
lake exe cache get
bash scripts/verify-lock.sh
```

Reports are written to `truth-gate-report/`.

## Failure classes (what a red Truth Gate means)

A red Truth Gate is not automatically a math failure. Since 2026-11-17, `scripts/verify-lock.sh`
runs every phase even after one fails. `scripts/truth_gate_classify.py` then sorts each failure
into exactly one class and prints a `TRUTH GATE VERDICT` block at the end of the log. The block
also goes to the job summary and to `truth-gate-report/classification.json`.

This exists because of frohmanian-tether-sdiff PR #13 (run 44039231121). That PR changed only CI,
but its merge ref was built on a main whose lock still had the old `paper_claim` form. The gate
printed `TRUTH GATE FAIL: this lock is NOT certifying` and `TRUTH GATE STATIC FAIL`, which read like
a proof failure, though every kernel check was green.

| Class | Raised by | What the verdict prints | What fixes it |
|---|---|---|---|
| **KERNEL/PROOF** | `lake build` fails; `sorry`/`admit`/`native_decide`/`axiom` in any file; nonstandard axioms; a missing or ill-typed locked declaration; `intended_correspondence` fails to check | `KERNEL/PROOF FAILURE (a proof does not check)` and `This is a proof failure`, with the failing lines | Fix the proof. **This is the only class ever described as a proof failure.** |
| **LOCK-FORM** | `paper_claim` reuses a repository Prop or definition; a vacuous alias of `formal_claim`; an `rfl` correspondence; a partial lock; a lock marked `"certifying": false`; an edited lock region; missing `PAPER_*` fields | `LOCK-FORM: lock wording/form problem, not a math failure`, each offending identifier with `file:line` in the Semantics file and the `file:line` of its repository declaration, then the independent transcription that is required | Rewrite the paper side from the paper's own definition, in the paper's symbols, and prove `intended_correspondence` with real reasoning. A new lock needs the author's sign-off. |
| **PAPER-HASH** | the paper's sha256 differs from the lock | `PAPER-HASH: the paper changed after the lock (not a math failure)`, the commit whose bytes match the lock, every changed line, whether only copyright/license/attribution lines changed, and whether the locked quote is still verbatim | If the edit is intended, update `paper_sha256` in `TRUTH_GATE.lock`, the `PAPER_SHA256:` line in the Semantics file and the hash in this file, all in one commit. If the quote changed, that is a statement change and needs sign-off. |
| **STALE-BASE** | a PR's merge ref was built on an older main, and main has since changed the lock, a Semantics file, a paper or a gate script | `STALE-BASE: branch is behind main's lock; update branch (not a math failure)` | The workflow re-merges the PR head onto the current main and judges that merge, which is what would actually land. It goes red only if that merge conflicts, and then it says to update the branch. |

Two more labels can appear in the verdict:

* **`[INHERITED]`** appears when the PR touches no lock, vocabulary, Semantics or paper file but a
  LOCK-FORM or PAPER-HASH failure remains. The failure comes from main, so it has to be fixed on
  main.
* **`UNCLASSIFIED`** appears when a checker crashed or printed a message no rule recognises. It is
  shown verbatim and is never presumed to be a math failure.

The last line always states the classes, for example
`VERDICT: FAIL (LOCK-FORM). Kernel checks passed: no math was found false.`

### Lock-form lint (runs on every PR, no Lean needed)

The `lock-form-lint` job in `.github/workflows/truth-gate.yml` runs
`python3 scripts/truth_gate_classify.py lint --fetch-deps`. It collects every declaration in
`lean_roots` and in the author's own Lake dependencies (every non-Mathlib package in
`lake-manifest.json`), then reads `paper_claim` and any paper-side helper defined in the Semantics
file. It rejects:

1. any Prop that is a whole hypothesis or the conclusion of `formal_claim` (for example the old
   sdiff form `(∀ ν > 0, PeriodicTetherClosingBound ν) → …`). This is never allowed, with or without
   a vocabulary entry;
2. any other repository name that is not listed, with a reason, in `TRUTH_GATE.vocabulary.json`
   (basic notions such as the velocity-field type);
3. any name in `paper_forbidden_names`, and any mention of `formal_claim`.

`TRUTH_GATE.vocabulary.json` is lint configuration. It cannot change the locked claim, because the
lock region hash still pins `paper_claim`. For an existing author-approved lock, it records only the
basic names that the approved claim already uses. Any new name on the paper side goes into the
new-lock PR together with the author's sign-off.

### Tests

`scripts/tests/test_truth_gate_classify.py` has one throw-away fixture repository per class:

* KERNEL/PROOF: build error, sorry, nonstandard axioms;
* LOCK-FORM: named hypothesis Prop, unlisted repository name, alias, non-certifying,
  partial lock, vacuous lock;
* PAPER-HASH: copyright-only change, and a change to the quote;
* STALE-BASE: re-merge onto the current main, and a merge conflict;
* `[INHERITED]` label.

The `lock-form-lint` job runs them on every PR:

```
python3 -m unittest discover -s scripts/tests -p 'test_truth_gate_classify.py' -v
```

## The locked claim of this repository

* Paper: `paper/Frohmanian_Symplectic_Tether_Uniqueness_and_Global_Regularity_2026.tex`
* sha256: `5edeafdc257f42234df4dfa3507317a68bcdb8aa49214e52d52c68ce8ff9c950`
* Section: Section 1 "Introduction and Single-Sentence Final Product Form", Theorem "Master Product Theorem", all four parts (P1)-(P4)
* Main theorem(s): `FrohmanianSymplecticTether.FinalProductTheorem.frohmanian_metriplectic_system_canonical_uniqueness_and_global_regularity_product_theorem`
* Lock file: `TRUTH_GATE.lock`; semantics: `FrohmanianSymplecticTether/Semantics.lean`; lint vocabulary: `TRUTH_GATE.vocabulary.json`

Verbatim quote:

```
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
```

`formal_claim` is `∀ κ > 0, P1 ∧ P2 ∧ P3 ∧ P4`, the statement of `FrohmanianSymplecticTether.FinalProductTheorem.frohmanian_metriplectic_system_canonical_uniqueness_and_global_regularity_product_theorem`. `paper_claim` is an independent transcription of the quoted theorem: `𝒯_κ`, (Sym), (C1)-(C3), (Sat) and (Pol) are written out as displayed, the constant 6 in (P3) is used as written and matched to `4 * CalderonZygmundConstant3D` through `CalderonZygmundConstant3D = 3/2`, and hypotheses are packaged as conjunctions. See `FrohmanianSymplecticTether/Semantics.lean`.

## Re-audit (2026-11-16): this lock is NOT certifying

Status: **REOPENED. The gate is red on purpose.** `TRUTH_GATE.lock` carries `"certifying": false`, and
`scripts/truth_gate_check.py` fails while it does. Nothing was deleted: `Semantics.lean`, the quotes,
the hashes and the history are unchanged.

Rule applied (Benjamin Stanley Frohman, 2026-11-16):
* There are no partial locks. A lock certifies only a step on the correct path to the full theorem
  that is kernel-proved as the actual true answer, so that the next step can build on it.
* Drifted, dummy, placeholder or stand-in types, names or categories are rejected.
* Cross-ontology connections are not rejected for looking unrelated. The kernel check, and whether
  the piece genuinely helps reach the full structured proof, decide.
* `paper_claim` is an independent transcription of the verbatim paper quote, never an alias of
  `formal_claim`, and the correspondence is never `rfl`/`Iff.rfl`.

Locked claim under review (2026-11-16): comparison_ode_stability (conjunct (P4) of the Master Product Theorem)

Why it was reopened on 2026-11-16:
* Partial lock. Only conjunct (P4) of the paper's Master Product Theorem (P1–P5) is locked. The paper's headline statement, the product theorem itself, is not, so the lock leaves the rest of the stated theorem unchecked (partial drift).
* Not a certified step on the paper's path. P4 is a scalar ODE comparison fact. The paper itself says "that the vorticity of a Navier–Stokes flow obeys this inequality is not proved".

## Update (2026-11-23): P1 paper corrected; polarization + P4 locked; still not whole-paper

The paper no longer calls P1 a uniqueness theorem from C1–C3. It now states exactly what Lean proves: agreement on the diagonal, plus polarization of both forms, implies agreement off the diagonal (`uniqueness_of_tether_by_polarization` / `TruthGate.polarization_from_diagonal_agreement`). C1–C3 are unused; that class may be empty (`shear_C2_fails`). The lock covers this polarization identity and P4. Still outside the lock: (P2), (P3), `uniqueness_of_kernel_density`, `step2_degree_of_ne_zero`, and the remaining statements of the paper. `certifying` stays false. Nothing here is a Clay claim.

What would re-certify it: independently transcribe and lock every remaining claimed statement, with no weakening.

## Update (2026-11-30): the Master Product Theorem is locked in full; still not whole-paper

The main lock now covers the whole Master Product Theorem, (P1)-(P4), through the product theorem itself. (P1) states what Lean proves: (a) and (b) are uniqueness from saturation and polarization; the paper says (P1)(b) shows that (Sym), (C1), (C2) and (C3) are not used in (P1)(a). `p1_hypothesis_class_nonempty_iff` proves in Lean that the class of forms in (P1)(a) is nonempty exactly when `TetherKernel κ` satisfies (C2) and (Pol). (C1) is automatic because `CoadjointAction g ω = ω` in Lean, which the paper states.

Still outside any lock: the Casimir non-degeneracy theorem, the polarization theorem (`uniqueness_of_tether_by_polarization`), the Young absorption theorem, Proposition `p1_hypothesis_class_nonempty_iff`, and the remaining statements of the paper. `CoadjointAction` is a stand-in (the identity). `certifying` stays false. Nothing here is a Clay claim.

## Update (2026-12-01): every theorem-like statement of the paper is locked; (C1) is the one open item

**Scope.** The paper has six theorem-like environments. All five that claim a result are now locked:

* the Master Product Theorem, (P1)-(P4): the main lock above (`Semantics.lean`, unchanged region);
* Proposition `prop:p1-class`, Theorem `thm:casimir`, Theorem `thm:polarization` and Theorem `thm:young`:
  the additional lock `remaining-theorems` (`FrohmanianSymplecticTether/SemanticsRest.lean`, audit
  `scripts/TruthGateAuditRest.lean`), one `formal_claim_X` / `paper_claim_X` / `intended_correspondence_X`
  triple per statement, `X` in `casimir`, `polarization`, `p1class`, `young`.

The sixth, Remark `rem:c1-open`, claims nothing; it states the open item below. Prose outside
theorem-like environments (the Erratum, the status paragraphs, the module table and the audit
listing) cites Lean names but is not a locked claim; every name it cites exists in the library. That
scope (lock every theorem-like environment, not the prose) needs the author's sign-off.

Locked main theorems of `remaining-theorems`:
`FrohmanianSymplecticTether.PaperStatements.casimir_nondegeneracy`,
`FrohmanianSymplecticTether.PaperStatements.polarization_from_diagonal_agreement`,
`FrohmanianSymplecticTether.FinalProductTheorem.p1_hypothesis_class_nonempty_iff`,
`AnalyticPipeline.youngs_absorption_elimination`.
Paper `paper/Frohmanian_Symplectic_Tether_Uniqueness_and_Global_Regularity_2026.tex`, sha256 `5edeafdc257f42234df4dfa3507317a68bcdb8aa49214e52d52c68ce8ff9c950`.

The Casimir theorem now matches Lean because the missing objects were formalized, not because the
paper was weakened: `CasimirCoupling.lean` defines the paper's $P_{\delta C}^\perp$ (`casimirPerp`),
$\mathcal{K}_{\mathrm{FT}}$ (`casimirKernel`), its density (`casimirDensity`) and the KKS form
(`kksForm`), and proves the four items. The paper says that $\mathcal{K}_{\mathrm{FT}}$ (built with
$P_{\delta C}^\perp$) and the Master Product Theorem's $\mathcal{T}_\kappa$ (built with
$\Pi_{u_\omega}$) are not identified in Lean.

**Open item: (C1).** `CoadjointAction g ω` is defined to be `ω`, a stand-in, so (C1) holds for every
form and carries no content. Which invariance (C1) is meant to state is the author's decision and is
not made here. The locks prove only what Lean proves (`p1_hypothesis_class_nonempty_iff`: the class
of (P1)(a) is nonempty exactly when `TetherKernel κ` satisfies (C2) and (Pol)); neither emptiness nor
nonemptiness is claimed. The paper says this in Remark `rem:c1-open`.

**Why `certifying` stays false.** The rule of 2026-11-16 rejects stand-in types, names and
categories. `CoadjointAction` is a stand-in and appears in the locked (C1) of both locks, so both
locks carry `"certifying": false` with that single reason. Every other check of
`scripts/verify-lock.sh` passes (build, no `sorry` in any file, kernel audit of both locks with
standard axioms only, lock regions, hashes, quotes, lock-form lint). When the author fixes the
meaning of (C1) and it is formalized and locked, `certifying` can become true.

**Author's sign-off (December 1, 2026, about 8:30 PM CT).** Benjamin Stanley Frohman, in his words: "I approve the 15
vocabulary definitions and the new lock". This covers the 15 names of `TRUTH_GATE.vocabulary.json`
(the lock `remaining-theorems` uses ten of them with the same definitions) and the lock
`remaining-theorems` with the scope stated above.

Verbatim quotes of `remaining-theorems`:

`casimir`:

```
\begin{theorem}[Casimir non-degeneracy of $\mathcal{K}_{\mathrm{FT}}$]\label{thm:casimir}
Let $\kappa>0$. Points $x$ range over \texttt{T3}, which is $\mathbb{R}^3$ with Lebesgue measure, and all integrals are over \texttt{T3}. For fields $\omega,v,w:\texttt{T3}\to\mathbb{R}^3$ write $P_{\delta C}^\perp v(x)=v(x)-\frac{\langle v(x),\omega(x)\rangle}{\|\omega(x)\|^2}\,\omega(x)$ if $\omega(x)\neq0$ and $P_{\delta C}^\perp v(x)=v(x)$ if $\omega(x)=0$; $\mathcal{K}_{\mathrm{FT}}(v,w;\omega)=\int\|\omega(x)\|^2\langle P_{\delta C}^\perp v(x),P_{\delta C}^\perp w(x)\rangle\,dx$; $d_{\mathrm{FT}}(\kappa,\omega,v,x)=-\kappa\|\omega(x)\|^2\|P_{\delta C}^\perp v(x)\|^2$; and $\omega_{\mathrm{KKS}}(\omega)(v,w)=\int\langle\omega(x),v(x)\times w(x)\rangle\,dx$. Then for all fields $\omega,v,w,c$:
\begin{enumerate}
  \item \textbf{Projection (\texttt{casimirPerp\_idem}, \texttt{casimirPerp\_inner\_comm}, \texttt{casimirPerp\_of\_parallel}):} $P_{\delta C}^\perp(P_{\delta C}^\perp v)=P_{\delta C}^\perp v$; $\langle P_{\delta C}^\perp v(x),w(x)\rangle=\langle v(x),P_{\delta C}^\perp w(x)\rangle$ for all $x$; and if $c(x)=\lambda(x)\,\omega(x)$ for all $x$, for some $\lambda:\texttt{T3}\to\mathbb{R}$, then $P_{\delta C}^\perp c=0$.
  \item \textbf{Diagonal non-positivity (\texttt{casimirDensity\_nonpos}, \texttt{casimirKernel\_diag\_neg\_nonpos}):} $d_{\mathrm{FT}}(\kappa,\omega,v,x)\le0$ for all $x$, and $-\kappa\,\mathcal{K}_{\mathrm{FT}}(v,v;\omega)\le0$.
  \item \textbf{Casimir invariance (\texttt{casimir\_bracket\_of\_parallel}):} if $c(x)=\lambda(x)\,\omega(x)$ for all $x$, for some $\lambda:\texttt{T3}\to\mathbb{R}$, then $\omega_{\mathrm{KKS}}(\omega)(v,c)-\kappa\,\mathcal{K}_{\mathrm{FT}}(v,c;\omega)=\omega_{\mathrm{KKS}}(\omega)(v,c)$ and $\omega_{\mathrm{KKS}}(\omega)(v,c)=0$.
  \item \textbf{Strict negativity (\texttt{casimirDensity\_neg}, \texttt{casimirKernel\_diag\_neg\_of\_defect\_pos}):} if $\omega(x)\neq0$ and $P_{\delta C}^\perp v(x)\neq0$, then $d_{\mathrm{FT}}(\kappa,\omega,v,x)<0$; and if $\int\|\omega(x)\|^2\|P_{\delta C}^\perp v(x)\|^2\,dx>0$, then $-\kappa\,\mathcal{K}_{\mathrm{FT}}(v,v;\omega)<0$.
\end{enumerate}
\end{theorem}
```

`polarization`:

```
\begin{theorem}[Polarization from diagonal agreement: \texttt{uniqueness\_of\_tether\_by\_polarization}]\label{thm:polarization}
Let $\kappa\in\mathbb{R}$. If $B$ agrees with $T=\texttt{TetherKernel}\,\kappa$ on the diagonal ($B(\omega,F,F)=T(\omega,F,F)$ for every $\omega,F$) and both $B$ and $T$ satisfy the polarization identity $2B(\omega,F,G)=B(\omega,F+G,F+G)-B(\omega,F,F)-B(\omega,G,G)$ (and likewise for $T$), then $B(\omega,F,G)=T(\omega,F,G)$ for every $\omega,F,G$. The class of forms satisfying symmetry, C1--C3, saturation and polarization (with polarization of \texttt{TetherKernel}\,$\kappa$) is nonempty if and only if \texttt{TetherKernel}\,$\kappa$ satisfies C2 and polarizes (\texttt{p1\_hypothesis\_class\_nonempty\_iff}); here C1 is the rigid-motion equivariance (C1) of the Master Product Theorem. Separately, if $B$ is given by a kernel density $\alpha$ equal pointwise to $-\kappa\|\omega(x)\|^2$, then $B=\texttt{TetherKernel}\,\kappa$ (\texttt{uniqueness\_of\_kernel\_density}).
\end{theorem}
```

`p1class`:

```
\begin{proposition}[\texttt{p1\_hypothesis\_class\_nonempty\_iff}]\label{prop:p1-class}
For every $\kappa\in\mathbb{R}$, there is a map $B$ satisfying all hypotheses of (P$_1$)(a) if and only if $\mathcal{T}_\kappa$ satisfies (C2) and (Pol).
\end{proposition}
```

`polzero`:

```
\begin{proposition}[\texttt{p1\_class\_and\_polarization}]\label{prop:pol-zero}
For every $\kappa\in\mathbb{R}$: $\mathcal{T}_\kappa$ satisfies (Pol) if and only if $\mathcal{T}_\kappa(\omega,F,G)=0$ for all $\omega,F,G$; and there is a map $B$ satisfying all hypotheses of (P$_1$)(a) if and only if $\mathcal{T}_\kappa(\omega,F,G)=0$ for all $\omega,F,G$.
\end{proposition}
```

`young`:

```
\begin{theorem}[Young absorption step, \texttt{youngs\_absorption\_elimination}]\label{thm:young}
Let $C_{\mathrm{CZ}}=\texttt{CalderonZygmundConstant3D}$, which equals $3/2$ (\texttt{CalderonZygmundConstant3D\_eq\_three\_halves}), and let $\kappa\in\mathbb{R}$. For real $M, I_4, I_6, \|\phi\|, C_{\mathrm{abs}}$ with $I_6\ge0$, if $4C_{\mathrm{CZ}}MI_4\le\frac{\kappa}{4}I_6+C_{\mathrm{abs}}M^3\|\phi\|^{3/2}$ then
\begin{equation}
  4C_{\mathrm{CZ}}MI_4-\kappa I_6\le C_{\mathrm{abs}}M^3\|\phi\|^{3/2}-\tfrac34\kappa I_6.
  \label{eq:young-4-eq-4}
\end{equation}
The Young bound itself is a hypothesis; no Navier--Stokes estimate is derived from it here.
\end{theorem}
```

## Update (2026-12-02): the real rigid-motion action; new lock pending the author's sign-off

The author's instruction (December 2, 2026, about 3:02 AM CT), in his words: "Replace coadjoint with
the real thing and take off the truth gate. Merge the passing repos." The replacement is done. The
truth gate is not removed, disabled or changed: no check, script phase or exemption was altered, and
whether to change the gate is the author's separate decision.

**What changed in Lean.**

* `CoadjointAction g ω` is now the real rigid-motion action, $(g\cdot\omega)(x)=R\,\omega(R^{-1}(x-a))$
  for a `RigidMotion` $g=(R,a)$, $R$ a linear isometry of $\mathbb{R}^3$ with $\det R=1$, $a\in\mathbb{R}^3$.
  `div_rigidVal` proves the image is divergence-free (trace of $R A R^{-1}$ equals trace of $A$).
* `CoadjointOrbit` now also requires every coordinate of $\omega$ to be differentiable at every point.
  Without it rigid motions do not act: `rotation_not_div_free` (module `RigidMotionDivergence`) gives a
  field with $\operatorname{div}=0$ everywhere whose rotation by $\pi/4$ has divergence $-1/2$ at the
  origin. **This changes an approved vocabulary definition and needs the author's sign-off.**
* (C1) is equivariance: `InvariantUnderCoadjointAction B` is
  $B(g\cdot\omega,g_*F,g_*G)=B(\omega,F,G)$ with $(g_*F)(\eta)=F(g^{-1}\cdot\eta)$ (`pushforward`).
  The paper states the same. The action of all of SDiff is not formalized.
* `tether_coadjoint_invariance`, `tetherKernel_C1` and `tetherKernelVel_C1` were deleted: with the real
  action they are not proved, because $\delta F$ is a `Classical.choose` among non-unique Gateaux
  representatives. `c1_c3_not_unique`, `scaled_tether_admissible`, `c1_c3_not_unique_vel` and
  `c1_c3_not_unique_vel_of_curl` now take (C1) for `TetherKernel κ` as a hypothesis.
* New, proved with standard axioms only: `polarizes_tetherKernel_iff` ($\mathcal{T}_\kappa$ satisfies
  (Pol) iff $\mathcal{T}_\kappa=0$), `tetherKernel_C1_of_polarizes`, and module `P1ClassEmptiness`:
  `p1_class_nonempty_iff_tetherKernel_eq_zero` (equivariant (C1)),
  `p1_class_plain_invariant_nonempty_iff` (plain invariance $B(g\cdot\omega,F,G)=B(\omega,F,G)$) and
  `p1_class_and_polarization`, which is Proposition `prop:pol-zero` of the paper.

**The emptiness question (Steps A and B).** The class of (P1)(a) is nonempty iff
$\mathcal{T}_\kappa=0$, under both forms of (C1). So emptiness is equivalent to
`∃ ω F G, TetherKernel κ ω F G ≠ 0` and nonemptiness to `TetherKernel κ = 0`. Lean proves neither:
both depend on which representative `Classical.choose` returns in `FunctionalDerivative`. Neither
emptiness nor nonemptiness is claimed; the paper says so in Remark `rem:c1-open`.

**The new lock.** The main lock's `paper_claim` states (C1) relationally (rotation $R$, $\det R=1$,
translation $a$, the moved point $g\omega$ and functionals $gF$, $gG$ given pointwise), independently
of `CoadjointAction`/`pushforward`; `invariantUnderCoadjointAction_iff` carries the correspondence.
`remaining-theorems` adds the claim `polzero` with main theorem
`FrohmanianSymplecticTether.P1ClassEmptiness.p1_class_and_polarization`. The lock regions, quotes and
paper sha256 were updated to the new text.

**Why `certifying` stays false.** The author's sign-off of December 1 covers the earlier lock and the
earlier `CoadjointOrbit`. The new lock text and the changed `CoadjointOrbit` definition have no
sign-off in his own words yet, so both locks carry `"certifying": false` with that reason, and the
truth gate stays red until he approves or changes them.

**Author's sign-off (December 3, 2026, 12:30 AM CT).** Benjamin Stanley Frohman, in his words: "I approve
the new (C1) lock and the differentiable CoadjointOrbit". This covers the main lock with (C1) as
rigid-motion equivariance under the real action, the changed `CoadjointOrbit` (differentiable
coordinates), and the lock `remaining-theorems` with the claim `polzero`, as stated in the update of
2026-12-02 above. Both locks now carry `"certifying": true`. No check of the gate was changed.
