# EX135 · Readable order sentence — Solution

[⬅ Problem statement](../../exercises/intermediate/04_text_functions.md#ex135) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/text-functions/README.md)

**Concept:** TEXT + & · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
="Order "&A2&" on "&TEXT(B2,"dd-mmm-yyyy")&" worth "&TEXT(L2,"$#,##0.00")
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

- Joining a date directly shows its serial number (45658). `TEXT(value, format)` controls how it looks.

**Rows 2–4:**

| | Verified result |
|---|---|
| Row 2 | `Order SO-10001 on 01-Jan-2025 worth $402.61` |
| Row 3 | `Order SO-10002 on 02-Jan-2025 worth $84.58` |
| Row 4 | `Order SO-10003 on 03-Jan-2025 worth $883.26` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **67** (EX135).
The checking formula used there:

```excel
="Order "&Sales!A2&" on "&TEXT(Sales!B2,"dd-mmm-yyyy")&" worth "&TEXT(Sales!L2,"$#,##0.00")
```
