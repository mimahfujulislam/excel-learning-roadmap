# EX181 · Multi-level sort — Solution

[⬅ Problem statement](../../exercises/advanced/01_data_management.md#ex181) · [Solutions index](README.md) · [📘 Topic guide](../../data-analysis/README.md)

**Concept:** Custom sort (multiple levels) · **Difficulty:** ⭐ Easy

## Step-by-step

1. Click any cell in the table → **Data → Sort**.
2. Sort by **Region**, Order *A to Z*.
3. **Add Level** → Then by **Revenue**, Order *Largest to Smallest* → OK.
4. Alphabetically *East* comes first, so the first row is East's largest order.

## How it works & expected result

**First row after sorting (OrderID, Revenue):**

| | Verified result |
|---|---|
| Value 1 | `SO-10077` |
| Value 2 | `4,719.96` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **2** (EX181).
The checking formula used there:

```excel
=INDEX(Sales!A2:A1001,MATCH(MAXIFS(Sales!L2:L1001,Sales!G2:G1001,"East"),Sales!L2:L1001,0))
```
