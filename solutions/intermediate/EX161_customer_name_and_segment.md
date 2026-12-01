# EX161 · Customer name and segment — Solution

[⬅ Problem statement](../../exercises/intermediate/06_lookup_functions.md#ex161) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/lookup-functions/README.md)

**Concept:** VLOOKUP · **Difficulty:** ⭐ Easy

## Formula

```excel
=VLOOKUP(D2,Customers!$A$2:$J$201,2,FALSE)   and   ...,7,FALSE)
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

**Rows 2–4 (name – segment):**

| | Verified result |
|---|---|
| Row 2 | `Maria Jackson – Consumer` |
| Row 3 | `Liam Brown – Small Business` |
| Row 4 | `Yuki Hussain – Consumer` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **93** (EX161).
The checking formula used there:

```excel
=VLOOKUP(Sales!D2,Customers!$A$2:$J$201,2,FALSE)&" – "&VLOOKUP(Sales!D2,Customers!$A$2:$J$201,7,FALSE)
```
