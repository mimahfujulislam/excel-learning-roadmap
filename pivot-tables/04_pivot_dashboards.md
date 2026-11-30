# Interactive Reports and Dashboards with Pivot Tables

[⬅ Previous: Slicers & pivot charts](03_slicers_timelines_pivot_charts.md) · [Level 9 overview](README.md) · [Next level: Advanced Excel ➡](../advanced-excel/README.md)

## GETPIVOTDATA — reliable references to pivot values

When you type `=` and click a cell inside a pivot table, Excel writes:

```excel
=GETPIVOTDATA("Revenue",$A$3,"Region","West")
```

| Argument | Meaning |
|---|---|
| `"Revenue"` | value field |
| `$A$3` | any cell of the pivot (identifies it) |
| `"Region","West"` | field/item pairs that locate the number |

Unlike `=B7`, GETPIVOTDATA keeps returning *West revenue* even after the pivot is re-sorted or re-arranged. Replace literals with cells to make it dynamic: `=GETPIVOTDATA("Revenue",Pivots!$A$3,"Region",$B$2)`.

Don't want it? PivotTable Analyze → Options ▾ → untick **Generate GetPivotData**.

## Architecture of a pivot dashboard

```text
Data (Table: tblSales) ─► Pivots sheet (several pivot tables, one cache)
                                   │
                                   ├─► PivotCharts ─┐
                                   └─► GETPIVOTDATA ─┼─► Dashboard sheet (KPI cards, charts, slicers, timeline)
```

## Step-by-step: Sales dashboard with pivots

1. Convert Sales to a Table named `tblSales`.
2. On a `Pivots` sheet create:
   - **ptKPI**: Values = Sum of Revenue, Count of OrderID, Sum of Quantity (no rows).
   - **ptMonth**: Rows = OrderDate (Months), Values = Revenue.
   - **ptRegion**: Rows = Region, Values = Revenue, sorted descending.
   - **ptCategory**: Rows = Category, Values = Revenue.
   - **ptRep**: Rows = SalesRep, Value filter Top 5.
   (Name each via PivotTable Analyze → PivotTable Name.)
3. On `Dashboard`: KPI cards with GETPIVOTDATA from ptKPI (Revenue, Orders, Units, Avg order = Revenue/Orders).
4. Insert PivotCharts from ptMonth (line), ptRegion (bar), ptCategory (doughnut), ptRep (bar) and move them to Dashboard.
5. Insert slicers (Region, Category, OrderStatus) and a timeline (OrderDate); connect each to **all** pivots.
6. Polish: hide gridlines and field buttons, consistent colours, set pivot options *don't autofit columns*.
7. Refresh test: add a row to tblSales → **Refresh All** → everything updates.

## Tips for professional pivot reports

- Put pivots on a hidden or back-office sheet; show only charts and KPIs.
- Use **Tabular** layout + *Repeat All Item Labels* when someone will copy the pivot into another tool.
- Show Values As **% of Grand Total** and **Rank** to add context without new formulas.
- Use the **Data Model** (next level) for Distinct Count and to combine several tables without VLOOKUP.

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

Projects using pivots: [Monthly Sales Analysis](../projects/02-monthly-sales-analysis/README.md), [Customer Analysis Report](../projects/09-customer-analysis-report/README.md).

🎉 **Level 9 complete!** Continue with [Level 10 – Advanced Excel](../advanced-excel/README.md).
