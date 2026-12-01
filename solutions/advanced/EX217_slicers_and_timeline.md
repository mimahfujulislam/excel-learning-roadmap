# EX217 · Slicers and timeline — Solution

[⬅ Problem statement](../../exercises/advanced/04_pivot_tables.md#ex217) · [Solutions index](README.md) · [📘 Topic guide](../../pivot-tables/README.md)

**Concept:** Slicers & Timelines · **Difficulty:** ⭐⭐ Medium

## Step-by-step

1. Click the pivot → **PivotTable Analyze → Insert Slicer** → tick Region, Category.
2. **Insert Timeline** → OrderDate → switch the timeline to *Quarters* and click Q3.
3. Connect one slicer to several pivots: right-click slicer → **Report Connections**.

## How it works & expected result

**Value shown:**

| | Verified result |
|---|---|
| Result | `9,505.39` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **38** (EX217).
The checking formula used there:

```excel
=SUMIFS(Sales!L2:L1001,Sales!G2:G1001,"West",Sales!F2:F1001,"Accessories",Sales!B2:B1001,">="&DATE(2025,7,1),Sales!B2:B1001,"<="&DATE(2025,9,30))
```
