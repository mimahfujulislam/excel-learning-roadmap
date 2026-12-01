# EX188 · Text to Columns — Solution

[⬅ Problem statement](../../exercises/advanced/01_data_management.md#ex188) · [Solutions index](README.md) · [📘 Topic guide](../../data-analysis/README.md)

**Concept:** Text to Columns · **Difficulty:** ⭐ Easy

## Step-by-step

1. Insert an empty column to the right of B (Text to Columns overwrites neighbours).
2. Select B2:B201 → **Data → Text to Columns** → Delimited → tick **Space** → Finish.

## How it works & expected result

**Row 2 after splitting (first, last):**

| | Verified result |
|---|---|
| Value 1 | `Sofia` |
| Value 2 | `Lopez` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **9** (EX188).
The checking formula used there:

```excel
=LEFT(Customers!B2,FIND(" ",Customers!B2)-1)
```
