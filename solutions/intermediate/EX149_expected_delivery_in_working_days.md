# EX149 · Expected delivery in working days — Solution

[⬅ Problem statement](../../exercises/intermediate/05_date_functions.md#ex149) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/date-functions/README.md)

**Concept:** WORKDAY · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=WORKDAY(B2,5,Holidays!$A$2:$A$12)
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

- `WORKDAY(start, days, [holidays])` skips Saturdays, Sundays and holiday dates.

**Rows 2–4:**

| | Verified result |
|---|---|
| Row 2 | `08-Jan-2025` |
| Row 3 | `09-Jan-2025` |
| Row 4 | `10-Jan-2025` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **81** (EX149).
The checking formula used there:

```excel
=WORKDAY(Sales!B2,5,Holidays!$A$2:$A$12)
```
