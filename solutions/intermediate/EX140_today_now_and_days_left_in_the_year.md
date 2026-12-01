# EX140 · Today, now and days left in the year — Solution

[⬅ Problem statement](../../exercises/intermediate/05_date_functions.md#ex140) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/date-functions/README.md)

**Concept:** TODAY, NOW · **Difficulty:** ⭐ Easy

## Formula

```excel
=TODAY()   =NOW()   =DATE(YEAR(TODAY()),12,31)-TODAY()
```

## Step-by-step

1. `TODAY()` returns the date only; `NOW()` returns date + time (format the cell as `dd-mmm-yyyy hh:mm`).
2. Both recalculate every time the workbook recalculates. To stamp a fixed date use `Ctrl+;` (date) or `Ctrl+Shift+;` (time).

## How it works & expected result

**Expected result:** The values change every day (they are *volatile*). Example: on 30-Nov-2026 the days-left formula returns **31**.

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **72** (EX140).
