# EX237 · Merge queries (lookup in Power Query) — Solution

[⬅ Problem statement](../../exercises/advanced/06_power_query_power_pivot_dax.md#ex237) · [Solutions index](README.md) · [📘 Topic guide](../../advanced-excel/04_power_query.md)

**Concept:** Merge Queries, Custom Column · **Difficulty:** ⭐⭐⭐ Challenging

## Step-by-step

1. Load both CSVs as queries (connection only).
2. Select Sales → **Home → Merge Queries** → choose Products, click ProductID in both → Join *Left Outer* → OK.
3. Expand the new column (↔ icon) → tick ProductName, UnitCost.
4. **Add Column → Custom Column**: `[Revenue] - [Quantity] * [UnitCost]`, type Decimal.

## How it works & expected result

**Sum of the Profit column after loading:**

| | Verified result |
|---|---|
| Result | `292,634.47` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **58** (EX237).
The checking formula used there:

```excel
=SUMPRODUCT(Sales!L2:L1001-Sales!I2:I1001*SUMIF(Products!A2:A40,Sales!E2:E1001,Products!F2:F40))
```
