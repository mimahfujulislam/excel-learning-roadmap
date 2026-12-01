# EX066 · Count and average of visible rows — Solution

[⬅ Problem statement](../../exercises/basic/04_subtotal_errors.md#ex066) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/basic-functions/04_subtotal_and_errors.md)

**Concept:** SUBTOTAL(103 / 101) · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=SUBTOTAL(103,Sales!A2:A1001)   and   =SUBTOTAL(101,Sales!L2:L1001)
```

## How it works & expected result

**Values you should see when the filter Category = Furniture is applied (count, average):**

| | Verified result |
|---|---|
| Value 1 | `144.00` |
| Value 2 | `804.65` |

## Check it yourself

Open [`basic_solutions_workbook.xlsx`](basic_solutions_workbook.xlsx) → sheet **Answers** → row **35** (EX066).
The checking formula used there:

```excel
=COUNTIF(Sales!F2:F1001,"Furniture")
```
