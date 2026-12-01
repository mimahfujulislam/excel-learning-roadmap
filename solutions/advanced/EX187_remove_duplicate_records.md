# EX187 · Remove duplicate records — Solution

[⬅ Problem statement](../../exercises/advanced/01_data_management.md#ex187) · [Solutions index](README.md) · [📘 Topic guide](../../data-analysis/README.md)

**Concept:** Remove Duplicates · **Difficulty:** ⭐⭐ Medium

## Step-by-step

1. Select the data → **Data → Data Tools → Remove Duplicates** → keep all columns ticked → OK.
2. Remove Duplicates compares values exactly but ignores letter case. Rows with extra spaces are **not** seen as duplicates — TRIM first for a thorough clean-up.
3. Always work on a copy: Remove Duplicates deletes rows permanently (only Undo can bring them back).

## How it works & expected result

**Expected result:** **5** duplicate rows are removed (the dataset contains 5 exact copies), leaving **60** unique rows.

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **8** (EX187).
