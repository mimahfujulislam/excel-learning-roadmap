# EX126 · Standardise emails — Solution

[⬅ Problem statement](../../exercises/intermediate/04_text_functions.md#ex126) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/text-functions/README.md)

**Concept:** LOWER + TRIM · **Difficulty:** ⭐ Easy

## Formula

```excel
=LOWER(TRIM(B2))
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

**Rows 2–4:**

| | Verified result |
|---|---|
| Row 2 | `ava.jackson@mail.com` |
| Row 3 | `patricia.williams@mail.com` |
| Row 4 | `matthew.kim@mail.com` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **58** (EX126).
The checking formula used there:

```excel
=LOWER(TRIM(MessyContacts!B2))
```
