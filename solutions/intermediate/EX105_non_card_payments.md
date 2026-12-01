# EX105 · Non-card payments — Solution

[⬅ Problem statement](../../exercises/intermediate/02_conditional_aggregation.md#ex105) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/logical-functions/03_conditional_aggregation.md)

**Concept:** COUNTIF with <> · **Difficulty:** ⭐ Easy

## Formula

```excel
=COUNTIF(Sales!M2:M1001,"<>Credit Card")
```

## How it works & expected result

- `"<>Credit Card"` means *not equal to*.

**Result:**

| | Verified result |
|---|---|
| Result | `506` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **37** (EX105).
