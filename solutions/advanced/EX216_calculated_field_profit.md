# EX216 · Calculated field: profit — Solution

[⬅ Problem statement](../../exercises/advanced/04_pivot_tables.md#ex216) · [Solutions index](README.md) · [📘 Topic guide](../../pivot-tables/README.md)

**Concept:** Calculated fields · **Difficulty:** ⭐⭐⭐ Challenging

## Step-by-step

1. Source: add `Cost` with `=I2*INDEX(Products!F:F,MATCH(E2,Products!A:A,0))`, then **PivotTable Analyze → Refresh**.
2. **PivotTable Analyze → Fields, Items & Sets → Calculated Field** → Name `Profit`, Formula `=Revenue-Cost`.
3. Calculated fields work on **sums** of the fields, not row by row.

## How it works & expected result

**Total profit:**

| | Verified result |
|---|---|
| Result | `292,634.47` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **37** (EX216).
The checking formula used there:

```excel
=SUMPRODUCT(Sales!L2:L1001-Sales!I2:I1001*SUMIF(Products!A2:A40,Sales!E2:E1001,Products!F2:F40))
```
