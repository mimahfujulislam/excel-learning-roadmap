# EX104 · Largest order in South, lowest IT salary — Solution

[⬅ Problem statement](../../exercises/intermediate/02_conditional_aggregation.md#ex104) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/logical-functions/03_conditional_aggregation.md)

**Concept:** MAXIFS & MINIFS · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=MAXIFS(Sales!L2:L1001,Sales!G2:G1001,"South")   /   =MINIFS(Employees!J2:J151,Employees!E2:E151,"IT")
```

## How it works & expected result

**Results:**

| | Verified result |
|---|---|
| Value 1 | `4,719.96` |
| Value 2 | `42,900.00` |

## Alternative / older Excel versions

MAXIFS/MINIFS need Excel 2019/365. Older: array formula `{=MAX(IF(G2:G1001="South",L2:L1001))}` confirmed with Ctrl+Shift+Enter.

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **36** (EX104).
The checking formula used there:

```excel
=MAXIFS(Sales!L2:L1001,Sales!G2:G1001,"South")
```
