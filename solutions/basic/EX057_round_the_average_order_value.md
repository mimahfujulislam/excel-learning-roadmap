# EX057 · Round the average order value — Solution

[⬅ Problem statement](../../exercises/basic/03_rounding_math.md#ex057) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/basic-functions/03_rounding_and_math.md)

**Concept:** ROUND with positive, zero and negative digits · **Difficulty:** ⭐ Easy

## Formula

```excel
=ROUND(AVERAGE(Sales!L2:L1001),2)   (then 0, then -2)
```

## How it works & expected result

- `ROUND(number, digits)`: digits > 0 → decimals, 0 → whole number, < 0 → tens/hundreds.

**Results:**

| | Verified result |
|---|---|
| Value 1 | `908.51` |
| Value 2 | `909.00` |
| Value 3 | `900.00` |

## Common mistake

Using cell formatting to 'round': formatting only changes the display — the full value is still used in later calculations.

## Check it yourself

Open [`basic_solutions_workbook.xlsx`](basic_solutions_workbook.xlsx) → sheet **Answers** → row **26** (EX057).
The checking formula used there:

```excel
=ROUND(AVERAGE(Sales!L2:L1001),2)
```
