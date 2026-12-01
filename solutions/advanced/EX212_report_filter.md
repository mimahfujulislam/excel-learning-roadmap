# EX212 · Report filter — Solution

[⬅ Problem statement](../../exercises/advanced/04_pivot_tables.md#ex212) · [Solutions index](README.md) · [📘 Topic guide](../../pivot-tables/README.md)

**Concept:** Filters area · **Difficulty:** ⭐ Easy

## Step-by-step

1. Drag OrderStatus → *Filters*; choose Delivered in the filter cell above the pivot.

## How it works & expected result

**Grand total:**

| | Verified result |
|---|---|
| Result | `738,218.83` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **33** (EX212).
The checking formula used there:

```excel
=SUMIF(Sales!N2:N1001,"Delivered",Sales!L2:L1001)
```
