# Sorting and Filtering Data

[⬅ Level 7 overview](README.md) · [Next: Advanced Filter ➡](02_advanced_filter.md)

## Before you start

Sorting and filtering work on a **contiguous table**: one header row, no completely blank rows or columns. Click any single cell inside the table — Excel detects the whole range automatically.

## Sorting

### Quick sort
Click a cell in the column → **Data → A→Z** or **Z→A** (also Home → Sort & Filter).

| Data type | A→Z means |
|---|---|
| Text | alphabetical |
| Numbers | smallest → largest |
| Dates | oldest → newest |

### Multi-level sort
**Data → Sort** (the big button):

1. *Sort by* `Region`, Order *A to Z*.
2. **Add Level** → *Then by* `Revenue`, *Largest to Smallest*.
3. Tick **My data has headers** → OK.

Result: regions alphabetically, and within each region the biggest orders first.

### Other sort options
- **Sort On**: Cell Values, Cell Color, Font Color, Conditional Formatting Icon.
- **Custom List**: e.g. Sales, Marketing, Operations, IT, Finance, HR — or month names in calendar order.
- **Options… → Sort left to right** sorts columns instead of rows.
- **Case sensitive** option.

> ⚠️ **Never sort a single column of a table.** If you select just one column and sort, Excel asks whether to *Expand the selection* — always expand, otherwise rows get mixed up.

## Filtering (AutoFilter)

Turn on: **Data → Filter** or `Ctrl+Shift+L`. Drop-down arrows appear in the header row.

| Filter type | Options |
|---|---|
| **Text Filters** | Equals, Does Not Equal, Begins With, Contains, Custom (with `*` and `?`) |
| **Number Filters** | Greater Than, Between, **Top 10…**, Above/Below Average |
| **Date Filters** | Today, This Month, Last Quarter, Year to Date, Between, grouped tree by year/month/day |
| **Filter by Color** | cell or font colour (e.g. from conditional formatting) |
| Search box | type to tick matching items |

Filters in different columns combine with **AND**. Within one column you can tick several items (**OR**).

### Step-by-step: Electronics orders over 2,000 in North or South

1. `Ctrl+Shift+L` on the Sales table.
2. Category ▾ → only *Electronics*.
3. Region ▾ → *North* and *South*.
4. Revenue ▾ → Number Filters → Greater Than → `2000`.
5. Status bar: *31 of 1000 records found*.

### Working with filtered data
- `SUBTOTAL(109, …)` or a Table **Total Row** sums only visible rows ([SUBTOTAL](../formulas-and-functions/basic-functions/04_subtotal_and_errors.md)).
- Copy/paste of a filtered range copies **only visible rows**.
- **Clear** (Data → Clear) removes all filter criteria; **Reapply** refreshes after data changes.
- Right-click a cell → Filter → *Filter by Selected Cell's Value* — a fast shortcut.

## Sorting and filtering with formulas (Microsoft 365)

```excel
=SORT(Sales!A2:N1001,12,-1)                         whole table by Revenue, descending
=FILTER(Sales!A2:N1001,Sales!G2:G1001="East")        live filtered copy
```

See [Dynamic arrays](../advanced-excel/01_dynamic_arrays.md). Unlike the Ribbon commands, these update automatically.

## Common mistakes

- Blank row inside the data → sort/filter covers only part of the table.
- Headers sorted into the data → tick *My data has headers*.
- Forgetting a filter is active → totals and charts look "wrong". Look for the funnel icon on a header.
- Numbers stored as text sort as text: 1, 10, 100, 2…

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

[Next: Advanced Filter ➡](02_advanced_filter.md)
