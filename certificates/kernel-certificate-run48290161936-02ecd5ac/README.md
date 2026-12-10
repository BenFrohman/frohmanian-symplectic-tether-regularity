# Official CI kernel certificate: run 48290161936 on commit 02ecd5ac

`kernel-certificate-run48290161936.zip` is the GitHub Actions artifact `kernel-certificate`
(artifact id 16278076232) from the push run of the workflow "Kernel certificate":

- Run: https://github.com/BenFrohman/frohmanian-symplectic-tether-regularity/actions/runs/48290161936 (conclusion: success)
- Commit: 02ecd5acdbc56cf021157637ad51231a192f3612 (main, "Merge pull request #11 from BenFrohman/fix/lean-version-statements-20261209")
- Run date: 2026-12-09 05:19 CT (11:19 UTC)
- Artifact expires on GitHub: 2027-03-09
- Zip SHA-256: ece3e78ba76ba461106a8c64fe53d7c8d2906a5be83afba7bf43b8ce5ab2e681

The zip is committed byte-for-byte as GitHub produced it (downloaded from the artifact API; its
members were checked against `gh run download` of the same artifact). The Lean sources, lakefile,
lake-manifest.json and lean-toolchain at 02ecd5ac are identical to those on `main` when this file was added.

Contents (8 files, unmodified; SHA-256 of each in `SHA256SUMS.txt`):
KernelCertificateAudit.lean, axioms.raw.txt, axioms.txt, build.log, environment.txt, leanchecker.txt, modules.txt, sorry-scan.txt.

Result lines, quoted from the files:
- environment.txt: `lean-toolchain: leanprover/lean4:v4.30.0-rc1`
- build.log: `Build completed successfully (2775 jobs).`
- sorry-scan.txt: `RESULT: 0 hits`
- axioms.txt: `AUDIT PASS: 650 theorems in 25 modules depend only on propext, Classical.choice, Quot.sound (or on no axioms)`
- leanchecker.txt: `RESULT: 27 of 27 modules replayed through the kernel, 0 failures`

Why a zip and not the extracted files: the artifact's generated `KernelCertificateAudit.lean`
has no module header and is not a built module, so committing it extracted would put an
unbuilt `.lean` file in the tree. The zip keeps every artifact file exactly as CI produced it.

The older certificate files elsewhere in certificates/ (run 43937880141) are unchanged and kept as history.
