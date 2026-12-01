# EX203 · Regional share doughnut chart — Solution

[⬅ Problem statement](../../exercises/advanced/03_visualization.md#ex203) · [Solutions index](README.md) · [📘 Topic guide](../../visualization/README.md)

**Concept:** Pie/Doughnut · **Difficulty:** ⭐ Easy

## Step-by-step

1. Region summary → Insert → Pie → Doughnut.
2. Chart Elements → Data Labels → More Options → tick **Percentage**, untick Value.
3. Use pie/doughnut only for parts of a whole with ≤ 6 slices.

## How it works & expected result

**Shares (North, South, East, West):**

| | Verified result |
|---|---|
| Value 1 | `24.9%` |
| Value 2 | `21.4%` |
| Value 3 | `28.2%` |
| Value 4 | `25.5%` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **24** (EX203).
The checking formula used there:

```excel
=SUMIF(Sales!G2:G1001,"North",Sales!L2:L1001)/SUM(Sales!L2:L1001)
```
