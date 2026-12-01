# EX219 · Top 5 customers by revenue — Solution

[⬅ Problem statement](../../exercises/advanced/04_pivot_tables.md#ex219) · [Solutions index](README.md) · [📘 Topic guide](../../pivot-tables/README.md)

**Concept:** Pivot value filters & sorting · **Difficulty:** ⭐⭐ Medium

## Step-by-step

1. Row label ▾ → **Value Filters → Top 10** → Top **5** Items by Sum of Revenue.
2. Sort descending: right-click a value → Sort → Largest to Smallest.

## How it works & expected result

**#1 customer and their revenue:**

| | Verified result |
|---|---|
| Value 1 | `C0144` |
| Value 2 | `16,405.88` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **40** (EX219).
The checking formula used there:

```excel
=INDEX(Customers!A2:A201,MATCH(MAX(SUMIF(Sales!D2:D1001,Customers!A2:A201,Sales!L2:L1001)),SUMIF(Sales!D2:D1001,Customers!A2:A201,Sales!L2:L1001),0))
```
