# Advanced Dashboard Design

[⬅ Previous: DAX](06_dax.md) · [Level 10 overview](README.md) · [Next: Macros & VBA ➡](08_vba_macros.md)

This lesson builds on [Creating professional dashboards](../visualization/04_dashboards.md) and [Pivot dashboards](../pivot-tables/04_pivot_dashboards.md) and shows how to combine Level 10 tools into a robust, refreshable reporting product.

## A production-grade architecture

```text
Sources (CSV folder, database, SharePoint)
        │  Power Query: clean, merge, append, unpivot  (one click: Refresh All)
        ▼
Data Model (fact + dimension tables, relationships, Date table)
        │  DAX measures: Revenue, Orders, AOV, Margin %, YTD, vs Target, MoM %
        ▼
Report layer: pivot tables / CUBE formulas / dynamic arrays
        ▼
Dashboard sheet: KPI cards · charts · slicers · timeline · notes
```

Every number on the dashboard traces back to a measure or formula — nothing is typed by hand.

## Design checklist

**Purpose**
- [ ] One audience, one primary question per dashboard.
- [ ] 5–7 KPIs, each with a comparison (target, previous period, last year).

**Layout**
- [ ] Z-pattern: headline KPIs top-left, trend top-right, breakdowns below, details last.
- [ ] Aligned grid; equal gaps; same chart sizes in a row.
- [ ] Slicers grouped in one panel (left or top), clearly labelled.
- [ ] *Last refreshed* stamp (`="Data as of "&TEXT(MAX(Sales[OrderDate]),"dd-mmm-yyyy")`).

**Visual**
- [ ] Neutral background, 1 accent colour, semantic red/green used sparingly.
- [ ] Remove chart junk; direct labels instead of legends where possible.
- [ ] Consistent number formats (K/M), fonts and capitalisation.
- [ ] Conditional icons/arrows on KPI changes.

**Robustness**
- [ ] Works for every slicer combination (no `#DIV/0!` → IFERROR/DIVIDE).
- [ ] Refresh All tested after adding new data.
- [ ] Sheet protected (allow slicers/pivots), input cells unlocked and highlighted.
- [ ] A hidden `Checks` sheet comparing totals between methods.
- [ ] File size reasonable (Data Model instead of huge sheets; remove unused styles).

## Advanced techniques

| Technique | How |
|---|---|
| KPI vs target arrows | custom number format `[Color10]▲ 0.0%;[Red]▼ 0.0%;–` on a variance cell |
| Dynamic chart titles | link the title to a cell: `="Revenue – "&$B$2&" region"` (select title, type `=` and click the cell) |
| Highlight the selected item | two chart series: `=IF(category=selected,value,NA())` and the rest in grey |
| Top-N selector | spin button linked to a cell + `TAKE(SORTBY(…),N)` |
| Bullet-style target chart | bar for actual + thin bar/marker for target on overlapping axes |
| Heat-map table | colour scale conditional formatting on a pivot (apply to *all cells showing Sum of Revenue*) |
| Navigation | hyperlinks or shapes with links between sheets; a contents sheet |
| Mobile/web readiness | avoid VBA, ActiveX and very wide layouts; test in Excel for the web |

## Example in this repository

The [Business Performance Dashboard](../projects/10-business-performance-dashboard/README.md) project combines sales, HR and finance data into one dashboard with a region selector, KPI cards, trend and breakdown charts, and a checks area — built only with formulas that work in every Excel version. The README explains how to rebuild it with Power Query + Data Model + slicers.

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

[Next: Macros & VBA ➡](08_vba_macros.md)
