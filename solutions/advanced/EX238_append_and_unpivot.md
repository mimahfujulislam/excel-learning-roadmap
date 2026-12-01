# EX238 · Append and unpivot — Solution

[⬅ Problem statement](../../exercises/advanced/06_power_query_power_pivot_dax.md#ex238) · [Solutions index](README.md) · [📘 Topic guide](../../advanced-excel/04_power_query.md)

**Concept:** Unpivot · **Difficulty:** ⭐⭐ Medium

## Step-by-step

1. Load sales_targets.csv into Power Query.
2. Select SalesRep and Region → right-click → **Unpivot Other Columns**.
3. Rename *Attribute* → Month and *Value* → Target.
4. Append (Home → Append Queries) stacks tables with the same columns — e.g. monthly files.

## How it works & expected result

**Row count:**

| | Verified result |
|---|---|
| Result | `96` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **59** (EX238).
The checking formula used there:

```excel
=ROWS(Targets!C2:N9)*COLUMNS(Targets!C2:N9)
```
