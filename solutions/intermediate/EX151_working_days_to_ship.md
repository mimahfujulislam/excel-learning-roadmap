# EX151 · Working days to ship — Solution

[⬅ Problem statement](../../exercises/intermediate/05_date_functions.md#ex151) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/date-functions/README.md)

**Concept:** NETWORKDAYS · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=NETWORKDAYS(B2,C2,Holidays!$A$2:$A$12)
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

**Rows 2–4:**

| | Verified result |
|---|---|
| Row 2 | `2` |
| Row 3 | `6` |
| Row 4 | `1` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **83** (EX151).
The checking formula used there:

```excel
=NETWORKDAYS(Sales!B2,Sales!C2,Holidays!$A$2:$A$12)
```
