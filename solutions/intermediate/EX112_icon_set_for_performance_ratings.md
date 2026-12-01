# EX112 · Icon set for performance ratings — Solution

[⬅ Problem statement](../../exercises/intermediate/03_conditional_formatting_validation.md#ex112) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/logical-functions/04_conditional_formatting.md)

**Concept:** Icon sets · **Difficulty:** ⭐⭐ Medium

## Step-by-step

1. Select K2:K151 → **Conditional Formatting → Icon Sets → 3 Arrows**.
2. **Manage Rules → Edit**: set Type = *Number*; green when `>= 4`, yellow when `>= 3`, red otherwise.

## How it works & expected result

**Count of green, yellow and red arrows:**

| | Verified result |
|---|---|
| Value 1 | `64` |
| Value 2 | `52` |
| Value 3 | `34` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **44** (EX112).
The checking formula used there:

```excel
=COUNTIF(Employees!K2:K151,">=4")
```
