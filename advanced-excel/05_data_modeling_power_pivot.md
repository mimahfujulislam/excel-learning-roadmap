# Data Modeling and Power Pivot

[⬅ Previous: Power Query](04_power_query.md) · [Level 10 overview](README.md) · [Next: DAX ➡](06_dax.md)

## Why a data model?

So far, combining tables meant adding VLOOKUP/XLOOKUP columns to the Sales sheet. With the **Data Model** you keep tables separate and connect them with **relationships**, like a database. A single pivot table can then use fields from all tables at once.

Benefits:

- No lookup columns, no duplicated data.
- Handles **millions of rows** (compressed in memory), beyond the sheet limit.
- **Distinct Count** and powerful **DAX measures**.
- One model feeds many pivots, charts and Power BI.

**Power Pivot** is the window for managing the model (Data → Data Tools → **Manage Data Model**, or the Power Pivot tab). Windows desktop Excel only; you can enable it under File → Options → Add-ins → COM Add-ins → *Microsoft Power Pivot for Excel*.

## Star schema — how to organise tables

```text
                 ┌──────────────┐
                 │  Customers   │ (dimension: who)
                 └──────┬───────┘
                        │ 1
┌───────────┐ 1     *  ┌┴─────────────┐ *     1 ┌───────────┐
│  Date     ├──────────┤    Sales     ├─────────┤ Products  │ (dimension: what)
│(dimension)│          │ (fact table) │         └───────────┘
└───────────┘          └──────────────┘
```

| Table type | Contains | In this repo |
|---|---|---|
| **Fact** | events/transactions, numbers to add up, keys | Sales, Transactions, Expenses, Payroll |
| **Dimension** | descriptive attributes, one row per key | Customers, Products, Employees, a Date table |

Relationships go **one (dimension) → many (fact)** on a unique key (CustomerID, ProductID).

## Step-by-step: build the Sales model

1. Convert `Sales`, `Customers`, `Products` to Tables (`Ctrl+T`) named `Sales`, `Customers`, `Products` — or load them via Power Query with *Add this data to the Data Model*.
2. For each table: **Power Pivot → Add to Data Model** (or Insert → PivotTable → tick *Add this data to the Data Model*).
3. Create relationships:
   - **Data → Relationships → New**: Sales[CustomerID] → Customers[CustomerID]; Sales[ProductID] → Products[ProductID], or
   - Power Pivot → **Diagram View** → drag CustomerID from Sales onto CustomerID in Customers.
4. **Insert → PivotTable → From Data Model**.
5. Rows: `Customers[Segment]`; Values: `Sales[Revenue]` → Consumer 426,996.02 · Corporate 283,334.86 · Small Business 198,176.27.
6. Add `Products[SubCategory]` to Columns — still no VLOOKUP anywhere.

## Good modeling practices

- Unique keys in dimension tables (no duplicates, no blanks).
- Hide technical columns from client tools (right-click → Hide from Client Tools), e.g. the foreign keys in the fact table.
- Create a **Date table** (Power Pivot → Design → Date Table → New) and **Mark as Date Table** for time intelligence.
- Prefer **measures** (DAX) over calculated columns for aggregations.
- Load only the columns you need.

## Calculated columns vs measures

| | Calculated column | Measure |
|---|---|---|
| Calculated | once per row, at refresh | on the fly, per pivot cell |
| Stored | yes (uses memory) | no |
| Use for | row-level attributes (Margin per order, Age band) | totals, ratios, KPIs (Total Revenue, Avg Order, YTD) |
| Example | `=Sales[Revenue]-Sales[Quantity]*RELATED(Products[UnitCost])` | `Total Revenue := SUM(Sales[Revenue])` |

`RELATED()` fetches a value from the "one" side of a relationship — the Data Model's VLOOKUP.

## Practice

<!-- EXERCISES:a6 -->
Exercises for this topic — [Power Query, Data Model, Power Pivot & DAX](../exercises/advanced/06_power_query_power_pivot_dax.md) (7 exercises):

- [EX235 · Import a CSV with Power Query](../exercises/advanced/06_power_query_power_pivot_dax.md#ex235) ⭐ — [solution](../solutions/advanced/EX235_import_a_csv_with_power_query.md)
- [EX236 · Clean messy contacts in Power Query](../exercises/advanced/06_power_query_power_pivot_dax.md#ex236) ⭐⭐⭐ — [solution](../solutions/advanced/EX236_clean_messy_contacts_in_power_query.md)
- [EX237 · Merge queries (lookup in Power Query)](../exercises/advanced/06_power_query_power_pivot_dax.md#ex237) ⭐⭐⭐ — [solution](../solutions/advanced/EX237_merge_queries_lookup_in_power_query.md)
- [EX238 · Append and unpivot](../exercises/advanced/06_power_query_power_pivot_dax.md#ex238) ⭐⭐ — [solution](../solutions/advanced/EX238_append_and_unpivot.md)
- [EX239 · Build a data model with relationships](../exercises/advanced/06_power_query_power_pivot_dax.md#ex239) ⭐⭐⭐ — [solution](../solutions/advanced/EX239_build_a_data_model_with_relationships.md)
- [EX240 · DAX measures](../exercises/advanced/06_power_query_power_pivot_dax.md#ex240) ⭐⭐⭐ — [solution](../solutions/advanced/EX240_dax_measures.md)
- [EX241 · Time intelligence in DAX](../exercises/advanced/06_power_query_power_pivot_dax.md#ex241) ⭐⭐⭐ — [solution](../solutions/advanced/EX241_time_intelligence_in_dax.md)
<!-- /EXERCISES -->

[Next: DAX ➡](06_dax.md)
