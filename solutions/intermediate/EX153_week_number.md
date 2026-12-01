# EX153 · Week number — Solution

[⬅ Problem statement](../../exercises/intermediate/05_date_functions.md#ex153) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/date-functions/README.md)

**Concept:** WEEKNUM · **Difficulty:** ⭐ Easy

## Formula

```excel
=WEEKNUM(B2,2)
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

- `WEEKNUM(date, 2)` – weeks start on Monday. For ISO weeks use `ISOWEEKNUM`.

**Rows 2, 500, 1001:**

| | Verified result |
|---|---|
| Row 2 | `1` |
| Row 500 | `30` |
| Row 1001 | `1` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **85** (EX153).
The checking formula used there:

```excel
=WEEKNUM(Sales!B2,2)
```
