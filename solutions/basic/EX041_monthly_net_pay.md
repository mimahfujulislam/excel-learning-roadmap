# EX041 · Monthly net pay — Solution

[⬅ Problem statement](../../exercises/basic/01_formulas_references.md#ex041) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/basic-functions/01_understanding_formulas.md)

**Concept:** Referencing a calculated column · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=L2-J2-K2
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

- Formulas can reference other formulas: L2 already holds GrossPay.

**Net pay for the first three rows:**

| | Verified result |
|---|---|
| Row 2 | `3,540.05` |
| Row 3 | `5,047.01` |
| Row 4 | `5,465.27` |

## Check it yourself

Open [`basic_solutions_workbook.xlsx`](basic_solutions_workbook.xlsx) → sheet **Answers** → row **10** (EX041).
The checking formula used there:

```excel
=(Payroll!D2+Payroll!E2+Payroll!F2+Payroll!G2*Payroll!H2+Payroll!I2)-Payroll!J2-Payroll!K2
```
