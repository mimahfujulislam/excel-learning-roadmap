# EX142 · Year, month, day columns — Solution

[⬅ Problem statement](../../exercises/intermediate/05_date_functions.md#ex142) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/date-functions/README.md)

**Concept:** YEAR, MONTH, DAY · **Difficulty:** ⭐ Easy

## Formula

```excel
=YEAR(B2)   =MONTH(B2)   =DAY(B2)
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

**Rows 2, 500, 1001 as Year-Month-Day:**

| | Verified result |
|---|---|
| Row 2 | `2025-1-1` |
| Row 500 | `2025-7-26` |
| Row 1001 | `2025-12-31` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **74** (EX142).
The checking formula used there:

```excel
=YEAR(Sales!B2)&"-"&MONTH(Sales!B2)&"-"&DAY(Sales!B2)
```
