# EX196 · Goal Seek a loan payment — Solution

[⬅ Problem statement](../../exercises/advanced/02_what_if_analysis.md#ex196) · [Solutions index](README.md) · [📘 Topic guide](../../data-analysis/06_what_if_analysis.md)

**Concept:** Goal Seek + PMT · **Difficulty:** ⭐⭐⭐ Challenging

## Step-by-step

1. B1 = 20000 (guess), B2 = 7%, B3 = 60, B4 = `=PMT(B2/12,B3,-B1)`.
2. Goal Seek: Set B4 To 450 By changing B1.
3. Exact formula: `=PV(7%/12,60,-450)`.

## How it works & expected result

**Answer:**

| | Verified result |
|---|---|
| Result | `22,725.90` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **17** (EX196).
The checking formula used there:

```excel
=PV(0.07/12,60,-450)
```
