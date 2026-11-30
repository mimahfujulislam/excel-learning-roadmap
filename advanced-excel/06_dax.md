# Introduction to DAX

[⬅ Previous: Data modeling](05_data_modeling_power_pivot.md) · [Level 10 overview](README.md) · [Next: Advanced dashboard design ➡](07_advanced_dashboard_design.md)

**DAX** (Data Analysis Expressions) is the formula language of Power Pivot, Power BI and Analysis Services. It looks like Excel formulas but works on **tables and columns**, not cells.

## Creating a measure

Power Pivot tab → **Measures → New Measure** (or in a Data-Model pivot: right-click the table in the field list → *Add Measure*):

- Table: `Sales`
- Measure name: `Total Revenue`
- Formula: `=SUM(Sales[Revenue])`
- Format: Currency

Syntax used in this guide: `Measure Name := expression`.

## Basic measures

```dax
Total Revenue     := SUM(Sales[Revenue])                       -- 908,507.15
Orders            := COUNTROWS(Sales)                          -- 1,000
Units             := SUM(Sales[Quantity])
Avg Order Value   := DIVIDE([Total Revenue], [Orders])         -- 908.51
Customers Bought  := DISTINCTCOUNT(Sales[CustomerID])          -- 200
Total Cost        := SUMX(Sales, Sales[Quantity] * RELATED(Products[UnitCost]))
Gross Profit      := [Total Revenue] - [Total Cost]
Margin %          := DIVIDE([Gross Profit], [Total Revenue])
```

- `DIVIDE(a, b, [alternate])` returns blank instead of an error when b = 0.
- **X-functions** (`SUMX`, `AVERAGEX`, `MAXX`) iterate row by row over a table and then aggregate — that's how you do Quantity × Cost correctly.

## Filter context — the key concept

A measure has **one** definition but returns a **different value in every pivot cell**, because each cell has a different *filter context* (Region = East, Month = March, …). You never write `SUMIF` — the pivot's rows, columns, slicers and filters provide the conditions.

## CALCULATE — change the filter context

```dax
Delivered Revenue := CALCULATE([Total Revenue], Sales[OrderStatus] = "Delivered")            -- 738,218.83
East Revenue      := CALCULATE([Total Revenue], Sales[Region] = "East")
All-Region Revenue:= CALCULATE([Total Revenue], ALL(Sales[Region]))                           -- ignores region filter
Share of Region   := DIVIDE([Total Revenue], [All-Region Revenue])
Return Rate       := DIVIDE(CALCULATE([Orders], Sales[OrderStatus] = "Returned"), [Orders])
```

CALCULATE is the most important DAX function: *evaluate this expression, but with these filters added/removed.*

## Time intelligence

Requires a proper **Date table** related to Sales[OrderDate] and *Marked as Date Table*.

```dax
Revenue YTD      := TOTALYTD([Total Revenue], 'Date'[Date])           -- 381,768.23 at 30-Jun-2025
Revenue QTD      := TOTALQTD([Total Revenue], 'Date'[Date])
Revenue PM       := CALCULATE([Total Revenue], DATEADD('Date'[Date], -1, MONTH))
MoM Growth %     := DIVIDE([Total Revenue] - [Revenue PM], [Revenue PM])
Revenue LY       := CALCULATE([Total Revenue], SAMEPERIODLASTYEAR('Date'[Date]))
```

## Calculated columns in DAX

Calculated columns use **row context**:

```dax
Sales[Profit]   = Sales[Revenue] - Sales[Quantity] * RELATED(Products[UnitCost])
Customers[AgeBand] = SWITCH(TRUE(), Customers[Age] < 30, "Under 30", Customers[Age] < 50, "30-49", "50+")
```

## Useful DAX functions

| Group | Functions |
|---|---|
| Aggregation | SUM, AVERAGE, MIN, MAX, COUNT, COUNTROWS, DISTINCTCOUNT, SUMX, AVERAGEX |
| Filter | CALCULATE, FILTER, ALL, ALLEXCEPT, VALUES, KEEPFILTERS |
| Logical | IF, SWITCH, AND, OR, COALESCE |
| Relationship | RELATED, RELATEDTABLE, USERELATIONSHIP |
| Time intelligence | TOTALYTD, DATESYTD, SAMEPERIODLASTYEAR, DATEADD, PARALLELPERIOD |
| Text / info | FORMAT, CONCATENATE, ISBLANK, SELECTEDVALUE |

## CUBE functions — measures in normal cells

With a Data Model you can pull a measure into any cell:

```excel
=CUBEVALUE("ThisWorkbookDataModel","[Measures].[Total Revenue]","[Sales].[Region].&[East]")
```

PivotTable Analyze → OLAP Tools → **Convert to Formulas** turns a whole pivot into CUBE formulas — great for free-form dashboard layouts.

## Common mistakes

- Using a calculated column where a measure is needed (e.g. a ratio summed across rows).
- Time intelligence without a continuous, marked Date table.
- Implicit measures (dragging a numeric field to Values) instead of explicit measures — fine for exploring, but explicit measures are reusable and consistent.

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

[Next: Advanced dashboard design ➡](07_advanced_dashboard_design.md)
