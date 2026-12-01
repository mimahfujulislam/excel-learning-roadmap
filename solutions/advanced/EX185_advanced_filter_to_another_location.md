# EX185 · Advanced Filter to another location — Solution

[⬅ Problem statement](../../exercises/advanced/01_data_management.md#ex185) · [Solutions index](README.md) · [📘 Topic guide](../../data-analysis/README.md)

**Concept:** Advanced Filter · **Difficulty:** ⭐⭐⭐ Challenging

## Step-by-step

1. Above or beside the data create a **criteria range**: headers `Category | Region | Quantity` and below them `Furniture | West | >=3` (same row = AND, different rows = OR).
2. Create an **output header** row with `OrderID | SalesRep | Revenue` where you want the extract.
3. Click the data → **Data → Sort & Filter → Advanced** → *Copy to another location*.
4. List range = Sales table; Criteria range = your criteria; Copy to = the output headers → OK.
5. Advanced Filter can only copy to the **active** sheet — start it from the destination sheet.

## How it works & expected result

**Rows extracted:**

| | Verified result |
|---|---|
| Result | `22` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **6** (EX185).
The checking formula used there:

```excel
=COUNTIFS(Sales!F2:F1001,"Furniture",Sales!G2:G1001,"West",Sales!I2:I1001,">=3")
```
