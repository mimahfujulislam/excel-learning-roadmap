# EX097 · Top performers — Solution

[⬅ Problem statement](../../exercises/intermediate/02_conditional_aggregation.md#ex097) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/logical-functions/03_conditional_aggregation.md)

**Concept:** COUNTIF · **Difficulty:** ⭐ Easy

## Formula

```excel
=COUNTIF(Employees!K2:K151,5)   /   =COUNTIF(Employees!K2:K151,">=4")
```

## How it works & expected result

**Results (rating 5, rating ≥ 4):**

| | Verified result |
|---|---|
| Value 1 | `18` |
| Value 2 | `64` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **29** (EX097).
The checking formula used there:

```excel
=COUNTIF(Employees!K2:K151,5)
```
