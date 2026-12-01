# EX235 · Import a CSV with Power Query — Solution

[⬅ Problem statement](../../exercises/advanced/06_power_query_power_pivot_dax.md#ex235) · [Solutions index](README.md) · [📘 Topic guide](../../advanced-excel/04_power_query.md)

**Concept:** Power Query – import · **Difficulty:** ⭐ Easy

## Step-by-step

1. **Data → Get Data → From File → From Text/CSV** → choose the file → **Transform Data**.
2. Check the type icon on every column header (ABC = text, 123 = whole number, 1.2 = decimal, calendar = date).
3. Home → **Close & Load**. The query appears in *Queries & Connections* and can be refreshed when the CSV changes.

## How it works & expected result

**Expected result:** Query loaded: **1,000 rows**, 14 columns. Dates typed as *Date*, Discount as *Decimal*, Revenue as *Currency/Decimal*.

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **56** (EX235).
