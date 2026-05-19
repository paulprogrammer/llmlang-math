# llmlang-math Versioning Policy

This project adheres to **Semantic Versioning (SemVer) 2.0.0**, adapted for the `llmlang` ecosystem.

## Version Anchor
The library is currently anchored at **v0.1.0**.

## Release Increments

### Major (X.0.0)
- Incompatible changes to exported `.llms` signatures (removing functions, changing required arity, renaming shapes).
- Significant architectural shifts that break backward compatibility for autonomous agents.

### Minor (0.X.0)
- Adding new exported functions or shapes (`X : name` or `X # Shape`).
- Upgrading the required `llmlang` compiler version (e.g., moving from v0.1.3 to v0.1.5 requirements).
- Adding new categories of mathematical operations (e.g., moving from core math to complex analysis).

### Patch (0.0.X)
- Token optimizations (increasing code density without changing behavior or signatures).
- Internal logic bug fixes.
- Documentation and metadata updates.

## Pre-1.0.0 Stability
As is standard with SemVer, the `0.y.z` phase is for initial development. Breaking changes may occur in Minor versions until the library reaches `1.0.0`.
