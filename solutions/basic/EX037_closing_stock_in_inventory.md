# EX037 · Closing stock in inventory — Solution

[⬅ Problem statement](../../exercises/basic/01_formulas_references.md#ex037) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/basic-functions/01_understanding_formulas.md)

**Concept:** Addition & subtraction · **Difficulty:** ⭐ Easy

## Formula

```excel
=C2+D2-E2
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

- Add what came in to what you started with, subtract what went out.

**First three products:**

| | Verified result |
|---|---|
| Row 2 | `77` |
| Row 3 | `287` |
| Row 4 | `84` |

## Check it yourself

Open [`basic_solutions_workbook.xlsx`](basic_solutions_workbook.xlsx) → sheet **Answers** → row **6** (EX037).
The checking formula used there:

```excel
=Inventory!C2+Inventory!D2-Inventory!E2
```
