# EX147 · Probation end date — Solution

[⬅ Problem statement](../../exercises/intermediate/05_date_functions.md#ex147) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/date-functions/README.md)

**Concept:** EDATE · **Difficulty:** ⭐ Easy

## Formula

```excel
=EDATE(G2,6)
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

- `EDATE(start, months)` moves by whole months and handles month lengths (31-Aug + 6 months = 28/29-Feb).

**Rows 2–4:**

| | Verified result |
|---|---|
| Row 2 | `24-Jul-2015` |
| Row 3 | `31-Jul-2022` |
| Row 4 | `17-Sep-2013` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **79** (EX147).
The checking formula used there:

```excel
=EDATE(Employees!G2,6)
```
