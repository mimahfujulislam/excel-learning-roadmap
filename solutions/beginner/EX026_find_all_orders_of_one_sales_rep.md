# EX026 · Find all orders of one sales rep — Solution

[⬅ Problem statement](../../exercises/beginner/05_rows_columns_find_freeze.md#ex026) · [Solutions index](README.md) · [📘 Topic guide](../../fundamentals/10_rows_columns_management.md)

**Concept:** Find · **Difficulty:** ⭐ Easy

## Step-by-step

1. Press `Ctrl+F`, type `Farhan Ali`, click **Find All**.
2. The dialog lists every match and shows `N cell(s) found` at the bottom.
3. Click **Options** to limit the search to *Within: Sheet* and *Look in: Values*.

## How it works & expected result

**The COUNTIF formula confirms the number of matches:**

| | Verified result |
|---|---|
| Result | `138` |

## Check it yourself

Open [`beginner_solutions_workbook.xlsx`](beginner_solutions_workbook.xlsx) → sheet **Answers** → row **27** (EX026).
The checking formula used there:

```excel
=COUNTIF(Sales!H2:H1001,"Farhan Ali")
```
