# EX129 · Full name with & and CONCAT — Solution

[⬅ Problem statement](../../exercises/intermediate/04_text_functions.md#ex129) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/text-functions/README.md)

**Concept:** & operator, CONCAT · **Difficulty:** ⭐ Easy

## Formula

```excel
=B2&" "&C2   or   =CONCAT(B2," ",C2)
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

- CONCAT (Excel 2019/365) replaces the older CONCATENATE; `&` works in every version.

**Rows 2–4:**

| | Verified result |
|---|---|
| Row 2 | `Kevin Patel` |
| Row 3 | `Andrew Lee` |
| Row 4 | `Matthew Hall` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **61** (EX129).
The checking formula used there:

```excel
=CONCAT(Employees!B2," ",Employees!C2)
```
