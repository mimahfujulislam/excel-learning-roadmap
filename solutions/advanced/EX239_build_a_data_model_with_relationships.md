# EX239 · Build a data model with relationships — Solution

[⬅ Problem statement](../../exercises/advanced/06_power_query_power_pivot_dax.md#ex239) · [Solutions index](README.md) · [📘 Topic guide](../../advanced-excel/04_power_query.md)

**Concept:** Data Model & relationships · **Difficulty:** ⭐⭐⭐ Challenging

## Step-by-step

1. Format each range as a Table (`Ctrl+T`) and name them `Sales`, `Customers`, `Products`.
2. **Data → Relationships → New** (or Power Pivot → Diagram View and drag the keys).
3. Insert → PivotTable → **Use this workbook's Data Model**. Segment (Customers) → Rows, Revenue (Sales) → Values.

## How it works & expected result

**Expected values (Consumer, Corporate, Small Business):**

| | Verified result |
|---|---|
| Value 1 | `426,996.02` |
| Value 2 | `283,334.86` |
| Value 3 | `198,176.27` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **60** (EX239).
The checking formula used there:

```excel
=SUMPRODUCT(SUMIF(Sales!D2:D1001,Customers!A2:A201,Sales!L2:L1001)*(Customers!G2:G201="Consumer"))
```
