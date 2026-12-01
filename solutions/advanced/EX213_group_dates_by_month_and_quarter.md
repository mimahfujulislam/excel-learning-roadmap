# EX213 · Group dates by month and quarter — Solution

[⬅ Problem statement](../../exercises/advanced/04_pivot_tables.md#ex213) · [Solutions index](README.md) · [📘 Topic guide](../../pivot-tables/README.md)

**Concept:** Grouping dates · **Difficulty:** ⭐⭐ Medium

## Step-by-step

1. Drag OrderDate to Rows (365 auto-groups). Otherwise right-click a date → **Group** → select Months and Quarters → OK.

## How it works & expected result

**Q4 revenue:**

| | Verified result |
|---|---|
| Result | `273,043.32` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **34** (EX213).
The checking formula used there:

```excel
=SUMIFS(Sales!L2:L1001,Sales!B2:B1001,">="&DATE(2025,10,1),Sales!B2:B1001,"<="&DATE(2025,12,31))
```
