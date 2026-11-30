# Chart Basics — Column, Bar, Line, Pie, Doughnut, Area and Scatter

[⬅ Level 8 overview](README.md) · [Next: Advanced charts ➡](02_advanced_charts.md)

## Anatomy of a chart

```text
                 Chart Title
   ┌─────────────────────────────────────┐
 V │   ▇                                 │  ← plot area
 a │   ▇   ▇        ▇                    │
 l │   ▇   ▇   ▇    ▇    ← data series   │   Legend
 u │   ▇   ▇   ▇    ▇                    │   ■ Revenue
 e ├─────────────────────────────────────┤
     Jan  Feb  Mar  Apr  ← category (horizontal) axis
```

**Chart elements** (the **+** button next to a selected chart): axes, axis titles, chart title, data labels, data table, error bars, gridlines, legend, trendline.

## Preparing data for charts

Charts work best from a **small summary table**, not from 1,000 raw rows:

| Month | Revenue |
|---|---|
| Jan | `=SUMIFS(Sales!$L$2:$L$1001,Sales!$B$2:$B$1001,">="&DATE(2025,1,1),Sales!$B$2:$B$1001,"<="&EOMONTH(DATE(2025,1,1),0))` |
| … | … |

Or use a [pivot table](../pivot-tables/README.md) and a PivotChart.

## Creating a chart

1. Select the summary table (headers included).
2. **Insert → Charts** → pick a type, or **Recommended Charts**, or press `Alt+F1` (instant default chart) / `F11` (chart on its own sheet).
3. Use **Chart Design** (style, colours, *Switch Row/Column*, *Select Data*, *Change Chart Type*, *Move Chart*) and **Format** tabs.
4. Double-click any element to open its **Format pane**.

## Column and bar charts

Compare values across categories. Column = vertical bars, Bar = horizontal bars (better for long labels or many categories).

Variations: clustered (side by side), stacked (parts add up), 100 % stacked (shares).

**Example:** revenue by category — Electronics 438,449 · Office Supplies 193,330 · Accessories 160,858 · Furniture 115,870.

Tips: sort bars from largest to smallest; start the value axis at **zero**; in a bar chart sort the source **ascending** so the largest appears at the top (or *Format Axis → Categories in reverse order*).

## Line charts

Show trends over **time**. The horizontal axis should be in chronological order with equal intervals.

**Example:** monthly revenue 2025 rises from ~47 K in January to a peak of ~104 K in August, and Q4 (Oct–Dec) is the strongest quarter.

Tips: use markers for few points; label the last point instead of using a legend; avoid more than 4–5 lines.

## Pie and doughnut charts

Show **parts of one whole** (shares that add to 100 %).

**Example:** revenue share by region — East 28.2 %, West 25.5 %, North 24.9 %, South 21.4 %.

Tips: maximum ~6 slices; show percentages as data labels (*Format Data Labels → Percentage*); start the largest slice at 12 o'clock; never use 3-D pies. If slices are similar in size (like the regions above) a bar chart is easier to read.

## Area charts

A line chart with the area below filled — good for **cumulative totals** or stacked composition over time (e.g. revenue by category per month as a stacked area). Avoid overlapping unstacked areas that hide each other.

## Scatter (XY) charts

Show the **relationship between two numeric variables**: each point is one record.

**Example:** Quantity (x) vs Revenue (y) for 1,000 orders. Add a trendline (*right-click series → Add Trendline → Linear → Display R-squared*). The correlation is weak (`=CORREL(Sales!I2:I1001,Sales!L2:L1001)` ≈ 0.05) because cheap office supplies are bought in large quantities and expensive laptops in small ones — a useful insight in itself.

## Formatting principles (quick version)

- A **title that states the message**: "Q4 is our strongest quarter", not "Chart 1".
- Remove clutter: unnecessary gridlines, borders, 3-D effects, decimal places on axes.
- One highlight colour for the key data, grey for the rest.
- Label axes with units (`Revenue ($)`), or use number formats like `$#,##0,"K"`.

More in [Advanced charts → formatting](02_advanced_charts.md#chart-formatting).

## Common mistakes

- Charting raw data → hundreds of bars. Summarise first.
- Dates treated as text categories → uneven spacing. Use real dates (Date axis).
- Pie charts with 12 slices.
- Truncated value axis on column charts exaggerates differences.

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

[Next: Advanced charts ➡](02_advanced_charts.md)
