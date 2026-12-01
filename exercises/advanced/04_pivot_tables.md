# Pivot Tables, Pivot Charts, Slicers & Timelines — Exercises

Level: **Advanced (Levels 7–10 – Data Management, Visualization, Pivot Tables & Advanced Excel)** · 11 exercises · [⬅ Back to advanced exercises](README.md) · [📘 Learn this topic first](../../pivot-tables/README.md)

> Work in a **copy** of [`datasets/excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx) unless the exercise says otherwise. Try every exercise yourself before opening its solution.

| ID | Exercise | Difficulty | Concept |
|---|---|---|---|
| [EX210](#ex210) | Your first pivot table | ⭐ Easy | Pivot table basics |
| [EX211](#ex211) | Rows and columns | ⭐ Easy | Rows, Columns, Values |
| [EX212](#ex212) | Report filter | ⭐ Easy | Filters area |
| [EX213](#ex213) | Group dates by month and quarter | ⭐⭐ Medium | Grouping dates |
| [EX214](#ex214) | Group numbers into bands | ⭐⭐ Medium | Grouping numbers |
| [EX215](#ex215) | Value field settings: average and % of total | ⭐⭐ Medium | Value Field Settings / Show Values As |
| [EX216](#ex216) | Calculated field: profit | ⭐⭐⭐ Challenging | Calculated fields |
| [EX217](#ex217) | Slicers and timeline | ⭐⭐ Medium | Slicers & Timelines |
| [EX218](#ex218) | Pivot chart | ⭐ Easy | PivotCharts |
| [EX219](#ex219) | Top 5 customers by revenue | ⭐⭐ Medium | Pivot value filters & sorting |
| [EX220](#ex220) | Pivot dashboard with GETPIVOTDATA | ⭐⭐⭐ Challenging | GETPIVOTDATA |

---

<a id="ex210"></a>
### EX210 · Your first pivot table

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Pivot table basics |

**Problem**

Create a pivot table on a new sheet with **Region** in Rows and **Sum of Revenue** in Values.

**Expected output:** Four regions with totals and a grand total.

➡️ **Solution:** [EX210 solution](../../solutions/advanced/EX210_your_first_pivot_table.md)

---

<a id="ex211"></a>
### EX211 · Rows and columns

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Rows, Columns, Values |

**Problem**

Rows: **Category**, Columns: **Region**, Values: Sum of Revenue. What is Furniture revenue in the North?

**Expected output:** A cross-tab; one cell value.

➡️ **Solution:** [EX211 solution](../../solutions/advanced/EX211_rows_and_columns.md)

---

<a id="ex212"></a>
### EX212 · Report filter

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Filters area |

**Problem**

Add **OrderStatus** as a report filter and show only Delivered orders. What is the grand total?

**Expected output:** Grand total of delivered revenue.

➡️ **Solution:** [EX212 solution](../../solutions/advanced/EX212_report_filter.md)

---

<a id="ex213"></a>
### EX213 · Group dates by month and quarter

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Grouping dates |

**Problem**

Put OrderDate in Rows and group by **Quarters** and **Months**. What is Q4 revenue?

**Expected output:** Quarter/month hierarchy; one value.

➡️ **Solution:** [EX213 solution](../../solutions/advanced/EX213_group_dates_by_month_and_quarter.md)

---

<a id="ex214"></a>
### EX214 · Group numbers into bands

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Employees`](../../datasets/employee_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Grouping numbers |

**Problem**

Analyse employees: Rows = Salary grouped in bands of **20,000** starting at 40,000; Values = Count of EmployeeID. How many earn 40,000–59,999?

**Expected output:** Salary bands with counts.

➡️ **Solution:** [EX214 solution](../../solutions/advanced/EX214_group_numbers_into_bands.md)

---

<a id="ex215"></a>
### EX215 · Value field settings: average and % of total

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Value Field Settings / Show Values As |

**Problem**

Show Revenue by Category three ways: **Sum**, **Average**, and **% of Grand Total**. What share does Electronics have?

**Expected output:** Three value columns.

➡️ **Solution:** [EX215 solution](../../solutions/advanced/EX215_value_field_settings_average_and_of_total.md)

---

<a id="ex216"></a>
### EX216 · Calculated field: profit

| | |
|---|---|
| **Difficulty** | ⭐⭐⭐ Challenging |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv), [`Products`](../../datasets/product_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Calculated fields |

**Problem**

Add a column `Cost` (= Quantity × UnitCost via lookup) to the source data, refresh, and create a **calculated field** `Profit = Revenue - Cost`. What is total profit?

**Expected output:** Total profit.

➡️ **Solution:** [EX216 solution](../../solutions/advanced/EX216_calculated_field_profit.md)

---

<a id="ex217"></a>
### EX217 · Slicers and timeline

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Slicers & Timelines |

**Problem**

Add a **Slicer** for Region and Category and a **Timeline** for OrderDate. Select West + Accessories in Q3. What revenue does the pivot show?

**Expected output:** Interactive filter buttons; one value.

➡️ **Solution:** [EX217 solution](../../solutions/advanced/EX217_slicers_and_timeline.md)

---

<a id="ex218"></a>
### EX218 · Pivot chart

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | PivotCharts |

**Problem**

Create a **PivotChart** (clustered column) of revenue by Region and Category; filter it with the slicers.

**Expected output:** A chart that follows the pivot.

➡️ **Solution:** [EX218 solution](../../solutions/advanced/EX218_pivot_chart.md)

---

<a id="ex219"></a>
### EX219 · Top 5 customers by revenue

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv), [`Customers`](../../datasets/customer_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Pivot value filters & sorting |

**Problem**

Pivot: Rows = CustomerID, Values = Sum of Revenue, then use **Value Filters → Top 10** to show only the top 5. Who is #1?

**Expected output:** Five customers.

➡️ **Solution:** [EX219 solution](../../solutions/advanced/EX219_top_5_customers_by_revenue.md)

---

<a id="ex220"></a>
### EX220 · Pivot dashboard with GETPIVOTDATA

| | |
|---|---|
| **Difficulty** | ⭐⭐⭐ Challenging |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | GETPIVOTDATA |

**Problem**

On a dashboard sheet reference a pivot value with GETPIVOTDATA (e.g. West revenue) so a KPI card stays correct when the pivot layout changes.

**Expected output:** A KPI cell linked to the pivot.

➡️ **Solution:** [EX220 solution](../../solutions/advanced/EX220_pivot_dashboard_with_getpivotdata.md)
