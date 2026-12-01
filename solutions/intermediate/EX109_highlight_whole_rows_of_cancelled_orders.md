# EX109 · Highlight whole rows of cancelled orders — Solution

[⬅ Problem statement](../../exercises/intermediate/03_conditional_formatting_validation.md#ex109) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/logical-functions/04_conditional_formatting.md)

**Concept:** Conditional Formatting – formula rules · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=$N2="Cancelled"
```

## Step-by-step

1. Select A2:N1001 (start at A2 so A2 is the active cell).
2. **Conditional Formatting → New Rule → Use a formula to determine which cells to format**.
3. Enter `=$N2="Cancelled"`. The `$` locks column N; the row stays relative so each row checks its own status.
4. Format… → Fill grey → OK.

## How it works & expected result

**Rows that turn grey:**

| | Verified result |
|---|---|
| Result | `38` |

## Common mistake

Writing `=$N$2="Cancelled"` — every row then checks row 2 only, so either all or no rows get coloured.

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **41** (EX109).
The checking formula used there:

```excel
=COUNTIF(Sales!N2:N1001,"Cancelled")
```
