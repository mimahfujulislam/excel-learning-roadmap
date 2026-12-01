# EX204 · Scatter plot of quantity vs revenue — Solution

[⬅ Problem statement](../../exercises/advanced/03_visualization.md#ex204) · [Solutions index](README.md) · [📘 Topic guide](../../visualization/README.md)

**Concept:** Scatter + trendline · **Difficulty:** ⭐⭐ Medium

## Step-by-step

1. Select I1:I1001, Ctrl+select L1:L1001 → Insert → Scatter.
2. Right-click a point → Add Trendline → Linear → tick *Display R-squared*.
3. A weak correlation is expected: a few expensive laptops beat many cheap pens.

## How it works & expected result

**Correlation coefficient (R² = this value squared):**

| | Verified result |
|---|---|
| Result | `0.05` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **25** (EX204).
The checking formula used there:

```excel
=CORREL(Sales!I2:I1001,Sales!L2:L1001)
```
