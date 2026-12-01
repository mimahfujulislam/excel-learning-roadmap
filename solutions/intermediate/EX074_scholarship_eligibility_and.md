# EX074 · Scholarship eligibility (AND) — Solution

[⬅ Problem statement](../../exercises/intermediate/01_logical_functions.md#ex074) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/logical-functions/01_if_ifs_and_or_not.md)

**Concept:** IF + AND · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=IF(AND(M2>=80,K2>=0.9),"Eligible","Not eligible")
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

- `AND(...)` returns TRUE only when **all** conditions are TRUE.
- Attendance is stored as a fraction, so 90 % is `0.9`.

**Results for rows 2, 3, 19, 25, 32:**

| | Verified result |
|---|---|
| Row 2 | `Not eligible` |
| Row 3 | `Not eligible` |
| Row 19 | `Eligible` |
| Row 25 | `Eligible` |
| Row 32 | `Eligible` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **6** (EX074).
The checking formula used there:

```excel
=IF(AND(AVERAGE(Students!F2:J2)>=80,Students!K2>=0.9),"Eligible","Not eligible")
```
