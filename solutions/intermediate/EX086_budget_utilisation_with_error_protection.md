# EX086 · Budget utilisation with error protection — Solution

[⬅ Problem statement](../../exercises/intermediate/01_logical_functions.md#ex086) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/logical-functions/01_if_ifs_and_or_not.md)

**Concept:** IFERROR around a ratio · **Difficulty:** ⭐⭐⭐ Challenging

## Formula

```excel
=IFERROR(SUMIFS(Expenses!F:F,Expenses!C:C,"HR",Expenses!D:D,"Training")/SUMIFS(Budget!C:C,Budget!A:A,"HR",Budget!B:B,"Training"),0)
```

## How it works & expected result

- SUMIFS (next topic) adds values that meet several conditions.

**Result:**

| | Verified result |
|---|---|
| Result | `105.2%` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **18** (EX086).
The checking formula used there:

```excel
=IFERROR(SUMIFS(Expenses!F2:F601,Expenses!C2:C601,"HR",Expenses!D2:D601,"Training")/SUMIFS(Budget!C2:C37,Budget!A2:A37,"HR",Budget!B2:B37,"Training"),0)
```
