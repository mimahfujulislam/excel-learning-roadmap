# Charts, Sparklines & Dashboards — Exercises

Level: **Advanced (Levels 7–10 – Data Management, Visualization, Pivot Tables & Advanced Excel)** · 10 exercises · [⬅ Back to advanced exercises](README.md) · [📘 Learn this topic first](../../visualization/README.md)

> Work in a **copy** of [`datasets/excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx) unless the exercise says otherwise. Try every exercise yourself before opening its solution.

| ID | Exercise | Difficulty | Concept |
|---|---|---|---|
| [EX200](#ex200) | Monthly revenue line chart | ⭐⭐ Medium | Line chart |
| [EX201](#ex201) | Revenue by category column chart | ⭐ Easy | Column chart |
| [EX202](#ex202) | Horizontal bar chart of sales reps | ⭐ Easy | Bar chart |
| [EX203](#ex203) | Regional share doughnut chart | ⭐ Easy | Pie/Doughnut |
| [EX204](#ex204) | Scatter plot of quantity vs revenue | ⭐⭐ Medium | Scatter + trendline |
| [EX205](#ex205) | Combo chart: revenue vs target | ⭐⭐⭐ Challenging | Combo chart & secondary axis |
| [EX206](#ex206) | Histogram of order values | ⭐⭐ Medium | Histogram |
| [EX207](#ex207) | Waterfall from budget to actual | ⭐⭐⭐ Challenging | Waterfall chart |
| [EX208](#ex208) | Sparklines per sales rep | ⭐ Easy | Sparklines |
| [EX209](#ex209) | Dynamic chart with a drop-down | ⭐⭐⭐ Challenging | Dynamic chart (INDEX + validation) |

---

<a id="ex200"></a>
### EX200 · Monthly revenue line chart

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Line chart |

**Problem**

Build the monthly revenue table (SUMIFS by month) and plot it as a **line chart** with title, axis titles and data labels for the highest month.

**Expected output:** A line chart that climbs through the year (peak in August, strong Q4).

➡️ **Solution:** [EX200 solution](../../solutions/advanced/EX200_monthly_revenue_line_chart.md)

---

<a id="ex201"></a>
### EX201 · Revenue by category column chart

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Column chart |

**Problem**

Create a **clustered column chart** of revenue by Category, sorted from largest to smallest.

**Expected output:** Four columns, tallest first.

➡️ **Solution:** [EX201 solution](../../solutions/advanced/EX201_revenue_by_category_column_chart.md)

---

<a id="ex202"></a>
### EX202 · Horizontal bar chart of sales reps

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Bar chart |

**Problem**

Show revenue per sales rep as a **bar chart** (horizontal) with the best rep at the top.

**Expected output:** Eight horizontal bars.

➡️ **Solution:** [EX202 solution](../../solutions/advanced/EX202_horizontal_bar_chart_of_sales_reps.md)

---

<a id="ex203"></a>
### EX203 · Regional share doughnut chart

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Pie/Doughnut |

**Problem**

Create a **doughnut chart** showing each region's share of revenue, with percentage labels.

**Expected output:** Four slices with % labels.

➡️ **Solution:** [EX203 solution](../../solutions/advanced/EX203_regional_share_doughnut_chart.md)

---

<a id="ex204"></a>
### EX204 · Scatter plot of quantity vs revenue

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Scatter + trendline |

**Problem**

Plot Quantity (x) against Revenue (y) for all orders and add a **linear trendline** with R².

**Expected output:** A scatter cloud with a trendline.

➡️ **Solution:** [EX204 solution](../../solutions/advanced/EX204_scatter_plot_of_quantity_vs_revenue.md)

---

<a id="ex205"></a>
### EX205 · Combo chart: revenue vs target

| | |
|---|---|
| **Difficulty** | ⭐⭐⭐ Challenging |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv), [`Targets`](../../datasets/sales_targets.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Combo chart & secondary axis |

**Problem**

For each month show total revenue (columns) against total target of all reps (line on the same axis), and the attainment % on a **secondary axis**.

**Expected output:** Combo chart with two axes.

➡️ **Solution:** [EX205 solution](../../solutions/advanced/EX205_combo_chart_revenue_vs_target.md)

---

<a id="ex206"></a>
### EX206 · Histogram of order values

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Histogram |

**Problem**

Create a **histogram** of Revenue with bins of width 500.

**Expected output:** A right-skewed histogram.

➡️ **Solution:** [EX206 solution](../../solutions/advanced/EX206_histogram_of_order_values.md)

---

<a id="ex207"></a>
### EX207 · Waterfall from budget to actual

| | |
|---|---|
| **Difficulty** | ⭐⭐⭐ Challenging |
| **Dataset** | [`Expenses`](../../datasets/finance_data.csv), [`Budget`](../../datasets/department_budget.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Waterfall chart |

**Problem**

Build a waterfall showing: Total budget → minus/plus the variance of each expense category → Total actual.

**Expected output:** Waterfall with floating bars.

➡️ **Solution:** [EX207 solution](../../solutions/advanced/EX207_waterfall_from_budget_to_actual.md)

---

<a id="ex208"></a>
### EX208 · Sparklines per sales rep

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Targets`](../../datasets/sales_targets.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Sparklines |

**Problem**

In the Targets sheet add a column of **line sparklines** showing each rep's monthly target pattern, with the high point marked.

**Expected output:** Tiny in-cell trend lines.

➡️ **Solution:** [EX208 solution](../../solutions/advanced/EX208_sparklines_per_sales_rep.md)

---

<a id="ex209"></a>
### EX209 · Dynamic chart with a drop-down

| | |
|---|---|
| **Difficulty** | ⭐⭐⭐ Challenging |
| **Dataset** | [`Targets`](../../datasets/sales_targets.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Dynamic chart (INDEX + validation) |

**Problem**

Create a chart that shows the monthly targets of the rep selected in a drop-down cell.

**Expected output:** Chart changes when the drop-down changes.

➡️ **Solution:** [EX209 solution](../../solutions/advanced/EX209_dynamic_chart_with_a_drop_down.md)
