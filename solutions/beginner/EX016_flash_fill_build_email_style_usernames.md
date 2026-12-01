# EX016 · Flash Fill – build email-style usernames — Solution

[⬅ Problem statement](../../exercises/beginner/03_autofill_flashfill.md#ex016) · [Solutions index](README.md) · [📘 Topic guide](../../fundamentals/08_autofill_flash_fill.md)

**Concept:** Flash Fill · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=LOWER(Employees!B2&"."&Employees!C2)
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## Step-by-step

1. Insert a new column next to LastName (or use column O). Type the header `Username`.
2. In the first data row type the username for that employee exactly in lower case.
3. Type a second example if Flash Fill guesses wrong, then press `Ctrl+E`.

## How it works & expected result

**Formula equivalent: `=LOWER(B2&"."&C2)`. Expected first rows:**

| | Verified result |
|---|---|
| Row 2 | `kevin.patel` |
| Row 3 | `andrew.lee` |
| Row 4 | `matthew.hall` |

## Check it yourself

Open [`beginner_solutions_workbook.xlsx`](beginner_solutions_workbook.xlsx) → sheet **Answers** → row **17** (EX016).
