# EX103 · Monthly revenue trend — Solution

[⬅ Problem statement](../../exercises/intermediate/02_conditional_aggregation.md#ex103) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/logical-functions/03_conditional_aggregation.md)

**Concept:** SUMIFS + EOMONTH · **Difficulty:** ⭐⭐⭐ Challenging

## Formula

```excel
=SUMIFS(Sales!$L$2:$L$1001,Sales!$B$2:$B$1001,">="&A2,Sales!$B$2:$B$1001,"<="&EOMONTH(A2,0))
```

## How it works & expected result

- `EOMONTH(date,0)` returns the last day of the same month.

**Results for January, June and December:**

| | Verified result |
|---|---|
| Value 1 | `47,204.91` |
| Value 2 | `54,753.05` |
| Value 3 | `96,446.02` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **35** (EX103).
The checking formula used there:

```excel
=SUMIFS(Sales!L2:L1001,Sales!B2:B1001,">="&DATE(2025,1,1),Sales!B2:B1001,"<="&EOMONTH(DATE(2025,1,1),0))
```
