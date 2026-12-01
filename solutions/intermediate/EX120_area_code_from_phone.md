# EX120 · Area code from phone — Solution

[⬅ Problem statement](../../exercises/intermediate/04_text_functions.md#ex120) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/text-functions/README.md)

**Concept:** MID · **Difficulty:** ⭐ Easy

## Formula

```excel
=MID(D2,2,3)
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

- `MID(text, start, length)`: start at character 2 (after the bracket) and take 3 characters.

**Rows 2–4:**

| | Verified result |
|---|---|
| Row 2 | `558` |
| Row 3 | `468` |
| Row 4 | `882` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **52** (EX120).
The checking formula used there:

```excel
=MID(Customers!D2,2,3)
```
