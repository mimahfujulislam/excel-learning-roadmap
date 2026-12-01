# EX180 · Inventory stock value — Solution

[⬅ Problem statement](../../exercises/intermediate/06_lookup_functions.md#ex180) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/lookup-functions/README.md)

**Concept:** INDEX/MATCH + arithmetic · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=(C2+D2-E2)*INDEX(Products!$F$2:$F$40,MATCH(A2,Products!$A$2:$A$40,0))
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

**Rows 2–4:**

| | Verified result |
|---|---|
| Row 2 | `61,708.57` |
| Row 3 | `206,927.00` |
| Row 4 | `45,786.72` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **112** (EX180).
The checking formula used there:

```excel
=(Inventory!C2+Inventory!D2-Inventory!E2)*INDEX(Products!$F$2:$F$40,MATCH(Inventory!A2,Products!$A$2:$A$40,0))
```
