# EX201 · Revenue by category column chart — Solution

[⬅ Problem statement](../../exercises/advanced/03_visualization.md#ex201) · [Solutions index](README.md) · [📘 Topic guide](../../visualization/README.md)

**Concept:** Column chart · **Difficulty:** ⭐ Easy

## Step-by-step

1. Summary table with SUMIF per category → sort the table descending by revenue.
2. Insert → Column → Clustered Column.
3. Format the axis numbers as `$#,##0,"K"`.

## How it works & expected result

**Values (Electronics, Furniture, Accessories, Office Supplies):**

| | Verified result |
|---|---|
| Value 1 | `438,449.36` |
| Value 2 | `115,870.03` |
| Value 3 | `160,857.60` |
| Value 4 | `193,330.16` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **22** (EX201).
The checking formula used there:

```excel
=SUMIF(Sales!F2:F1001,"Electronics",Sales!L2:L1001)
```
