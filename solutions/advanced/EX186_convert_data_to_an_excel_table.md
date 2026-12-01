# EX186 · Convert data to an Excel Table — Solution

[⬅ Problem statement](../../exercises/advanced/01_data_management.md#ex186) · [Solutions index](README.md) · [📘 Topic guide](../../data-analysis/README.md)

**Concept:** Excel Tables & structured references · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=[@UnitPrice]-[@UnitCost]
```

## Step-by-step

1. Click in the data → `Ctrl+T` → *My table has headers* → OK.
2. **Table Design → Table Name**: `tblProducts`.
3. Type `Margin` in I1 — the table expands. In I2 type `=[@UnitPrice]-[@UnitCost]` — the formula fills the whole column automatically.
4. Table Design → tick **Total Row**; choose *Sum* under Margin.
5. In other sheets refer to the column as `tblProducts[Margin]` — the range grows automatically with new rows.

## How it works & expected result

**Margin of the first product and the Total Row sum of Margin:**

| | Verified result |
|---|---|
| Value 1 | `378.58` |
| Value 2 | `3,341.70` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **7** (EX186).
The checking formula used there:

```excel
=Products!E2-Products!F2
```
