# EX141 · Build a date from parts — Solution

[⬅ Problem statement](../../exercises/intermediate/05_date_functions.md#ex141) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/date-functions/README.md)

**Concept:** DATE · **Difficulty:** ⭐ Easy

## Formula

```excel
=DATE(2025,7,15)   and   =DATE(2025,7,15)+45
```

## How it works & expected result

- Dates are serial numbers (days since 1-Jan-1900), so adding 45 adds 45 days.

**Results:**

| | Verified result |
|---|---|
| Value 1 | `15-Jul-2025` |
| Value 2 | `29-Aug-2025` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **73** (EX141).
The checking formula used there:

```excel
=DATE(2025,7,15)
```
