# EX157 · Retirement date — Solution

[⬅ Problem statement](../../exercises/intermediate/05_date_functions.md#ex157) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/date-functions/README.md)

**Concept:** EDATE · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=EDATE(H2,65*12)
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

**Rows 2–4:**

| | Verified result |
|---|---|
| Row 2 | `12-Jun-2050` |
| Row 3 | `05-May-2060` |
| Row 4 | `31-Mar-2043` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **89** (EX157).
The checking formula used there:

```excel
=EDATE(Employees!H2,65*12)
```
