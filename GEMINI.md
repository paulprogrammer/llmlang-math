# llmlang-math: Standard Mathematical Library for llmlang

A high-performance, token-optimized mathematical library implemented in `llmlang`.

## Project Structure
- `src/`: Source `.llm` files.
- `include/`: `.llms` signature files (generated).
- `tests/`: Verification scripts and `.llm` tests.

## Conventions
- **Naming:** Lowercase with underscores for functions. Uppercase for constants.
- **Precision:** Defaults to `f64` (if supported) or `i64` fixed-point where necessary.
- **Export:** All public functions must be prefixed with `X`.

## Build & Test
Use the `Makefile` to generate `.o` and `.llms` files.
