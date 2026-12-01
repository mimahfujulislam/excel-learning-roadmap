# EX190 · Handle missing values — Solution

[⬅ Problem statement](../../exercises/advanced/01_data_management.md#ex190) · [Solutions index](README.md) · [📘 Topic guide](../../data-analysis/README.md)

**Concept:** Go To Special, filling blanks · **Difficulty:** ⭐⭐ Medium

## Step-by-step

1. Select N2:N151 → `F5` → **Special… → Blanks** → OK (only empty cells are selected).
2. Type `missing@company.com` and press **Ctrl+Enter** — the entry goes into every selected cell.
3. Other strategies: leave blank and use COUNTBLANK to report, fill with the column average (numbers), or the value above (`=N2` + Ctrl+Enter).

## How it works & expected result

**Number of cells that get filled:**

| | Verified result |
|---|---|
| Result | `9` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **11** (EX190).
The checking formula used there:

```excel
=COUNTBLANK(Employees!N2:N151)
```
