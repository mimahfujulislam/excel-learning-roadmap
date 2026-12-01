# EX013 · AutoFill number and date series — Solution

[⬅ Problem statement](../../exercises/beginner/03_autofill_flashfill.md#ex013) · [Solutions index](README.md) · [📘 Topic guide](../../fundamentals/08_autofill_flash_fill.md)

**Concept:** AutoFill · **Difficulty:** ⭐ Easy

## Step-by-step

1. (a) Type `1` in A1 and `2` in A2, select both, drag the fill handle (small square at bottom-right) down to row 100. Or: type 1, then **Home → Fill → Series** → Stop value 100.
2. (b) Type `31-Jan-2026` in B1, drag the fill handle to B12, click the **Auto Fill Options** icon and choose **Fill Months**. Excel keeps the last day of each month.
3. (c) Type `Mon` in C1 and drag down 14 rows — Excel recognises day names automatically.

## How it works & expected result

**Expected result:** A100 = 100, B12 = 31-Dec-2026, C14 = Sun.

## Check it yourself

Open [`beginner_solutions_workbook.xlsx`](beginner_solutions_workbook.xlsx) → sheet **Answers** → row **14** (EX013).
