# EX108 · Highlight big orders — Solution

[⬅ Problem statement](../../exercises/intermediate/03_conditional_formatting_validation.md#ex108) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/logical-functions/04_conditional_formatting.md)

**Concept:** Conditional Formatting – cell rules · **Difficulty:** ⭐ Easy

## Step-by-step

1. Select L2:L1001 → **Home → Conditional Formatting → Highlight Cells Rules → Greater Than…**
2. Enter `1000`, choose *Light Red Fill with Dark Red Text* → OK.

## How it works & expected result

**Number of cells that become highlighted:**

| | Verified result |
|---|---|
| Result | `304` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **40** (EX108).
The checking formula used there:

```excel
=COUNTIF(Sales!L2:L1001,">1000")
```
