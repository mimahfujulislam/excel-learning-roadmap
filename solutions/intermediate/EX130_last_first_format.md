# EX130 · Last, First format — Solution

[⬅ Problem statement](../../exercises/intermediate/04_text_functions.md#ex130) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/text-functions/README.md)

**Concept:** CONCATENATE · **Difficulty:** ⭐ Easy

## Formula

```excel
=CONCATENATE(C2,", ",B2)
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

**Rows 2–4:**

| | Verified result |
|---|---|
| Row 2 | `Patel, Kevin` |
| Row 3 | `Lee, Andrew` |
| Row 4 | `Hall, Matthew` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **62** (EX130).
The checking formula used there:

```excel
=CONCATENATE(Employees!C2,", ",Employees!B2)
```
