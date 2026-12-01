# EX125 · Proper-case names — Solution

[⬅ Problem statement](../../exercises/intermediate/04_text_functions.md#ex125) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/text-functions/README.md)

**Concept:** PROPER + TRIM · **Difficulty:** ⭐ Easy

## Formula

```excel
=PROPER(TRIM(A2))
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

**Rows 2–5:**

| | Verified result |
|---|---|
| Row 2 | `Ava Jackson` |
| Row 3 | `Patricia Williams` |
| Row 4 | `Matthew Kim` |
| Row 5 | `Kevin Wright` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **57** (EX125).
The checking formula used there:

```excel
=PROPER(TRIM(MessyContacts!A2))
```
