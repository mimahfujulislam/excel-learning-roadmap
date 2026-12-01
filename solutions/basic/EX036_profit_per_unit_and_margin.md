# EX036 · Profit per unit and margin % — Solution

[⬅ Problem statement](../../exercises/basic/01_formulas_references.md#ex036) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/basic-functions/01_understanding_formulas.md)

**Concept:** Subtraction, division & percentages · **Difficulty:** ⭐ Easy

## Formula

```excel
I: =E2-F2    J: =I2/E2
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

- Profit per unit = selling price − cost.
- Margin % = profit ÷ price. Format with **Percent Style** so 0.32 shows as 32%.

**Margin % for the first three products:**

| | Verified result |
|---|---|
| Row 2 | `32.1%` |
| Row 3 | `37.6%` |
| Row 4 | `37.3%` |

## Check it yourself

Open [`basic_solutions_workbook.xlsx`](basic_solutions_workbook.xlsx) → sheet **Answers** → row **5** (EX036).
The checking formula used there:

```excel
=(Products!E2-Products!F2)/Products!E2
```
