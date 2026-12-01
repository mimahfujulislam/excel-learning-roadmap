# EX035 · Recalculate revenue after discount — Solution

[⬅ Problem statement](../../exercises/basic/01_formulas_references.md#ex035) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/basic-functions/01_understanding_formulas.md)

**Concept:** Arithmetic with parentheses · **Difficulty:** ⭐ Easy

## Formula

```excel
=ROUND(I2*J2*(1-K2),2)
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

- `1-K2` turns a discount of 10% (0.10) into the share actually paid (0.90).
- Parentheses force the subtraction to happen **before** the multiplication.

**`ROUND(...,2)` rounds to cents. The checking formula subtracts column L, so every result should be **0** (no difference):**

| | Verified result |
|---|---|
| Row 2 | `0.00` |
| Row 3 | `0.00` |
| Row 4 | `0.00` |

## Check it yourself

Open [`basic_solutions_workbook.xlsx`](basic_solutions_workbook.xlsx) → sheet **Answers** → row **4** (EX035).
The checking formula used there:

```excel
=ROUND(Sales!I2*Sales!J2*(1-Sales!K2),2)-Sales!L2
```
