# EX116 · Restrict scores to 0–100 — Solution

[⬅ Problem statement](../../exercises/intermediate/03_conditional_formatting_validation.md#ex116) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/logical-functions/04_conditional_formatting.md)

**Concept:** Data Validation – Whole number · **Difficulty:** ⭐ Easy

## Step-by-step

1. Select F2:J121 → Data Validation → Allow: **Whole number**, between `0` and `100`.
2. Error Alert → Style **Stop** → OK.
3. **Data → Data Validation ▾ → Circle Invalid Data** marks existing values that break the rule.

## How it works & expected result

**Expected result:** Typing 105 or 72.5 shows the error alert.

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **48** (EX116).
