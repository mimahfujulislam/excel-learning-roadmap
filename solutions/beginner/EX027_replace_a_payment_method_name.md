# EX027 · Replace a payment method name — Solution

[⬅ Problem statement](../../exercises/beginner/05_rows_columns_find_freeze.md#ex027) · [Solutions index](README.md) · [📘 Topic guide](../../fundamentals/10_rows_columns_management.md)

**Concept:** Find & Replace · **Difficulty:** ⭐ Easy

## Step-by-step

1. Right-click the Sales tab → **Move or Copy** → tick **Create a copy** → OK.
2. Select column **M** first (so other columns are untouched).
3. `Ctrl+H` → Find what `Bank Transfer` → Replace with `Wire Transfer` → **Replace All**.
4. Excel shows *We made N replacements*.

## How it works & expected result

**Expected number of replacements:**

| | Verified result |
|---|---|
| Result | `277` |

## Check it yourself

Open [`beginner_solutions_workbook.xlsx`](beginner_solutions_workbook.xlsx) → sheet **Answers** → row **28** (EX027).
The checking formula used there:

```excel
=COUNTIF(Sales!M2:M1001,"Bank Transfer")
```
