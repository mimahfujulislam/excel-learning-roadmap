# Named Ranges, Grouping and Outlines

[⬅ Previous: Data cleaning](04_data_cleaning.md) · [Level 7 overview](README.md) · [Next: What-If Analysis ➡](06_what_if_analysis.md)

## Named ranges

A **name** is a label for a cell, range, constant or formula. Instead of `=SUMIF(Sales!$G$2:$G$1001,"West",Sales!$L$2:$L$1001)` you write:

```excel
=SUMIF(Region,"West",Revenue)
```

### Creating names

| Method | Steps |
|---|---|
| **Name Box** | Select `Sales!L2:L1001` → click the Name Box → type `Revenue` → Enter |
| **Define Name** | Formulas → Define Name → name, scope, refers to |
| **Create from Selection** | Select the table including headers → Formulas → Create from Selection → *Top row* → one name per column |
| **Constants** | Define Name → `TaxRate` refers to `=0.08` |

### Rules
- Start with a letter or underscore; no spaces (`Tax_Rate`, `TaxRate`); not a cell address (`Q1` is invalid).
- **Scope**: *Workbook* (usable everywhere) or a single sheet.
- Names are absolute references by default.

### Managing names
**Formulas → Name Manager** (`Ctrl+F3`): edit, delete, filter names with errors. **Formulas → Use in Formula** inserts a name; `F3` pastes a list of all names.

### Dynamic named ranges
A name can refer to a formula that grows with the data:

```excel
=OFFSET(Sales!$L$2,0,0,COUNTA(Sales!$L:$L)-1,1)
=Sales!$L$2:INDEX(Sales!$L:$L,COUNTA(Sales!$L:$L))        (non-volatile)
```

In modern Excel an [Excel Table](03_excel_tables.md) is usually simpler.

### Named LAMBDA functions
In Microsoft 365 a name can hold a custom function — see [LET & LAMBDA](../advanced-excel/02_let_and_lambda.md).

## Grouping and ungrouping

**Data → Outline → Group** (`Shift+Alt+→`) collapses rows or columns behind a **+/−** button. Unlike hiding, readers see that something is collapsed.

- Group monthly columns Jan–Dec to show only quarterly totals.
- Group detail rows under each region subtotal.
- Outline level buttons **1 2 3** at the top-left expand/collapse everything at once.
- **Ungroup**: `Shift+Alt+←`; **Clear Outline** removes all grouping.

## Automatic subtotals

**Data → Outline → Subtotal** inserts subtotal rows and an outline automatically:

1. **Sort** by the grouping column (e.g. Region).
2. Data → Subtotal: *At each change in* Region · *Use function* Sum · *Add subtotal to* Revenue.
3. Click outline level **2** to see one line per region plus the grand total.

The inserted formulas are `SUBTOTAL(9, …)`, so the grand total doesn't double-count. Remove with Subtotal → **Remove All**.

## Common mistakes

- A name with the same text as a column header in a Table → confusing. Prefix (`rngRevenue`).
- Deleting the range a name points to → the name shows `#REF!` in Name Manager.
- Using Subtotal on unsorted data → many small subtotals.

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

[Next: What-If Analysis ➡](06_what_if_analysis.md)
