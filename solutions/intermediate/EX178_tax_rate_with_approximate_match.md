# EX178 · Tax rate with approximate match — Solution

[⬅ Problem statement](../../exercises/intermediate/06_lookup_functions.md#ex178) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/lookup-functions/README.md)

**Concept:** VLOOKUP TRUE · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=J2*VLOOKUP(J2,TaxBrackets!$A$2:$B$5,2,TRUE)
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

**Rows 2–5:**

| | Verified result |
|---|---|
| Row 2 | `4,240.00` |
| Row 3 | `5,470.00` |
| Row 4 | `5,990.00` |
| Row 5 | `5,580.00` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **110** (EX178).
The checking formula used there:

```excel
=Employees!J2*VLOOKUP(Employees!J2,TaxBrackets!$A$2:$B$5,2,TRUE)
```
