# EX034 · Calculate gross order value — Solution

[⬅ Problem statement](../../exercises/basic/01_formulas_references.md#ex034) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/basic-functions/01_understanding_formulas.md)

**Concept:** Multiplication & relative references · **Difficulty:** ⭐ Easy

## Formula

```excel
=I2*J2
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

- Type `=I2*J2` in O2 — `I2` is the Quantity and `J2` the UnitPrice of the same order.
- Double-click the fill handle to copy it down. Because the references are **relative**, row 3 automatically becomes `=I3*J3`, and so on.

**Results for the first three orders:**

| | Verified result |
|---|---|
| Row 2 | `402.61` |
| Row 3 | `84.58` |
| Row 4 | `929.75` |

## Check it yourself

Open [`basic_solutions_workbook.xlsx`](basic_solutions_workbook.xlsx) → sheet **Answers** → row **3** (EX034).
The checking formula used there:

```excel
=Sales!I2*Sales!J2
```
