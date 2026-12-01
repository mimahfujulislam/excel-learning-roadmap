# EX056 · Revenue with PRODUCT — Solution

[⬅ Problem statement](../../exercises/basic/03_rounding_math.md#ex056) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/basic-functions/03_rounding_and_math.md)

**Concept:** PRODUCT · **Difficulty:** ⭐ Easy

## Formula

```excel
=PRODUCT(I2,J2,1-K2)
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

- `PRODUCT` multiplies all its arguments; it is handy when multiplying many cells: `=PRODUCT(A1:A10)`.

**First three orders:**

| | Verified result |
|---|---|
| Row 2 | `402.61` |
| Row 3 | `84.58` |
| Row 4 | `883.26` |

## Check it yourself

Open [`basic_solutions_workbook.xlsx`](basic_solutions_workbook.xlsx) → sheet **Answers** → row **25** (EX056).
The checking formula used there:

```excel
=PRODUCT(Sales!I2,Sales!J2,1-Sales!K2)
```
