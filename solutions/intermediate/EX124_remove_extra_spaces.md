# EX124 · Remove extra spaces — Solution

[⬅ Problem statement](../../exercises/intermediate/04_text_functions.md#ex124) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/text-functions/README.md)

**Concept:** TRIM · **Difficulty:** ⭐ Easy

## Formula

```excel
=TRIM(A2)
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

- `TRIM` removes leading/trailing spaces and reduces multiple inner spaces to one.

**Results (cleaned first name, characters removed):**

| | Verified result |
|---|---|
| Value 1 | `AVA JACKSON` |
| Value 2 | `2` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **56** (EX124).
The checking formula used there:

```excel
=TRIM(MessyContacts!A2)
```
