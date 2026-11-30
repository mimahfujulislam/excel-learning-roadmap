# Excel Tables

[⬅ Previous: Advanced Filter](02_advanced_filter.md) · [Level 7 overview](README.md) · [Next: Data cleaning ➡](04_data_cleaning.md)

## Concept

An **Excel Table** (Insert → Table, or `Ctrl+T`) turns a plain range into a smart object that:

- **expands automatically** when you add rows or columns,
- fills formulas down the whole column (**calculated columns**),
- uses readable **structured references** (`tblSales[Revenue]`),
- has built-in filter buttons, banded formatting and an optional **Total Row**,
- is the best source for pivot tables, charts, data validation lists and Power Query.

> Note: "Table" here means this feature — not just any table of data.

## Creating a table

1. Click inside the data → `Ctrl+T` → check *My table has headers* → OK.
2. **Table Design → Table Name**: give it a meaningful name with no spaces, e.g. `tblSales`, `tblProducts`.
3. Choose a style; tick/untick Header Row, Total Row, Banded Rows, First/Last Column, Filter Button.

## Structured references

| Reference | Meaning |
|---|---|
| `tblSales[Revenue]` | the Revenue column (data only) |
| `tblSales[[#Headers],[Revenue]]` | the header cell |
| `tblSales[#All]` | whole table including headers and totals |
| `tblSales[#Totals]` | the total row |
| `[@Revenue]` | Revenue **in this row** (inside the table) |
| `tblSales[[Quantity]:[Revenue]]` | a block of adjacent columns |

```excel
=SUM(tblSales[Revenue])
=SUMIFS(tblSales[Revenue],tblSales[Region],"East")
=XLOOKUP([@ProductID],tblProducts[ProductID],tblProducts[ProductName])
=[@UnitPrice]-[@UnitCost]                     calculated column inside tblProducts
```

Structured references never need `$` signs and grow with the table — no more `L2:L1001` that misses row 1002.

## Calculated columns

Type a formula in the first cell of a new column inside the table: Excel fills it down the entire column instantly and keeps it consistent for new rows.

## Total Row

Table Design → tick **Total Row**. Each total cell has a drop-down (Sum, Average, Count, Max, …) that uses `SUBTOTAL(109, …)`, so totals respect filters.

## Slicers for tables

Table Design → **Insert Slicer** → pick columns → clickable filter buttons (great for simple dashboards; see [Level 9](../pivot-tables/03_slicers_timelines_pivot_charts.md)).

## Converting back

Table Design → **Convert to Range** — formatting stays, structured references turn into normal references.

## Example in the repository

Sheet **EX-Table** in [`advanced_solutions_workbook.xlsx`](../solutions/advanced/advanced_solutions_workbook.xlsx) contains `tblProducts` with a Margin calculated column and a Total Row.

## Common mistakes

- Merged cells or blank header cells → Excel invents headers (`Column1`).
- Two tables touching each other — leave at least one empty row/column between them.
- Tables can't contain **dynamic array spills** — keep FILTER/UNIQUE outputs outside tables.
- Shared workbooks / some old features don't support tables.

## Practice

<!-- EXERCISES:a1 -->
Exercises for this topic — [Sorting, Filtering, Tables, Cleaning & Named Ranges](../exercises/advanced/01_data_management.md) (14 exercises):

- [EX181 · Multi-level sort](../exercises/advanced/01_data_management.md#ex181) ⭐ — [solution](../solutions/advanced/EX181_multi_level_sort.md)
- [EX182 · Custom list sort](../exercises/advanced/01_data_management.md#ex182) ⭐⭐ — [solution](../solutions/advanced/EX182_custom_list_sort.md)
- [EX183 · AutoFilter with multiple conditions](../exercises/advanced/01_data_management.md#ex183) ⭐⭐ — [solution](../solutions/advanced/EX183_autofilter_with_multiple_conditions.md)
- [EX184 · Date and top-10 filters](../exercises/advanced/01_data_management.md#ex184) ⭐⭐ — [solution](../solutions/advanced/EX184_date_and_top_10_filters.md)
- [EX185 · Advanced Filter to another location](../exercises/advanced/01_data_management.md#ex185) ⭐⭐⭐ — [solution](../solutions/advanced/EX185_advanced_filter_to_another_location.md)
- [EX186 · Convert data to an Excel Table](../exercises/advanced/01_data_management.md#ex186) ⭐⭐ — [solution](../solutions/advanced/EX186_convert_data_to_an_excel_table.md)
- [EX187 · Remove duplicate records](../exercises/advanced/01_data_management.md#ex187) ⭐⭐ — [solution](../solutions/advanced/EX187_remove_duplicate_records.md)
- [EX188 · Text to Columns](../exercises/advanced/01_data_management.md#ex188) ⭐ — [solution](../solutions/advanced/EX188_text_to_columns.md)
- [EX189 · Clean the messy contacts list](../exercises/advanced/01_data_management.md#ex189) ⭐⭐⭐ — [solution](../solutions/advanced/EX189_clean_the_messy_contacts_list.md)
- [EX190 · Handle missing values](../exercises/advanced/01_data_management.md#ex190) ⭐⭐ — [solution](../solutions/advanced/EX190_handle_missing_values.md)
- [EX191 · Convert text dates to real dates](../exercises/advanced/01_data_management.md#ex191) ⭐⭐⭐ — [solution](../solutions/advanced/EX191_convert_text_dates_to_real_dates.md)
- [EX192 · Create and use named ranges](../exercises/advanced/01_data_management.md#ex192) ⭐⭐ — [solution](../solutions/advanced/EX192_create_and_use_named_ranges.md)
- [EX193 · Group rows into an outline](../exercises/advanced/01_data_management.md#ex193) ⭐⭐ — [solution](../solutions/advanced/EX193_group_rows_into_an_outline.md)
- [EX194 · Unique list of sales reps (no formulas)](../exercises/advanced/01_data_management.md#ex194) ⭐ — [solution](../solutions/advanced/EX194_unique_list_of_sales_reps_no_formulas.md)
<!-- /EXERCISES -->

[Next: Data cleaning ➡](04_data_cleaning.md)
