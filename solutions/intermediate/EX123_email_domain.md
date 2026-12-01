# EX123 · Email domain — Solution

[⬅ Problem statement](../../exercises/intermediate/04_text_functions.md#ex123) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/text-functions/README.md)

**Concept:** MID + FIND + IFERROR · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=IFERROR(MID(N2,FIND("@",N2)+1,100),"")
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

**Rows 2–4:**

| | Verified result |
|---|---|
| Row 2 | `company.com` |
| Row 3 | `company.com` |
| Row 4 | `company.com` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **55** (EX123).
The checking formula used there:

```excel
=IFERROR(MID(Employees!N2,FIND("@",Employees!N2)+1,100),"")
```
