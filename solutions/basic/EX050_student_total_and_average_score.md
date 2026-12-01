# EX050 · Student total and average score — Solution

[⬅ Problem statement](../../exercises/basic/02_aggregate_functions.md#ex050) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/basic-functions/02_sum_average_min_max_count.md)

**Concept:** SUM & AVERAGE across a row · **Difficulty:** ⭐ Easy

## Formula

```excel
L: =SUM(F2:J2)    M: =AVERAGE(F2:J2)
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

- Functions work on rows just as on columns: `F2:J2` is the five scores of one student.

**Totals for the first three students:**

| | Verified result |
|---|---|
| Row 2 | `386` |
| Row 3 | `287` |
| Row 4 | `276` |

## Check it yourself

Open [`basic_solutions_workbook.xlsx`](basic_solutions_workbook.xlsx) → sheet **Answers** → row **19** (EX050).
The checking formula used there:

```excel
=SUM(Students!F2:J2)
```
