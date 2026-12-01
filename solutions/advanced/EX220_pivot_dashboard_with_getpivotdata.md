# EX220 · Pivot dashboard with GETPIVOTDATA — Solution

[⬅ Problem statement](../../exercises/advanced/04_pivot_tables.md#ex220) · [Solutions index](README.md) · [📘 Topic guide](../../pivot-tables/README.md)

**Concept:** GETPIVOTDATA · **Difficulty:** ⭐⭐⭐ Challenging

## Formula

```excel
=GETPIVOTDATA("Revenue",$A$3,"Region","West")
```

## Step-by-step

1. Type `=` and click a value inside the pivot — Excel writes GETPIVOTDATA automatically.
2. Replace the literal `"West"` with a cell reference to make it dynamic.

## How it works & expected result

**Value:**

| | Verified result |
|---|---|
| Result | `231,970.40` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **41** (EX220).
The checking formula used there:

```excel
=SUMIF(Sales!G2:G1001,"West",Sales!L2:L1001)
```
