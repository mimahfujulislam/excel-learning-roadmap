# EX146 · Tenure as years and months — Solution

[⬅ Problem statement](../../exercises/intermediate/05_date_functions.md#ex146) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/date-functions/README.md)

**Concept:** DATEDIF y & ym · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=DATEDIF(G2,DATE(2025,12,31),"y")&" yrs "&DATEDIF(G2,DATE(2025,12,31),"ym")&" mths"
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

**Rows 2–4:**

| | Verified result |
|---|---|
| Row 2 | `10 yrs 11 mths` |
| Row 3 | `3 yrs 11 mths` |
| Row 4 | `12 yrs 9 mths` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **78** (EX146).
The checking formula used there:

```excel
=DATEDIF(Employees!G2,DATE(2025,12,31),"y")&" yrs "&DATEDIF(Employees!G2,DATE(2025,12,31),"ym")&" mths"
```
