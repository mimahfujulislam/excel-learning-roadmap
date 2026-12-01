# EX040 · Monthly gross pay — Solution

[⬅ Problem statement](../../exercises/basic/01_formulas_references.md#ex040) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/basic-functions/01_understanding_formulas.md)

**Concept:** Combining operators · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=D2+E2+F2+G2*H2+I2
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

- Multiplication happens first (overtime hours × rate), then all the parts are added.

**First three rows:**

| | Verified result |
|---|---|
| Row 2 | `4,132.05` |
| Row 3 | `5,642.01` |
| Row 4 | `6,187.27` |

## Check it yourself

Open [`basic_solutions_workbook.xlsx`](basic_solutions_workbook.xlsx) → sheet **Answers** → row **9** (EX040).
The checking formula used there:

```excel
=Payroll!D2+Payroll!E2+Payroll!F2+Payroll!G2*Payroll!H2+Payroll!I2
```
