# EX015 · Flash Fill – first names — Solution

[⬅ Problem statement](../../exercises/beginner/03_autofill_flashfill.md#ex015) · [Solutions index](README.md) · [📘 Topic guide](../../fundamentals/08_autofill_flash_fill.md)

**Concept:** Flash Fill · **Difficulty:** ⭐ Easy

## Formula

```excel
=LEFT(Customers!B2,FIND(" ",Customers!B2)-1)
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## Step-by-step

1. Right-click column header **C** → **Insert**. Type `FirstName` in C1.
2. In C2 type the first name from B2, in C3 the first name from B3.
3. Press `Ctrl+E` (**Data → Flash Fill**). Excel detects the pattern and fills the rest.
4. Flash Fill results are static text: they do **not** update if column B changes.

## How it works & expected result

**A formula equivalent (covered in Level 4) is `=LEFT(B2,FIND(" ",B2)-1)`. Expected first rows:**

| | Verified result |
|---|---|
| Row 2 | `Sofia` |
| Row 3 | `Lucas` |
| Row 4 | `Kenji` |

## Check it yourself

Open [`beginner_solutions_workbook.xlsx`](beginner_solutions_workbook.xlsx) → sheet **Answers** → row **16** (EX015).
