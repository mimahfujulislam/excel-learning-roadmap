# EX039 · Discount price matrix (mixed references) — Solution

[⬅ Problem statement](../../exercises/basic/01_formulas_references.md#ex039) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/basic-functions/01_understanding_formulas.md)

**Concept:** Mixed references ($B2, C$1) · **Difficulty:** ⭐⭐⭐ Challenging

## Formula

```excel
=$B2*(1-C$1)
```

## How it works & expected result

- `$B2` locks the **column** (always read the price in column B) but lets the row change.
- `C$1` locks the **row** (always read the rate in row 1) but lets the column change.
- Copied to F6, the formula becomes `=$B6*(1-F$1)`.

**Checked values: C2 (product 1, 0%), F2 (product 1, 15%), E6 (product 5, 10%):**

| | Verified result |
|---|---|
| Value 1 | `1,179.99` |
| Value 2 | `1,002.99` |
| Value 3 | `319.49` |

## Check it yourself

Open [`basic_solutions_workbook.xlsx`](basic_solutions_workbook.xlsx) → sheet **Answers** → row **8** (EX039).
The checking formula used there:

```excel
=Products!E2*(1-0)
```
