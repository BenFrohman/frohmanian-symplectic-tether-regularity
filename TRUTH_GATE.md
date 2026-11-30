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
   new `axiom` anywhere outside the draft directories in `TRUTH_GATE.lock`.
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

* `lake build` succeeds, with no `sorry` warning outside the draft directories;
* no `sorry` / `admit` / `native_decide` / `axiom` token outside the draft directories
  (comments and strings excluded);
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
| **KERNEL/PROOF** | `lake build` fails; `sorry`/`admit`/`native_decide`/`axiom` outside the draft dirs; nonstandard axioms; a missing or ill-typed locked declaration; `intended_correspondence` fails to check | `KERNEL/PROOF FAILURE (a proof does not check)` and `This is a proof failure`, with the failing lines | Fix the proof. **This is the only class ever described as a proof failure.** |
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
* sha256: `bd1970a80e7342878fc193da00a7d5699611b87d63ac51799a5f542473e7e034`
* Section: Section 1 "Introduction and Single-Sentence Final Product Form", Theorem "Master Product Theorem", all four parts (P1)-(P4)
* Main theorem(s): `FrohmanianSymplecticTether.FinalProductTheorem.frohmanian_metriplectic_system_canonical_uniqueness_and_global_regularity_product_theorem`
* Lock file: `TRUTH_GATE.lock`; semantics: `FrohmanianSymplecticTether/Semantics.lean`; lint vocabulary: `TRUTH_GATE.vocabulary.json`

Verbatim quote:

```
\begin{theorem}[Master Product Theorem: \texttt{frohmanian\_metriplectic\_system\_canonical\_uniqueness\_and\_global\_regularity\_product\_theorem}]
Fix $\kappa>0$. Points $x$ range over Lean's \texttt{T3}, which is $\mathbb{R}^3$ with Lebesgue measure; all integrals are over \texttt{T3}. An orbit point $\omega$ is a field $\omega:\texttt{T3}\to\mathbb{R}^3$ with $\operatorname{div}\omega=0$ everywhere (\texttt{CoadjointOrbit}); a functional is a map $F$ from orbit points to $\mathbb{R}$, and $F+G$ is the pointwise sum. Write $\delta F(\omega)$ for \texttt{FunctionalDerivative}~$F$~$\omega$, $u_\omega$ for \texttt{velocity\_from\_vorticity}~$\omega$, $\Pi_u v=v-\bigl(\int\langle v,u\rangle\big/\int\|u\|^2\bigr)u$ for \texttt{Pi\_u}, $H$ for \texttt{KineticEnergyHamiltonian}, $g\cdot\omega$ for \texttt{CoadjointAction}~$g$~$\omega$ (defined to be $\omega$), $\{F,G\}(\omega)$ for \texttt{ClassicalBracket}~$F$~$G$~$\omega$, and
\[
\mathcal{T}_\kappa(\omega,F,G)=-\kappa\int\|\omega(x)\|^2\,\bigl\langle\Pi_{u_\omega}\delta F(\omega)(x),\,\Pi_{u_\omega}\delta G(\omega)(x)\bigr\rangle\,dx
\]
for \texttt{TetherKernel}~$\kappa$. For a map $B$ sending an orbit point and two functionals to a real number, consider the conditions: (Sym) $B(\omega,F,G)=B(\omega,G,F)$; (C1) $B(g\cdot\omega,F,G)=B(\omega,F,G)$ for every $g:\texttt{T3}\to\texttt{T3}$; (C2) $B(\omega,F,H)=0$; (C3) $B(\omega,F,F)\le-\kappa\int\|\omega(x)\|^2\|\Pi_{u_\omega}\delta F(\omega)(x)\|^2\,dx$; (Sat) $B(\omega,F,F)=\mathcal{T}_\kappa(\omega,F,F)$; (Pol) $2B(\omega,F,G)=B(\omega,F+G,F+G)-B(\omega,F,F)-B(\omega,G,G)$; each for all $\omega,F,G$. Then the following hold.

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
