# EX089 · Revenue by category from a criteria cell — Solution

[⬅ Problem statement](../../exercises/intermediate/02_conditional_aggregation.md#ex089) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/logical-functions/03_conditional_aggregation.md)

**Concept:** SUMIF with cell criteria · **Difficulty:** ⭐ Easy

## Formula

```excel
=SUMIF(Sales!$F$2:$F$1001,Q2,Sales!$L$2:$L$1001)
```

## How it works & expected result

- Pointing to a cell makes the formula reusable — change Q2 to `Furniture` and the result updates.

**Result for Electronics:**

| | Verified result |
|---|---|
| Result | `438,449.36` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **21** (EX089).
The checking formula used there:

```excel
=SUMIF(Sales!F2:F1001,"Electronics",Sales!L2:L1001)
```
