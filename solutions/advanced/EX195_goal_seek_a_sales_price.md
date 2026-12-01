# EX195 · Goal Seek a sales price — Solution

[⬅ Problem statement](../../exercises/advanced/02_what_if_analysis.md#ex195) · [Solutions index](README.md) · [📘 Topic guide](../../data-analysis/06_what_if_analysis.md)

**Concept:** Goal Seek · **Difficulty:** ⭐⭐ Medium

## Step-by-step

1. **Data → What-If Analysis → Goal Seek**.
2. Set cell: `B3` · To value: `0.35` · By changing cell: `B2` → OK.
3. Algebra check: price = cost ÷ (1 − margin).

## How it works & expected result

**Answer:**

| | Verified result |
|---|---|
| Result | `215.38` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **16** (EX195).
The checking formula used there:

```excel
=140/(1-0.35)
```
