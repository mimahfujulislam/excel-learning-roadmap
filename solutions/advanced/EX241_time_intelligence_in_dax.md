# EX241 · Time intelligence in DAX — Solution

[⬅ Problem statement](../../exercises/advanced/06_power_query_power_pivot_dax.md#ex241) · [Solutions index](README.md) · [📘 Topic guide](../../advanced-excel/04_power_query.md)

**Concept:** DAX time intelligence · **Difficulty:** ⭐⭐⭐ Challenging

## Step-by-step

1. Power Pivot → Design → **Date Table → New**; then **Mark as Date Table**.
2. Relationship: Sales[OrderDate] → Date[Date].
3. Measure `Revenue YTD := TOTALYTD([Total Revenue], 'Date'[Date])`; pivot by Date[Month].

## How it works & expected result

**YTD at 30-Jun-2025:**

| | Verified result |
|---|---|
| Result | `381,768.23` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **62** (EX241).
The checking formula used there:

```excel
=SUMIFS(Sales!L2:L1001,Sales!B2:B1001,"<="&DATE(2025,6,30))
```
