# EX173 · Weekday names with CHOOSE — Solution

[⬅ Problem statement](../../exercises/intermediate/06_lookup_functions.md#ex173) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/lookup-functions/README.md)

**Concept:** CHOOSE · **Difficulty:** ⭐ Easy

## Formula

```excel
=CHOOSE(WEEKDAY(B2,2),"Mon","Tue","Wed","Thu","Fri","Sat","Sun")
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

- `CHOOSE(index, value1, value2, …)` picks the nth value from the list.

**Rows 2–4:**

| | Verified result |
|---|---|
| Row 2 | `Wed` |
| Row 3 | `Thu` |
| Row 4 | `Fri` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **105** (EX173).
The checking formula used there:

```excel
=CHOOSE(WEEKDAY(Sales!B2,2),"Mon","Tue","Wed","Thu","Fri","Sat","Sun")
```
