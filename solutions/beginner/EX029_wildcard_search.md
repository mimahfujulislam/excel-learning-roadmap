# EX029 · Wildcard search — Solution

[⬅ Problem statement](../../exercises/beginner/05_rows_columns_find_freeze.md#ex029) · [Solutions index](README.md) · [📘 Topic guide](../../fundamentals/10_rows_columns_management.md)

**Concept:** Find with wildcards · **Difficulty:** ⭐⭐ Medium

## Step-by-step

1. `Ctrl+F` → type `*Desk*` → Options → Look in: Values → **Find All**.
2. `*` matches any number of characters, `?` matches exactly one character.
3. Tick **Match entire cell contents** only when you want an exact match.

## How it works & expected result

**Matching product names counted with COUNTIF:**

| | Verified result |
|---|---|
| Result | `4` |

## Check it yourself

Open [`beginner_solutions_workbook.xlsx`](beginner_solutions_workbook.xlsx) → sheet **Answers** → row **30** (EX029).
The checking formula used there:

```excel
=COUNTIF(Products!B2:B40,"*Desk*")
```
