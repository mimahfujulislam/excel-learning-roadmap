# EX080 · Probation status — Solution

[⬅ Problem statement](../../exercises/intermediate/01_logical_functions.md#ex080) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/logical-functions/01_if_ifs_and_or_not.md)

**Concept:** IF with dates · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=IF(G2>DATE(2025,6,30),"Probation","Confirmed")
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

- Never type a date as text inside a comparison (`G2>"30/06/2025"` compares text). Use `DATE(year,month,day)`.

**Number of employees on probation:**

| | Verified result |
|---|---|
| Result | `2` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **12** (EX080).
The checking formula used there:

```excel
=COUNTIF(Employees!G2:G151,">"&DATE(2025,6,30))
```
