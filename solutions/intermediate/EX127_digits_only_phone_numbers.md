# EX127 · Digits-only phone numbers — Solution

[⬅ Problem statement](../../exercises/intermediate/04_text_functions.md#ex127) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/text-functions/README.md)

**Concept:** Nested SUBSTITUTE + RIGHT · **Difficulty:** ⭐⭐⭐ Challenging

## Formula

```excel
=RIGHT(SUBSTITUTE(SUBSTITUTE(SUBSTITUTE(SUBSTITUTE(SUBSTITUTE(C2,"(",""),")","")," ",""),"-",""),".",""),10)
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

- Each `SUBSTITUTE(text, old, new)` removes one kind of character (replaces it with "").
- `RIGHT(...,10)` drops a leading country code `+1`.

**Rows 2–5:**

| | Verified result |
|---|---|
| Row 2 | `9787251719` |
| Row 3 | `5374642586` |
| Row 4 | `5639879525` |
| Row 5 | `3777794394` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **59** (EX127).
The checking formula used there:

```excel
=RIGHT(SUBSTITUTE(SUBSTITUTE(SUBSTITUTE(SUBSTITUTE(SUBSTITUTE(MessyContacts!C2,"(",""),")","")," ",""),"-",""),".",""),10)
```
