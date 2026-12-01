# EX200 · Monthly revenue line chart — Solution

[⬅ Problem statement](../../exercises/advanced/03_visualization.md#ex200) · [Solutions index](README.md) · [📘 Topic guide](../../visualization/README.md)

**Concept:** Line chart · **Difficulty:** ⭐⭐ Medium

## Step-by-step

1. Create Month (Jan…Dec) and Revenue columns using the *Monthly revenue trend* exercise.
2. Select both columns → **Insert → Charts → Line with Markers**.
3. Click **+** (Chart Elements) → Chart Title, Axis Titles. Click the December point twice → right-click → Add Data Label.
4. See **EX-Charts** in the advanced solution workbook.

## How it works & expected result

**Data points for January and December:**

| | Verified result |
|---|---|
| Value 1 | `47,204.91` |
| Value 2 | `96,446.02` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **21** (EX200).
The checking formula used there:

```excel
=SUMIFS(Sales!L2:L1001,Sales!B2:B1001,">="&DATE(2025,1,1),Sales!B2:B1001,"<="&EOMONTH(DATE(2025,1,1),0))
```
