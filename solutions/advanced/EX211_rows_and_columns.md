# EX211 · Rows and columns — Solution

[⬅ Problem statement](../../exercises/advanced/04_pivot_tables.md#ex211) · [Solutions index](README.md) · [📘 Topic guide](../../pivot-tables/README.md)

**Concept:** Rows, Columns, Values · **Difficulty:** ⭐ Easy

## Step-by-step

1. Drag Category → Rows, Region → Columns, Revenue → Values.

## How it works & expected result

**Furniture × North:**

| | Verified result |
|---|---|
| Result | `25,469.86` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **32** (EX211).
The checking formula used there:

```excel
=SUMIFS(Sales!L2:L1001,Sales!F2:F1001,"Furniture",Sales!G2:G1001,"North")
```
