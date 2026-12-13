# Public Lean compilation lab

This branch is an isolated development sandbox for public Goldbach-related Lean/Mathlib examples and reusable public lemmas. It does not change the upstream verifier, the default branch, or official submission procedures.

- Toolchain and Mathlib revision are inherited from `lean/lean-toolchain` and the pinned Lake manifest.
- Add independent, explicitly publishable `.lean` files to `lean/PublicLeanLab/`; a push to this branch touching these files runs the public compilation workflow. `lean/PublicLeanLab.lean` is a smoke test.
- Each file is checked individually using `lake env lean`; this is not an official acceptance check, an axiom audit, or a guarantee that no `sorry` is present.
- Use the standard GitHub-hosted Ubuntu runner and Mathlib's prebuilt cache. No private repo checkout, credentials, private proof files, or unpublished target-specific results should be sent here, including through logs or artifacts.
- Private research remains in the private workspace. Only public/released code belongs here. For fork repositories, Actions may need enabling in the GitHub Actions tab before pushes trigger the workflow.
- See the Actions tab for results. Repeated pushes cancel superseded runs.
