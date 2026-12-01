# EX117 · Dependent drop-down lists — Solution

[⬅ Problem statement](../../exercises/intermediate/03_conditional_formatting_validation.md#ex117) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/logical-functions/04_conditional_formatting.md)

**Concept:** Named ranges + INDIRECT in validation · **Difficulty:** ⭐⭐⭐ Challenging

## Step-by-step

1. On a helper sheet put each category's sub-categories in its own column, with the category name in row 1 — replace spaces with underscores (`Office_Supplies`).
2. Select each column's items → **Formulas → Define Name** with the header name (e.g. `Electronics`).
3. Cell A2: Data Validation → List → source = the four category names (using underscores).
4. Cell B2: Data Validation → List → source `=INDIRECT(A2)`. INDIRECT turns the text in A2 into a reference to the named range.

## How it works & expected result

**Expected result:** Choosing *Furniture* in A2 lets B2 show only Chairs, Desks, Storage.

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **49** (EX117).
