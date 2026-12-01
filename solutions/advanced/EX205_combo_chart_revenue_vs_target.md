# EX205 · Combo chart: revenue vs target — Solution

[⬅ Problem statement](../../exercises/advanced/03_visualization.md#ex205) · [Solutions index](README.md) · [📘 Topic guide](../../visualization/README.md)

**Concept:** Combo chart & secondary axis · **Difficulty:** ⭐⭐⭐ Challenging

## Step-by-step

1. Table: Month | Revenue | Target (`=SUM(Targets!C2:C9)` for Jan …) | Attainment = Revenue/Target.
2. Select the table → **Insert → Combo → Custom Combination**: Revenue = Clustered Column, Target = Line, Attainment = Line + *Secondary Axis*.

## How it works & expected result

**January attainment:**

| | Verified result |
|---|---|
| Result | `72.1%` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **26** (EX205).
The checking formula used there:

```excel
=SUMIFS(Sales!L2:L1001,Sales!B2:B1001,">="&DATE(2025,1,1),Sales!B2:B1001,"<="&DATE(2025,1,31))/SUM(Targets!C2:C9)
```
