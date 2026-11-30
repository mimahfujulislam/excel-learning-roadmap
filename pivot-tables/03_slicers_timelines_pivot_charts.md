# Slicers, Timelines and Pivot Charts

[⬅ Previous: Customising pivots](02_pivot_customization.md) · [Level 9 overview](README.md) · [Next: Pivot dashboards ➡](04_pivot_dashboards.md)

## Slicers

A **slicer** is a panel of buttons that filters a pivot table (or an Excel Table) with one click — and visibly shows what is filtered.

1. Click the pivot → **PivotTable Analyze → Insert Slicer**.
2. Tick `Region` and `Category` → OK.
3. Click a button to filter; `Ctrl`+click for several; the ✕ (*Clear Filter*, `Alt+C`) resets.

**Slicer** tab options: style, number of **columns** (e.g. 4 buttons in a row), button size, caption, *Hide items with no data*.

### One slicer, many pivots

Right-click the slicer → **Report Connections** → tick every pivot built on the same source/cache. Now one click filters all charts on a dashboard.

## Timelines (dates only)

1. PivotTable Analyze → **Insert Timeline** → `OrderDate`.
2. Switch the level: **Years / Quarters / Months / Days**.
3. Drag across periods to select a range (e.g. Q3 2025).

Example: slicers West + Accessories and timeline Q3 → the pivot shows **9,505.39**.

## Pivot charts

A **PivotChart** is a chart bound to a pivot table: when the pivot changes (filters, slicers, fields), the chart follows.

1. Click the pivot → **PivotTable Analyze → PivotChart** → choose *Clustered Column*.
2. Or **Insert → PivotChart** directly from the data (creates pivot + chart together).
3. Field buttons on the chart filter it; for dashboards right-click → **Hide All Field Buttons on Chart**.

Limitations compared to normal charts: no scatter, bubble or stock types; the chart always shows *all* pivot data (filter the pivot to change it); layout changes in the pivot reshape the chart.

## Interactive report: step-by-step

1. Pivot 1: Region in Rows, Sum of Revenue → PivotChart (bar).
2. Pivot 2 (copy pivot 1 and change fields): OrderDate grouped by month → PivotChart (line).
3. Pivot 3: Category → PivotChart (doughnut).
4. Insert slicers for Region, Category, PaymentMethod and a timeline for OrderDate.
5. Connect every slicer to all three pivots (Report Connections).
6. Move the charts and slicers onto a `Dashboard` sheet, hide gridlines and field buttons.

## Common mistakes

- Report Connections list is empty → the pivots use different caches/sources. Build the copies from the same pivot or the same Table.
- Slicers filtering only one chart → connect them.
- Timeline greyed out → the field contains non-dates.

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

[Next: Pivot dashboards ➡](04_pivot_dashboards.md)
