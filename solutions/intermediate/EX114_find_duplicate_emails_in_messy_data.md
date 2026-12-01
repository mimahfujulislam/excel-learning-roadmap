# EX114 · Find duplicate emails in messy data — Solution

[⬅ Problem statement](../../exercises/intermediate/03_conditional_formatting_validation.md#ex114) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/logical-functions/04_conditional_formatting.md)

**Concept:** Duplicate values rule · **Difficulty:** ⭐⭐ Medium

## Step-by-step

1. Select B2:B66 → **Conditional Formatting → Highlight Cells Rules → Duplicate Values** → OK.
2. Note: the rule ignores letter case but **not** extra spaces — `a@x.com` and ` a@x.com ` are different. Clean data first (Level 7).

## How it works & expected result

**Number of highlighted cells (every copy of a duplicate counts):**

| | Verified result |
|---|---|
| Result | `10` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **46** (EX114).
The checking formula used there:

```excel
=SUMPRODUCT(--(COUNTIF(MessyContacts!B2:B66,MessyContacts!B2:B66)>1))
```
