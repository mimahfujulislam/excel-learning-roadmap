# EX240 · DAX measures — Solution

[⬅ Problem statement](../../exercises/advanced/06_power_query_power_pivot_dax.md#ex240) · [Solutions index](README.md) · [📘 Topic guide](../../advanced-excel/04_power_query.md)

**Concept:** DAX: SUM, COUNTROWS, DIVIDE, CALCULATE · **Difficulty:** ⭐⭐⭐ Challenging

## Step-by-step

1. **Power Pivot → Measures → New Measure** (or type in the calculation area under the table).
2. Measures calculate in the **filter context** of each pivot cell — the same measure gives a different answer per region, month, etc.
3. `DIVIDE` handles division by zero safely; `CALCULATE` changes the filter context.

## How it works & expected result

**Grand-total values of the four measures:**

| | Verified result |
|---|---|
| Value 1 | `908,507.15` |
| Value 2 | `1,000.00` |
| Value 3 | `908.51` |
| Value 4 | `738,218.83` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **61** (EX240).
The checking formula used there:

```excel
=SUM(Sales!L2:L1001)
```
