# EX091 · Count orders of 1,000 or more — Solution

[⬅ Problem statement](../../exercises/intermediate/02_conditional_aggregation.md#ex091) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/logical-functions/03_conditional_aggregation.md)

**Concept:** COUNTIF with operators · **Difficulty:** ⭐ Easy

## Formula

```excel
=COUNTIF(Sales!L2:L1001,">=1000")
```

## How it works & expected result

- Operators go inside quotes: `">=1000"`. With a cell: `">="&Q2`.

**Result:**

| | Verified result |
|---|---|
| Result | `304` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **23** (EX091).
