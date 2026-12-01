# EX092 · West furniture revenue — Solution

[⬅ Problem statement](../../exercises/intermediate/02_conditional_aggregation.md#ex092) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/logical-functions/03_conditional_aggregation.md)

**Concept:** SUMIFS · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=SUMIFS(Sales!L2:L1001,Sales!G2:G1001,"West",Sales!F2:F1001,"Furniture")
```

## How it works & expected result

- `SUMIFS(sum_range, criteria_range1, criteria1, criteria_range2, criteria2, …)` — note the **sum range comes first** (opposite of SUMIF).

**Result:**

| | Verified result |
|---|---|
| Result | `33,621.25` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **24** (EX092).
