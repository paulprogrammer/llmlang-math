# Contributing to llmlang-math

First off, thank you for considering contributing to `llmlang-math`! It's people like you that make the `llmlang` ecosystem great.

## Legal Notice

By contributing to this project, you agree that your contributions will be licensed under its [Apache License 2.0](./LICENSE).

## How to Contribute

### Reporting Bugs
- Use the GitHub issue tracker to report bugs.
- Include a minimal reproducible example in `.llm` format if possible.
- Specify the `llmlang` compiler version used.

### Feature Requests
- Open an issue to discuss new mathematical functions or categories.
- High-density, token-optimized implementations are preferred.

### Pull Requests
1.  **Fork the repo** and create your branch from `main`.
2.  **Maintain Standards:**
    - Ensure all public functions are exported using `X`.
    - Adhere to **Linear Ownership** rules (ensure all variables are moved exactly once).
    - Avoid `E009` (stack mismatches) by balancing branches.
3.  **Tests:** Add a verification script in the `tests/` directory.
4.  **Signatures:** Run `make signatures` to ensure `include/*.llms` is updated.
5.  **Documentation:** Update the `README.md` if adding new features.

## Coding Style
- **Naming:** Lowercase with underscores for functions (e.g., `sin_core`).
- **UTF-8:** Use `⮞` for Move and `⚓` for Borrow as per v0.1.5+.
- **Density:** Favor the most compact AST representation to minimize token usage.

## Continuous Integration
Ensure that `make all test` passes locally before submitting your PR.
