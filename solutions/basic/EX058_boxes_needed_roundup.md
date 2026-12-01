# EX058 · Boxes needed (ROUNDUP) — Solution

[⬅ Problem statement](../../exercises/basic/03_rounding_math.md#ex058) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/basic-functions/03_rounding_and_math.md)

**Concept:** ROUNDUP · **Difficulty:** ⭐ Easy

## Formula

```excel
=ROUNDUP(I2/6,0)
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

- `I2/6` gives a fraction such as 3.17; `ROUNDUP(...,0)` always rounds **away from zero**, giving 4.

**Results for the first three orders:**

| | Verified result |
|---|---|
| Row 2 | `4` |
| Row 3 | `1` |
| Row 4 | `5` |

## Check it yourself

Open [`basic_solutions_workbook.xlsx`](basic_solutions_workbook.xlsx) → sheet **Answers** → row **27** (EX058).
The checking formula used there:

```excel
=ROUNDUP(Sales!I2/6,0)
```
