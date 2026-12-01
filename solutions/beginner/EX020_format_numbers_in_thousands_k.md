# EX020 · Format numbers in thousands (K) — Solution

[⬅ Problem statement](../../exercises/beginner/04_formatting.md#ex020) · [Solutions index](README.md) · [📘 Topic guide](../../fundamentals/09_formatting_cells.md)

**Concept:** Custom number formats · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=TEXT(Targets!C2,"#,##0.0,\"K\"")
```

## Step-by-step

1. Select C2:N9 → `Ctrl+1` → Custom.
2. Type `#,##0.0,"K"` → OK.
3. The comma after the number placeholder divides the display by 1,000; `"K"` adds a literal K.

## How it works & expected result

**Display of the first target cell:**

| | Verified result |
|---|---|
| Result | `7.5K` |

## Check it yourself

Open [`beginner_solutions_workbook.xlsx`](beginner_solutions_workbook.xlsx) → sheet **Answers** → row **21** (EX020).
The checking formula used there:

```excel
=TEXT(Targets!C2,"#,##0.0,""K""")
```
