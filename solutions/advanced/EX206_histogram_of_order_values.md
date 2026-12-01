# EX206 · Histogram of order values — Solution

[⬅ Problem statement](../../exercises/advanced/03_visualization.md#ex206) · [Solutions index](README.md) · [📘 Topic guide](../../visualization/README.md)

**Concept:** Histogram · **Difficulty:** ⭐⭐ Medium

## Step-by-step

1. Excel 2016+: select L1:L1001 → **Insert → Statistic Chart → Histogram**.
2. Right-click the horizontal axis → Format Axis → **Bin width = 500**.
3. Older versions: Data Analysis ToolPak → Histogram, or COUNTIFS bins + column chart.

## How it works & expected result

**Counts for 0–500, 500–1000 and ≥ 2000:**

| | Verified result |
|---|---|
| Value 1 | `421` |
| Value 2 | `275` |
| Value 3 | `116` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **27** (EX206).
The checking formula used there:

```excel
=COUNTIFS(Sales!L2:L1001,">=0",Sales!L2:L1001,"<500")
```
