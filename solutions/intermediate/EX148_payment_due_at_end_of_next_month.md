# EX148 · Payment due at end of next month — Solution

[⬅ Problem statement](../../exercises/intermediate/05_date_functions.md#ex148) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/date-functions/README.md)

**Concept:** EOMONTH · **Difficulty:** ⭐ Easy

## Formula

```excel
=EOMONTH(B2,1)
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

- `EOMONTH(start, months)` returns the last day of the month n months away.

**Rows 2, 300, 1001:**

| | Verified result |
|---|---|
| Row 2 | `28-Feb-2025` |
| Row 300 | `30-Jun-2025` |
| Row 1001 | `31-Jan-2026` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **80** (EX148).
The checking formula used there:

```excel
=EOMONTH(Sales!B2,1)
```
