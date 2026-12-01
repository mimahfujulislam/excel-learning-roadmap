# EX128 · Mask phone numbers — Solution

[⬅ Problem statement](../../exercises/intermediate/04_text_functions.md#ex128) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/text-functions/README.md)

**Concept:** REPLACE · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=REPLACE(D2,7,3,"***")
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

- `REPLACE(old_text, start, num_chars, new_text)` swaps characters **by position**; SUBSTITUTE swaps **by content**.

**Rows 2–4:**

| | Verified result |
|---|---|
| Row 2 | `(558) ***-1982` |
| Row 3 | `(468) ***-5408` |
| Row 4 | `(882) ***-4247` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **60** (EX128).
The checking formula used there:

```excel
=REPLACE(Customers!D2,7,3,"***")
```
