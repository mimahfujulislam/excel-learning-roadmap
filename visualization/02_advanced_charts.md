# Advanced Charts — Combo, Histogram, Waterfall, Formatting and Dynamic Charts

[⬅ Previous: Chart basics](01_chart_basics.md) · [Level 8 overview](README.md) · [Next: Sparklines ➡](03_sparklines.md)

## Combo charts and the secondary axis

A **combo chart** mixes chart types — typically columns for actual values and a line for a target or a percentage.

### Step-by-step: revenue vs target with attainment %

1. Summary table: Month · Revenue (SUMIFS) · Target (`=SUM(Targets!C2:C9)` for Jan, D for Feb…) · Attainment (`=Revenue/Target`).
2. Select the table → **Insert → Combo → Create Custom Combo Chart**.
3. Revenue: *Clustered Column*. Target: *Line*. Attainment: *Line with Markers*, tick **Secondary Axis**.
4. Format the secondary axis as `0%`.

Use a secondary axis only when the units differ (dollars vs percent). Always label both axes.

## Histogram (Excel 2016+)

Shows how values are **distributed** across ranges (bins).

1. Select `Sales!L1:L1001` → **Insert → Insert Statistic Chart → Histogram**.
2. Right-click the horizontal axis → Format Axis → **Bin width** 500 (or number of bins, overflow/underflow bins).

The order-value distribution is **right-skewed**: 421 orders are under $500 and 275 between $500 and $1,000, with a long tail of large laptop orders.

Older Excel: create bins with `COUNTIFS` (`">="&lower`, `"<"&upper`) and plot a column chart with gap width 0, or use the Analysis ToolPak.

## Waterfall (Excel 2016+)

Shows how a starting value is **increased and decreased** by a series of changes to reach an end value — e.g. budget → variances per category → actual spending.

1. Table: `Total budget` (760,500), one row per category with *Actual − Budget*, `Total actual` (705,126.81).
2. **Insert → Waterfall**.
3. Click the first and last bars → right-click → **Set as Total**.

Positive changes are one colour, negatives another. Older versions: build a stacked column chart with an invisible "base" series.

## Other useful chart types

| Chart | Use |
|---|---|
| Box & Whisker | distribution, median, quartiles and outliers by group |
| Treemap / Sunburst | hierarchical parts of a whole (category → sub-category) |
| Funnel | stages of a process (leads → orders) |
| Map (filled) | values by country/state (365, needs online services) |
| Stock | open-high-low-close |

## Chart formatting

<a id="chart-formatting"></a>

| Element | Professional choice |
|---|---|
| Title | States the insight ("East leads with 28 % of revenue") |
| Colours | 1 accent colour + greys; consistent colour per category across all charts |
| Gridlines | light grey or none |
| Axis | start at 0 for columns/bars; number format `$#,##0,"K"` |
| Data labels | on a few key points instead of on everything |
| Legend | remove if there's one series; place top/right otherwise |
| Gap width | 50–80 % for columns |
| Fonts | same as the rest of the report, ≥ 9 pt |

Save a formatted chart as a template: right-click → **Save as Template** (.crtx), then Insert → Charts → All Charts → Templates.

## Dynamic charts

<a id="dynamic-charts"></a>

A **dynamic chart** changes when the user picks an option or when data grows.

### Option 1 — drop-down + INDEX

1. B1: Data Validation list of sales reps (`=Targets!$A$2:$A$9`).
2. Row 3: months Jan…Dec; row 4: `=INDEX(Targets!C$2:C$9,MATCH($B$1,Targets!$A$2:$A$9,0))` copied across.
3. Chart rows 3:4. Changing B1 redraws the chart.

### Option 2 — Excel Table as the source
A chart based on a [Table](../data-analysis/03_excel_tables.md) automatically includes new rows.

### Option 3 — PivotChart + slicers
See [Level 9](../pivot-tables/03_slicers_timelines_pivot_charts.md).

### Option 4 — dynamic arrays (365)
Chart a spilled range such as `=SORTBY(UNIQUE(…),…)`; when the spill grows the chart can follow via a name defined as `=Sheet1!$A$2#`.

### Option 5 — checkboxes / form controls
Developer → Insert → Check Box linked to a cell, then series formulas `=IF($B$1,data,NA())` — `#N/A` points are not plotted.

## Practice

<!-- EXERCISES:a3 -->
Exercises for this topic — [Charts, Sparklines & Dashboards](../exercises/advanced/03_visualization.md) (10 exercises):

- [EX200 · Monthly revenue line chart](../exercises/advanced/03_visualization.md#ex200) ⭐⭐ — [solution](../solutions/advanced/EX200_monthly_revenue_line_chart.md)
- [EX201 · Revenue by category column chart](../exercises/advanced/03_visualization.md#ex201) ⭐ — [solution](../solutions/advanced/EX201_revenue_by_category_column_chart.md)
- [EX202 · Horizontal bar chart of sales reps](../exercises/advanced/03_visualization.md#ex202) ⭐ — [solution](../solutions/advanced/EX202_horizontal_bar_chart_of_sales_reps.md)
- [EX203 · Regional share doughnut chart](../exercises/advanced/03_visualization.md#ex203) ⭐ — [solution](../solutions/advanced/EX203_regional_share_doughnut_chart.md)
- [EX204 · Scatter plot of quantity vs revenue](../exercises/advanced/03_visualization.md#ex204) ⭐⭐ — [solution](../solutions/advanced/EX204_scatter_plot_of_quantity_vs_revenue.md)
- [EX205 · Combo chart: revenue vs target](../exercises/advanced/03_visualization.md#ex205) ⭐⭐⭐ — [solution](../solutions/advanced/EX205_combo_chart_revenue_vs_target.md)
- [EX206 · Histogram of order values](../exercises/advanced/03_visualization.md#ex206) ⭐⭐ — [solution](../solutions/advanced/EX206_histogram_of_order_values.md)
- [EX207 · Waterfall from budget to actual](../exercises/advanced/03_visualization.md#ex207) ⭐⭐⭐ — [solution](../solutions/advanced/EX207_waterfall_from_budget_to_actual.md)
- [EX208 · Sparklines per sales rep](../exercises/advanced/03_visualization.md#ex208) ⭐ — [solution](../solutions/advanced/EX208_sparklines_per_sales_rep.md)
- [EX209 · Dynamic chart with a drop-down](../exercises/advanced/03_visualization.md#ex209) ⭐⭐⭐ — [solution](../solutions/advanced/EX209_dynamic_chart_with_a_drop_down.md)
<!-- /EXERCISES -->

[Next: Sparklines ➡](03_sparklines.md)
