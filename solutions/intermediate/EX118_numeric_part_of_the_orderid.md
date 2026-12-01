# EX118 · Numeric part of the OrderID — Solution

[⬅ Problem statement](../../exercises/intermediate/04_text_functions.md#ex118) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/text-functions/README.md)

**Concept:** RIGHT · **Difficulty:** ⭐ Easy

## Formula

```excel
=RIGHT(A2,5)
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

- `RIGHT(text, n)` returns the last n characters.

**Rows 2–4:**

| | Verified result |
|---|---|
| Row 2 | `10001` |
| Row 3 | `10002` |
| Row 4 | `10003` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **50** (EX118).
The checking formula used there:

```excel
=RIGHT(Sales!A2,5)
```
