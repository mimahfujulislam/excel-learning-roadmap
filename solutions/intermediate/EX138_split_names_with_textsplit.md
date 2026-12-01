# EX138 · Split names with TEXTSPLIT — Solution

[⬅ Problem statement](../../exercises/intermediate/04_text_functions.md#ex138) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/text-functions/README.md)

**Concept:** TEXTSPLIT · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=TEXTSPLIT(B2," ")
```

> **Version note:** this function needs **Microsoft 365 or Excel 2021+** (it also works in Excel for the web).

## How it works & expected result

**TEXTSPLIT spills the parts to the right. The checked values below come from the equivalent LEFT/MID formulas (first name, last name for row 2):**

| | Verified result |
|---|---|
| Value 1 | `Sofia` |
| Value 2 | `Lopez` |

## Alternative / older Excel versions

Older versions: **Data → Text to Columns** (Delimited → Space) or the LEFT/FIND and MID/FIND formulas.

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **70** (EX138).
The checking formula used there:

```excel
=LEFT(Customers!B2,FIND(" ",Customers!B2)-1)
```
