# EX078 · Quantity discount tier (IFS) — Solution

[⬅ Problem statement](../../exercises/intermediate/01_logical_functions.md#ex078) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/logical-functions/01_if_ifs_and_or_not.md)

**Concept:** IFS · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=IFS(I2>=20,15%,I2>=10,10%,I2>=5,5%,TRUE,0)
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

**Rows 2–5 (quantities and tiers):**

| | Verified result |
|---|---|
| Row 2 | `10.0%` |
| Row 3 | `0.0%` |
| Row 4 | `15.0%` |
| Row 5 | `0.0%` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **10** (EX078).
The checking formula used there:

```excel
=IFS(Sales!I2>=20,15%,Sales!I2>=10,10%,Sales!I2>=5,5%,TRUE,0)
```
