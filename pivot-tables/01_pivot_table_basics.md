# Pivot Table Basics

[⬅ Level 9 overview](README.md) · [Next: Customising pivots ➡](02_pivot_customization.md)

## What a pivot table does

It **groups** your data by one or more fields and **aggregates** (sum, count, average…) another field — like a SUMIFS table that builds itself. The source data stays untouched.

## Requirements for the source data

- One header row, unique non-blank headers.
- No blank rows/columns, no merged cells, no subtotal rows.
- One type of data per column (dates are real dates, numbers are numbers).
- Best: format the source as an [Excel Table](../data-analysis/03_excel_tables.md) — new rows are picked up on refresh.

The `Sales` sheet already meets these rules.

## Creating a pivot table

1. Click any cell in the Sales data.
2. **Insert → PivotTable → From Table/Range** → *New Worksheet* → OK.
3. The **PivotTable Fields** pane opens: field list on top, four areas below.

## The four areas

| Area | Puts the field… | Example |
|---|---|---|
| **Rows** | down the left side | Region |
| **Columns** | across the top | Category |
| **Values** | in the body, aggregated | Sum of Revenue |
| **Filters** | above the pivot as a filter | OrderStatus |

Drag fields between areas to "pivot" the view.

### Example 1 — revenue by region

Rows: Region · Values: Revenue → Sum of Revenue:

| Region | Sum of Revenue |
|---|---|
| East | 255,927.21 |
| North | 226,208.37 |
| South | 194,401.17 |
| West | 231,970.40 |
| **Grand Total** | **908,507.15** |

### Example 2 — cross-tab

Rows: Category · Columns: Region · Values: Sum of Revenue. Furniture × North = 25,469.86.

### Example 3 — count instead of sum

Drag `OrderID` to Values → it becomes **Count of OrderID** (text fields are counted). 1,000 orders in total.

### Example 4 — report filter

Drag OrderStatus to Filters → choose *Delivered* → grand total 738,218.83.

## Refreshing

A pivot table does **not** update automatically when the source changes.

- Right-click the pivot → **Refresh** (or `Alt+F5`); **Refresh All** = `Ctrl+Alt+F5`.
- PivotTable Analyze → **Change Data Source** if the range has grown (not needed with Tables).
- PivotTable Options → Data → *Refresh data when opening the file*.

## Drill-down

**Double-click** any value → Excel creates a new sheet with the rows behind that number. Great for checking.

## Number formatting

Right-click a value → **Number Format…** (not Format Cells) → Currency. This format sticks when the pivot changes.

## Common mistakes

- Blank cells in a numeric column → the field defaults to **Count** instead of Sum. Change it in Value Field Settings.
- Forgetting to refresh after changing data.
- Building formulas that reference pivot cells directly (`=B5`) — they break when the layout changes. Use [GETPIVOTDATA](04_pivot_dashboards.md).
- Source range selected without the new rows → refresh doesn't include them. Use a Table.

## Practice

<!-- EXERCISES:a4 -->
Exercises for this topic — [Pivot Tables, Pivot Charts, Slicers & Timelines](../exercises/advanced/04_pivot_tables.md) (11 exercises):

- [EX210 · Your first pivot table](../exercises/advanced/04_pivot_tables.md#ex210) ⭐ — [solution](../solutions/advanced/EX210_your_first_pivot_table.md)
- [EX211 · Rows and columns](../exercises/advanced/04_pivot_tables.md#ex211) ⭐ — [solution](../solutions/advanced/EX211_rows_and_columns.md)
- [EX212 · Report filter](../exercises/advanced/04_pivot_tables.md#ex212) ⭐ — [solution](../solutions/advanced/EX212_report_filter.md)
- [EX213 · Group dates by month and quarter](../exercises/advanced/04_pivot_tables.md#ex213) ⭐⭐ — [solution](../solutions/advanced/EX213_group_dates_by_month_and_quarter.md)
- [EX214 · Group numbers into bands](../exercises/advanced/04_pivot_tables.md#ex214) ⭐⭐ — [solution](../solutions/advanced/EX214_group_numbers_into_bands.md)
- [EX215 · Value field settings: average and % of total](../exercises/advanced/04_pivot_tables.md#ex215) ⭐⭐ — [solution](../solutions/advanced/EX215_value_field_settings_average_and_of_total.md)
- [EX216 · Calculated field: profit](../exercises/advanced/04_pivot_tables.md#ex216) ⭐⭐⭐ — [solution](../solutions/advanced/EX216_calculated_field_profit.md)
- [EX217 · Slicers and timeline](../exercises/advanced/04_pivot_tables.md#ex217) ⭐⭐ — [solution](../solutions/advanced/EX217_slicers_and_timeline.md)
- [EX218 · Pivot chart](../exercises/advanced/04_pivot_tables.md#ex218) ⭐ — [solution](../solutions/advanced/EX218_pivot_chart.md)
- [EX219 · Top 5 customers by revenue](../exercises/advanced/04_pivot_tables.md#ex219) ⭐⭐ — [solution](../solutions/advanced/EX219_top_5_customers_by_revenue.md)
- [EX220 · Pivot dashboard with GETPIVOTDATA](../exercises/advanced/04_pivot_tables.md#ex220) ⭐⭐⭐ — [solution](../solutions/advanced/EX220_pivot_dashboard_with_getpivotdata.md)
<!-- /EXERCISES -->

[Next: Customising pivots ➡](02_pivot_customization.md)
