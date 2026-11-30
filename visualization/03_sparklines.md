# Sparklines

[⬅ Previous: Advanced charts](02_advanced_charts.md) · [Level 8 overview](README.md) · [Next: Dashboards ➡](04_dashboards.md)

## Concept

**Sparklines** are tiny charts that live **inside a single cell**. They show the shape of a trend next to the numbers — perfect for tables and dashboards. Available since Excel 2010.

| Type | Shows |
|---|---|
| **Line** | trend over time |
| **Column** | size of each period |
| **Win/Loss** | positive vs negative only (e.g. month above/below target) |

## Step-by-step: monthly target pattern for each sales rep

1. On the **Targets** sheet select **O2:O9** (where the sparklines will go).
2. **Insert → Sparklines → Line**.
3. Data Range: `C2:N9` → OK. One sparkline per row appears.
4. **Sparkline** tab:
   - tick **High Point** and **Low Point** (or *Markers*),
   - pick a style and sparkline colour,
   - **Axis → Same for All Sparklines** (vertical axis minimum/maximum) so rows are comparable.
5. Widen column O and increase the row height for readability.

Each line shows the same seasonal shape: low in February, peak in December.

## Win/Loss example: months above target

1. Build a helper block: `=Revenue_of_rep_in_month - Target` for each rep and month.
2. Insert → Sparklines → **Win/Loss** on that block. Green up = above target, red down = below.

## Editing and removing

- Select any sparkline → Sparkline tab → **Edit Data** (change ranges, how empty cells are shown, hidden data).
- **Group/Ungroup** to format sparklines together or individually.
- **Clear** removes them (the `Delete` key doesn't).

## Tips

- Use the same axis scale when comparing rows; use individual scales when only the *shape* matters.
- Sparklines don't have labels — pair them with the actual numbers.
- In Excel for the web, sparklines are displayed but editing options are limited.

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

[Next: Dashboards ➡](04_dashboards.md)
