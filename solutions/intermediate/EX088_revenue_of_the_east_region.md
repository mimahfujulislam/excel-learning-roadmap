# EX088 · Revenue of the East region — Solution

[⬅ Problem statement](../../exercises/intermediate/02_conditional_aggregation.md#ex088) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/logical-functions/03_conditional_aggregation.md)

**Concept:** SUMIF · **Difficulty:** ⭐ Easy

## Formula

```excel
=SUMIF(Sales!G2:G1001,"East",Sales!L2:L1001)
```

## How it works & expected result

- `SUMIF(range, criteria, sum_range)` — check column G, add matching values in column L.

**Result:**

| | Verified result |
|---|---|
| Result | `255,927.21` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **20** (EX088).
