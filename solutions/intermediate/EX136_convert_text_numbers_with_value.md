# EX136 · Convert text numbers with VALUE — Solution

[⬅ Problem statement](../../exercises/intermediate/04_text_functions.md#ex136) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/text-functions/README.md)

**Concept:** VALUE · **Difficulty:** ⭐ Easy

## Formula

```excel
=VALUE(RIGHT(A2,5))+1
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

- Text functions always return text. `VALUE` converts it to a number (so does `--RIGHT(A2,5)`).

**Rows 2–4:**

| | Verified result |
|---|---|
| Row 2 | `10,002` |
| Row 3 | `10,003` |
| Row 4 | `10,004` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **68** (EX136).
The checking formula used there:

```excel
=VALUE(RIGHT(Sales!A2,5))+1
```
