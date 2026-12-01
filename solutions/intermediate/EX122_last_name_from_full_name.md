# EX122 · Last name from full name — Solution

[⬅ Problem statement](../../exercises/intermediate/04_text_functions.md#ex122) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/text-functions/README.md)

**Concept:** MID + FIND (or RIGHT + LEN + FIND) · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=MID(B2,FIND(" ",B2)+1,100)
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

- `FIND(" ",B2)` gives the position of the space.
- Start one character after it and take up to 100 characters (more than enough).
- Alternative: `=RIGHT(B2,LEN(B2)-FIND(" ",B2))`.

**Rows 2–4:**

| | Verified result |
|---|---|
| Row 2 | `Lopez` |
| Row 3 | `Kim` |
| Row 4 | `Walker` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **54** (EX122).
The checking formula used there:

```excel
=MID(Customers!B2,FIND(" ",Customers!B2)+1,100)
```
