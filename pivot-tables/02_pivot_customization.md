# Customising Pivot Tables — Grouping, Sorting, Filtering, Value Settings, Calculated Fields

[⬅ Previous: Pivot basics](01_pivot_table_basics.md) · [Level 9 overview](README.md) · [Next: Slicers, timelines & pivot charts ➡](03_slicers_timelines_pivot_charts.md)

## Grouping data

### Dates
Drag `OrderDate` to Rows. Microsoft 365 groups it automatically into Years/Quarters/Months. Otherwise: right-click a date → **Group** → select **Months** and **Quarters** (and Years if the data spans several years) → OK.

Q4 2025 revenue = **273,043.32** — the strongest quarter.

### Numbers into bands
Rows: `Salary` (Employees) → right-click → Group → *Starting at* 40000, *Ending at* 140000, *By* 20000. Values: Count of EmployeeID. The 40,000–59,999 band holds **80** employees.

### Text items (manual groups)
Select several items (e.g. North and East) → right-click → **Group** → rename *Group1* to *North-East*. Useful for custom territories.

**Ungroup** reverses any grouping.

## Sorting

- Click the Row Labels ▾ → **Sort A→Z / Z→A**, or **More Sort Options → Descending by Sum of Revenue**.
- Right-click a value → Sort → Largest to Smallest.
- Drag an item to a new position for a custom order.

## Filtering

| Filter | Where | Example |
|---|---|---|
| Label filter | Row Labels ▾ → Label Filters | Customer begins with "C01" |
| **Value filter** | Row Labels ▾ → Value Filters | **Top 10** → Top 5 items by Sum of Revenue |
| Manual | untick items | hide *Cancelled* |
| Report filter | Filters area | OrderStatus = Delivered |
| Slicers / timelines | [next lesson](03_slicers_timelines_pivot_charts.md) | clickable buttons |

## Value Field Settings

Click a field in Values → **Value Field Settings** (or right-click a value):

### Summarize Values By
Sum, Count, Average, Max, Min, Product, Count Numbers, StdDev, Var — and with the Data Model, **Distinct Count**.

### Show Values As

| Option | Answers |
|---|---|
| **% of Grand Total** | Electronics = 48.3 % of all revenue |
| % of Column Total / % of Row Total | share within each region/category |
| % of Parent Row Total | share within a group (sub-category within category) |
| **Difference From** (previous month) | month-on-month change |
| **% Difference From** | growth % |
| **Running Total In** (OrderDate) | cumulative revenue |
| **Rank Largest to Smallest** | rank of each rep |
| Index | relative importance |

Tip: drag the same field into Values several times — e.g. Sum, Average and % of Grand Total side by side. Rename each column header by typing over it (e.g. *Revenue*, *Avg order*, *Share*).

## Calculated fields

PivotTable Analyze → **Fields, Items & Sets → Calculated Field**:

```text
Name:    Profit
Formula: = Revenue - Cost
```

(First add a `Cost` column to the source: `=I2*INDEX(Products!$F$2:$F$40,MATCH(E2,Products!$A$2:$A$40,0))`, then refresh.) Total profit = **292,634.47**.

⚠️ Calculated fields operate on the **sums** of fields, not row by row. `=Quantity*UnitPrice` gives Σquantity × Σprice — wrong! Do row-level maths in the source data (or with DAX measures in Power Pivot).

**Calculated items** (formulas between items of one field, e.g. North + East) exist too but are best avoided — they can distort totals.

## Layout and design

PivotTable **Design** tab:

| Option | Choices |
|---|---|
| Report Layout | Compact (default) · **Outline** · **Tabular** (one column per field, good for copying) · Repeat All Item Labels |
| Subtotals | Don't show / at bottom / at top |
| Grand Totals | On/Off for rows and columns |
| Blank Rows | Insert after each item |
| Styles | banded rows, colours |

PivotTable Analyze → **Options**: *For empty cells show* `0`, *Autofit column widths on update* (untick for dashboards), *Classic layout*.

## Common mistakes

- Grouping fails ("Cannot group that selection") → the date column contains text or blanks. Clean the source.
- Number format lost after refresh → use *Number Format* inside Value Field Settings.
- Calculated field multiplying sums (see above).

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

[Next: Slicers, timelines & pivot charts ➡](03_slicers_timelines_pivot_charts.md)
