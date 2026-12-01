# EX059 · Full boxes only (ROUNDDOWN) and leftovers (MOD) — Solution

[⬅ Problem statement](../../exercises/basic/03_rounding_math.md#ex059) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/basic-functions/03_rounding_and_math.md)

**Concept:** ROUNDDOWN & MOD · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
Full boxes: =ROUNDDOWN(I2/6,0)     Leftover: =MOD(I2,6)
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

- `ROUNDDOWN` always rounds toward zero. `MOD(number, divisor)` returns the **remainder** of a division.

**First three orders (boxes + leftover):**

| | Verified result |
|---|---|
| Row 2 | `3 boxes + 1` |
| Row 3 | `0 boxes + 2` |
| Row 4 | `4 boxes + 1` |

## Check it yourself

Open [`basic_solutions_workbook.xlsx`](basic_solutions_workbook.xlsx) → sheet **Answers** → row **28** (EX059).
The checking formula used there:

```excel
=ROUNDDOWN(Sales!I2/6,0)&" boxes + "&MOD(Sales!I2,6)
```
