# EX197 · One-variable data table — Solution

[⬅ Problem statement](../../exercises/advanced/02_what_if_analysis.md#ex197) · [Solutions index](README.md) · [📘 Topic guide](../../data-analysis/06_what_if_analysis.md)

**Concept:** Data Table (one variable) · **Difficulty:** ⭐⭐⭐ Challenging

## Step-by-step

1. Input cells: B1 = 25000, B2 = 5%, B3 = 60. In E1 enter `=PMT(B2/12,B3,-B1)`.
2. D2:D8 = 4%, 5% … 10%. Select D1:E8.
3. **What-If Analysis → Data Table** → Column input cell: `B2` → OK.

## How it works & expected result

**Payments at 4 %, 7 % and 10 %:**

| | Verified result |
|---|---|
| Value 1 | `460.41` |
| Value 2 | `495.03` |
| Value 3 | `531.18` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **18** (EX197).
The checking formula used there:

```excel
=PMT(0.04/12,60,-25000)
```
