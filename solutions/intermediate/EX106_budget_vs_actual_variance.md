# EX106 · Budget vs actual variance — Solution

[⬅ Problem statement](../../exercises/intermediate/02_conditional_aggregation.md#ex106) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/logical-functions/03_conditional_aggregation.md)

**Concept:** SUMIFS across two sheets · **Difficulty:** ⭐⭐⭐ Challenging

## Formula

```excel
=SUMIFS(Expenses!$F$2:$F$601,Expenses!$C$2:$C$601,"Finance",Expenses!$D$2:$D$601,"Travel")-SUMIFS(Budget!$C$2:$C$37,Budget!$A$2:$A$37,"Finance",Budget!$B$2:$B$37,"Travel")
```

## How it works & expected result

- SUMIFS also works as a 'lookup' when the combination is unique (one budget row).

**Result:**

| | Verified result |
|---|---|
| Result | `-13,278.46` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **38** (EX106).
