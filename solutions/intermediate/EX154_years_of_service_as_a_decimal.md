# EX154 · Years of service as a decimal — Solution

[⬅ Problem statement](../../exercises/intermediate/05_date_functions.md#ex154) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/date-functions/README.md)

**Concept:** YEARFRAC · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=YEARFRAC(G2,DATE(2025,12,31),1)
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

- Basis `1` uses actual day counts. YEARFRAC is useful for pro-rata bonuses and interest.

**Rows 2–4:**

| | Verified result |
|---|---|
| Row 2 | `10.93` |
| Row 3 | `3.92` |
| Row 4 | `12.79` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **86** (EX154).
The checking formula used there:

```excel
=YEARFRAC(Employees!G2,DATE(2025,12,31),1)
```
