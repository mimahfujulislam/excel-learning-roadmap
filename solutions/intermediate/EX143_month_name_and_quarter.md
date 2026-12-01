# EX143 · Month name and quarter — Solution

[⬅ Problem statement](../../exercises/intermediate/05_date_functions.md#ex143) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/date-functions/README.md)

**Concept:** TEXT, MONTH, ROUNDUP · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=TEXT(B2,"mmmm")   and   ="Q"&ROUNDUP(MONTH(B2)/3,0)
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

- Months 1–3 → 0.33–1 → ROUNDUP = 1 (Q1); months 4–6 → Q2 …

**Rows 2, 400, 1001:**

| | Verified result |
|---|---|
| Row 2 | `January / Q1` |
| Row 400 | `June / Q2` |
| Row 1001 | `December / Q4` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **75** (EX143).
The checking formula used there:

```excel
=TEXT(Sales!B2,"mmmm")&" / Q"&ROUNDUP(MONTH(Sales!B2)/3,0)
```
