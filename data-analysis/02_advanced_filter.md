# Advanced Filter

[⬅ Previous: Sorting & filtering](01_sorting_filtering.md) · [Level 7 overview](README.md) · [Next: Excel Tables ➡](03_excel_tables.md)

## When to use it

AutoFilter is great for exploring. **Advanced Filter** is for:

- complex AND/OR combinations across columns,
- **extracting** matching rows to another place,
- choosing **which columns** to extract,
- getting **unique records** without formulas.

Location: **Data → Sort & Filter → Advanced**.

## The criteria range

A small table **with the same header names** as the data. Conditions on the **same row** are combined with **AND**; conditions on **different rows** with **OR**.

### Example 1 — AND
Furniture **and** West **and** Quantity ≥ 3:

| Category | Region | Quantity |
|---|---|---|
| Furniture | West | >=3 |

### Example 2 — OR
Electronics in the East **or** any order above 3,000:

| Category | Region | Revenue |
|---|---|---|
| Electronics | East | |
| | | >3000 |

### Example 3 — a range on one column
Orders in Q4: repeat the header.

| OrderDate | OrderDate |
|---|---|
| >=2025-10-01 | <=2025-12-31 |

### Criteria syntax

| Criteria | Matches |
|---|---|
| `West` | text **beginning with** West (!) |
| `="=West"` | exactly West |
| `<>Cancelled` | not Cancelled |
| `*Desk*` | contains Desk |
| `>2000` | numbers > 2000 |
| (formula) `=L2>AVERAGE($L$2:$L$1001)` | **computed criteria** — leave the header cell blank or use a name not in the data |

## Step-by-step: extract West furniture orders (3+ units) with selected columns

1. Create the criteria range above (e.g. in Q1:S2 of a new sheet `Extract`).
2. On the same sheet, type the output headers: `OrderID`, `SalesRep`, `Revenue` in Q5:S5.
3. **Start from the `Extract` sheet** (Advanced Filter can only copy to the active sheet).
4. Data → Advanced → **Copy to another location**.
   - List range: `Sales!$A$1:$N$1001`
   - Criteria range: `Extract!$Q$1:$S$2`
   - Copy to: `Extract!$Q$5:$S$5`
5. OK → 22 matching rows appear with only the three columns.

## Unique records only

Advanced → Copy to another location → select only one column as List range → tick **Unique records only**. A quick way to list the 8 sales reps or 39 products without formulas. (365: `=UNIQUE(range)`.)

## Common mistakes

- Header spelling in the criteria range doesn't match the data exactly.
- A completely **blank row** inside the criteria range → matches everything.
- Copy-to location on another sheet while starting from the data sheet → error message *You can only copy filtered data to the active sheet*.
- Advanced Filter results are **static** — rerun after the data changes (or use FILTER in 365).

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

[Next: Excel Tables ➡](03_excel_tables.md)
