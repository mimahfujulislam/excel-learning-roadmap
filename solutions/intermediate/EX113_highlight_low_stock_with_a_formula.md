# EX113 · Highlight low stock with a formula — Solution

[⬅ Problem statement](../../exercises/intermediate/03_conditional_formatting_validation.md#ex113) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/logical-functions/04_conditional_formatting.md)

**Concept:** Formula-based CF · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=$C2+$D2-$E2<=$F2
```

## Step-by-step

1. Select A2:A40 → New Rule → *Use a formula* → `=$C2+$D2-$E2<=$F2` → orange fill.

## How it works & expected result

**Products that will be highlighted:**

| | Verified result |
|---|---|
| Result | `5` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **45** (EX113).
The checking formula used there:

```excel
=SUMPRODUCT(--((Inventory!C2:C40+Inventory!D2:D40-Inventory!E2:E40)<=Inventory!F2:F40))
```
