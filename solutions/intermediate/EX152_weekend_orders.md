# EX152 · Weekend orders — Solution

[⬅ Problem statement](../../exercises/intermediate/05_date_functions.md#ex152) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/date-functions/README.md)

**Concept:** WEEKDAY · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=WEEKDAY(B2,2)
```

## How it works & expected result

- The second argument `2` makes Monday = 1. Without it, Sunday = 1.

**Results (weekday of row 2, weekend orders):**

| | Verified result |
|---|---|
| Value 1 | `3` |
| Value 2 | `282` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **84** (EX152).
The checking formula used there:

```excel
=WEEKDAY(Sales!B2,2)
```
