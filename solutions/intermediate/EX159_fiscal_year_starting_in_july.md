# EX159 · Fiscal year starting in July — Solution

[⬅ Problem statement](../../exercises/intermediate/05_date_functions.md#ex159) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/date-functions/README.md)

**Concept:** YEAR + MONTH logic · **Difficulty:** ⭐⭐⭐ Challenging

## Formula

```excel
="FY"&(YEAR(B2)+(MONTH(B2)>=7))
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

- `(MONTH(B2)>=7)` is TRUE (=1) from July, adding one year.

**Rows 2 and 1001:**

| | Verified result |
|---|---|
| Row 2 | `FY2025` |
| Row 1001 | `FY2026` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **91** (EX159).
The checking formula used there:

```excel
="FY"&(YEAR(Sales!B2)+(MONTH(Sales!B2)>=7))
```
