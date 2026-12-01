# EX068 · Avoid division-by-zero errors with IF — Solution

[⬅ Problem statement](../../exercises/basic/04_subtotal_errors.md#ex068) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/basic-functions/04_subtotal_and_errors.md)

**Concept:** Basic error prevention with IF · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=IF(C2=0,"",E2/C2)
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

- `IF(test, value_if_true, value_if_false)` (Level 3) checks the denominator first.

**First three ratios:**

| | Verified result |
|---|---|
| Row 2 | `0.58` |
| Row 3 | `0.23` |
| Row 4 | `1.34` |

## Check it yourself

Open [`basic_solutions_workbook.xlsx`](basic_solutions_workbook.xlsx) → sheet **Answers** → row **37** (EX068).
The checking formula used there:

```excel
=IF(Inventory!C2=0,"",Inventory!E2/Inventory!C2)
```
