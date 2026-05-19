# llmlang-math v0.1.5

The standard mathematical library for `llmlang`, implemented in **pure `llmlang`** (no external dependencies).

## Features
- **Core Arithmetic:** `abs`, `sgn`, `mod` (v0.1.5 pure).
- **Trigonometry (16.16 Fixed-Point):** `sin`, `cos`, `tan` (Taylor approx), `PI`, `TAU`, `HALF_PI`.
- **Theory & Recursion:** `factorial`, `power`.
- **Geometry:** `sqrt` (Newton's method), `hypot`, `dist`.
- **Comparison & Bitwise:** `min`, `max`, `eq`, `lt`, `gt`, `bit_and`, `bit_or`, `bit_xor`.

## Fixed-Point Standard
Trigonometric and real-value functions use **16.16 fixed-point arithmetic**:
- `1.0` = `65536`
- `PI` $\approx$ `205887`

## Usage
Include `include/math.llms` in your LLM context or import the functions in your `.llm` file:

```llm
I math sin
I math PI

: main
  @ sin @ PI  // Returns 0 (approx)
```

## Build
```bash
make
```
Generates `lib/math.o` and `include/math.llms`.
