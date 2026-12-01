# EX170 · Unit cost and profit per order — Solution

[⬅ Problem statement](../../exercises/intermediate/06_lookup_functions.md#ex170) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/lookup-functions/README.md)

**Concept:** INDEX + MATCH · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=L2-I2*INDEX(Products!$F$2:$F$40,MATCH(E2,Products!$A$2:$A$40,0))
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

**Rows 2–4:**

| | Verified result |
|---|---|
| Row 2 | `101.46` |
| Row 3 | `35.46` |
| Row 4 | `223.01` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **102** (EX170).
The checking formula used there:

```excel
=Sales!L2-Sales!I2*INDEX(Products!$F$2:$F$40,MATCH(Sales!E2,Products!$A$2:$A$40,0))
```
