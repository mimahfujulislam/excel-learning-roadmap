# EX055 · Count customers and recorded ages — Solution

[⬅ Problem statement](../../exercises/basic/02_aggregate_functions.md#ex055) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/basic-functions/02_sum_average_min_max_count.md)

**Concept:** COUNTA & COUNT · **Difficulty:** ⭐ Easy

## Formula

```excel
=COUNTA(Customers!A2:A201)  /  =COUNT(Customers!I2:I201)
```

## How it works & expected result

**Results:**

| | Verified result |
|---|---|
| Value 1 | `200` |
| Value 2 | `200` |

## Check it yourself

Open [`basic_solutions_workbook.xlsx`](basic_solutions_workbook.xlsx) → sheet **Answers** → row **24** (EX055).
The checking formula used there:

```excel
=COUNTA(Customers!A2:A201)
```
