# EX207 · Waterfall from budget to actual — Solution

[⬅ Problem statement](../../exercises/advanced/03_visualization.md#ex207) · [Solutions index](README.md) · [📘 Topic guide](../../visualization/README.md)

**Concept:** Waterfall chart · **Difficulty:** ⭐⭐⭐ Challenging

## Step-by-step

1. Table: `Budget` (total), one row per category with Actual − Budget, `Actual` (total).
2. Insert → **Waterfall** (Excel 2016+).
3. Click the Budget and Actual bars → right-click → **Set as Total**.

## How it works & expected result

**Start (total budget) and end (total actual):**

| | Verified result |
|---|---|
| Value 1 | `760,500.00` |
| Value 2 | `705,126.81` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **28** (EX207).
The checking formula used there:

```excel
=SUM(Budget!C2:C37)
```
