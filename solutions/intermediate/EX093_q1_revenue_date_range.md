# EX093 · Q1 revenue (date range) — Solution

[⬅ Problem statement](../../exercises/intermediate/02_conditional_aggregation.md#ex093) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/logical-functions/03_conditional_aggregation.md)

**Concept:** SUMIFS with dates · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=SUMIFS(Sales!L2:L1001,Sales!B2:B1001,">="&DATE(2025,1,1),Sales!B2:B1001,"<="&DATE(2025,3,31))
```

## How it works & expected result

- Use the same column twice: once for the start date, once for the end date.
- Join operator and date with `&`: `">="&DATE(2025,1,1)`.

**Result:**

| | Verified result |
|---|---|
| Result | `187,196.57` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **25** (EX093).
