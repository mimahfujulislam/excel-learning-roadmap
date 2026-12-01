# EX137 · Count words in a product name — Solution

[⬅ Problem statement](../../exercises/intermediate/04_text_functions.md#ex137) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/text-functions/README.md)

**Concept:** LEN + SUBSTITUTE · **Difficulty:** ⭐⭐⭐ Challenging

## Formula

```excel
=LEN(TRIM(B2))-LEN(SUBSTITUTE(TRIM(B2)," ",""))+1
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

- Words = spaces + 1. Spaces = length with spaces − length without spaces.

**Rows 2–4:**

| | Verified result |
|---|---|
| Row 2 | `3` |
| Row 3 | `3` |
| Row 4 | `3` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **69** (EX137).
The checking formula used there:

```excel
=LEN(TRIM(Products!B2))-LEN(SUBSTITUTE(TRIM(Products!B2)," ",""))+1
```
