# EX033 · Operator precedence — Solution

[⬅ Problem statement](../../exercises/basic/01_formulas_references.md#ex033) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/basic-functions/01_understanding_formulas.md)

**Concept:** Arithmetic operators & precedence · **Difficulty:** ⭐ Easy

## How it works & expected result

- Excel follows **PEMDAS/BODMAS**: Parentheses → Exponent `^` → Multiply/Divide → Add/Subtract.
- `2+3*4` → multiply first: 3×4 = 12, then 2+12 = **14**.
- `(2+3)*4` → parentheses first: 5×4 = **20**.
- `2^3*2` → 2³ = 8, then 8×2 = **16**.

| | Verified result |
|---|---|
| Value 1 | `14` |
| Value 2 | `20` |
| Value 3 | `16` |

## Check it yourself

Open [`basic_solutions_workbook.xlsx`](basic_solutions_workbook.xlsx) → sheet **Answers** → row **2** (EX033).
The checking formula used there:

```excel
=2+3*4
```
