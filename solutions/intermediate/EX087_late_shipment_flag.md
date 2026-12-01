# EX087 · Late shipment flag — Solution

[⬅ Problem statement](../../exercises/intermediate/01_logical_functions.md#ex087) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/logical-functions/01_if_ifs_and_or_not.md)

**Concept:** IF + AND with date difference · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=IF(AND(C2-B2>5,N2<>"Cancelled"),"Late","On time")
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

- Subtracting dates gives the number of days between them.

**Results rows 2–6:**

| | Verified result |
|---|---|
| Row 2 | `On time` |
| Row 3 | `Late` |
| Row 4 | `On time` |
| Row 5 | `On time` |
| Row 6 | `On time` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **19** (EX087).
The checking formula used there:

```excel
=IF(AND(Sales!C2-Sales!B2>5,Sales!N2<>"Cancelled"),"Late","On time")
```
