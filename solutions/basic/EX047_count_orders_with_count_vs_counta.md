# EX047 · Count orders with COUNT vs COUNTA — Solution

[⬅ Problem statement](../../exercises/basic/02_aggregate_functions.md#ex047) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/basic-functions/02_sum_average_min_max_count.md)

**Concept:** COUNT vs COUNTA · **Difficulty:** ⭐ Easy

## Formula

```excel
=COUNT(Sales!I2:I1001)  /  =COUNTA(Sales!A2:A1001)
```

## How it works & expected result

- `COUNT` counts **numbers** only. `COUNTA` counts **any non-empty** cell (text, numbers, dates…).
- OrderIDs such as `SO-10001` are text, so `COUNT(A2:A1001)` returns **0**.

**Results (COUNT on I, COUNTA on A, COUNT on A):**

| | Verified result |
|---|---|
| Value 1 | `1,000` |
| Value 2 | `1,000` |
| Value 3 | `0` |

## Check it yourself

Open [`basic_solutions_workbook.xlsx`](basic_solutions_workbook.xlsx) → sheet **Answers** → row **16** (EX047).
The checking formula used there:

```excel
=COUNT(Sales!I2:I1001)
```
