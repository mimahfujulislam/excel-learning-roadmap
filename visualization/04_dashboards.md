# Creating Professional Dashboards

[⬅ Previous: Sparklines](03_sparklines.md) · [Level 8 overview](README.md) · [Next level: Pivot tables ➡](../pivot-tables/README.md)

## What is a dashboard?

A **dashboard** is a one-screen summary of the most important numbers (KPIs), with charts and a few controls, built for a specific audience and decision. It answers *"How are we doing, and where should I look?"* at a glance.

## The three-layer structure

Every dashboard project in this repository uses the same structure:

```text
┌───────────┐     ┌──────────────┐     ┌─────────────┐
│   Data    │ ──► │ Calculations │ ──► │  Dashboard  │
│ raw table │     │ SUMIFS/pivots│     │ KPIs+charts │
└───────────┘     └──────────────┘     └─────────────┘
```

1. **Data** sheet(s): raw data, ideally Excel Tables or Power Query outputs. Never edited by hand.
2. **Calc** sheet: summary tables (SUMIFS, COUNTIFS, pivot tables) that feed the charts.
3. **Dashboard** sheet: KPI cards, charts, slicers/drop-downs — no raw data.

## Planning (before opening Excel)

- **Who** uses it and **what decision** does it support?
- Which **5–7 KPIs** matter? (e.g. revenue, orders, average order value, return rate, attainment vs target)
- What comparisons? (vs target, vs last period, by region/product)
- What filters does the user need? (region, month, category)

## Layout and design rules

- Most important KPIs **top-left** (people read in a Z pattern).
- A grid: KPI cards in one row, 2–4 charts below, aligned edges (`Alt` while dragging snaps to cells).
- Limited colours: one brand/accent colour, grey for context, red/green only for good/bad.
- Hide gridlines (View → untick *Gridlines*), headings optional.
- Consistent number formats (`$#,##0,"K"`), short titles that state the message.
- Fit one screen (about columns A:T, rows 1:40 at 100 % zoom).
- Protect the layout (Review → Protect Sheet, allowing slicers/pivot use).

## KPI cards

A KPI card is a few merged-looking cells (use *Center Across Selection*) with:

```text
┌──────────────────┐
│ Total Revenue    │  label (small, grey)
│ $908.5K          │  value: =SUM(Sales!L2:L1001) with format $#,##0.0,"K"
│ ▲ 6.2% vs target │  comparison with conditional formatting / custom format [Color10]▲0.0%;[Red]▼0.0%
└──────────────────┘
```

Link a text box to a cell for large fonts: select the text box, type `=` in the formula bar and click the cell.

## Interactivity options

| Method | Works with | Notes |
|---|---|---|
| **Slicers** | Pivot tables, Tables | Easiest; one slicer can drive several pivots (Report Connections) |
| **Timelines** | Pivot tables (dates) | Day/month/quarter/year |
| **Drop-down (Data Validation)** + formulas | SUMIFS/INDEX formulas | Works in every version, no pivots needed |
| Form controls (combo box, option buttons, check boxes) | Linked cells + formulas | Developer tab |
| Dynamic arrays (FILTER/SORTBY) | 365 | Lists that update instantly |

## Step-by-step: a mini sales dashboard with formulas only

1. **Calc sheet**: monthly revenue table (12 SUMIFS), region table (4 SUMIF), category table, top-5 reps (LARGE + INDEX/MATCH).
2. Add a **region selector** on the dashboard (Data Validation list: All, North, South, East, West) and make the SUMIFS use it:
   `=SUMIFS(Sales!$L$2:$L$1001,Sales!$B$2:$B$1001,">="&A2,Sales!$B$2:$B$1001,"<="&EOMONTH(A2,0),Sales!$G$2:$G$1001,IF(Dashboard!$C$2="All","*",Dashboard!$C$2))`
   (the wildcard `"*"` matches every region).
3. **Dashboard sheet**: 4 KPI cards (Revenue, Orders, Avg order, Units), a line chart of monthly revenue, a bar chart by category, a doughnut by region.
4. Format, hide gridlines, test every selector value, check numbers against a pivot table.

The [Sales Performance Dashboard project](../projects/08-sales-performance-dashboard/README.md) implements exactly this, and the [Business Performance Dashboard](../projects/10-business-performance-dashboard/README.md) extends it across sales, HR and finance.

## Common mistakes

- Too many charts and colours → nothing stands out.
- Calculations mixed into the dashboard sheet → hard to maintain.
- Hard-coded numbers in KPI cards → they don't refresh.
- Pie charts for comparisons, 3-D effects, unlabeled axes.
- Not testing with filters → empty charts or #DIV/0! when a region has no data (wrap ratios in IFERROR).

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

🎉 **Level 8 complete!** Continue with [Level 9 – Pivot tables](../pivot-tables/README.md).
