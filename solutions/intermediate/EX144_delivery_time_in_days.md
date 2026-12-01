# EX144 · Delivery time in days — Solution

[⬅ Problem statement](../../exercises/intermediate/05_date_functions.md#ex144) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/date-functions/README.md)

**Concept:** Date subtraction · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=C2-B2   and   =AVERAGE(C2:C1001-B2:B1001)
```

## How it works & expected result

- Format the result as **General/Number**, otherwise Excel may show it as a date.
- The average can also be written without an array: (sum of ship dates − sum of order dates) ÷ count.

**Results (row 2, average):**

| | Verified result |
|---|---|
| Value 1 | `4.00` |
| Value 2 | `3.93` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **76** (EX144).
The checking formula used there:

```excel
=Sales!C2-Sales!B2
```
