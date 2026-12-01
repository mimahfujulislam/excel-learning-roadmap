# EX102 · Regional revenue summary table — Solution

[⬅ Problem statement](../../exercises/intermediate/02_conditional_aggregation.md#ex102) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/logical-functions/03_conditional_aggregation.md)

**Concept:** SUMIF with absolute ranges · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=SUMIF(Sales!$G$2:$G$1001,$A2,Sales!$L$2:$L$1001)
```

## How it works & expected result

- Ranges are absolute so they don't shift; `$A2` moves down to A3, A4, A5.

**Results (North, South, East, West):**

| | Verified result |
|---|---|
| Value 1 | `226,208.37` |
| Value 2 | `194,401.17` |
| Value 3 | `255,927.21` |
| Value 4 | `231,970.40` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **34** (EX102).
The checking formula used there:

```excel
=SUMIF(Sales!G2:G1001,"North",Sales!L2:L1001)
```
