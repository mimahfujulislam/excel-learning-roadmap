# Data Validation and Drop-down Lists

[⬅ Previous: Conditional Formatting](04_conditional_formatting.md) · [Level 3 overview](README.md) · [Next level: Text functions ➡](../text-functions/README.md)

## Concept

**Data Validation** controls *what can be typed* into a cell. It prevents errors at the source — a mistyped region (`Noth`) or a score of 150 never enters the data. Find it at **Data → Data Tools → Data Validation**.

## Validation types (Settings tab → Allow)

| Allow | Example rule |
|---|---|
| Any value | (default) |
| **Whole number** | between 0 and 100 (scores) |
| **Decimal** | between 0 and 0.15 (discount) |
| **List** | North, South, East, West |
| **Date** | between `=DATE(2025,1,1)` and `=DATE(2025,12,31)` |
| Time | between 08:00 and 18:00 |
| Text length | exactly 5 characters (product codes) |
| **Custom** | any TRUE/FALSE formula, e.g. `=COUNTIF($A:$A,A2)=1` (no duplicates) |

## The three tabs

1. **Settings** – the rule.
2. **Input Message** – a tooltip shown when the cell is selected ("Choose a sales region").
3. **Error Alert** – what happens on invalid input:
   - **Stop** – the entry is rejected.
   - **Warning** – the user can still accept it.
   - **Information** – just a message.

## Step-by-step: a Region drop-down

1. Select the input cell(s).
2. Data → Data Validation → Allow: **List**.
3. Source: `North,South,East,West` — or better, select a range that contains the list (e.g. `=$H$2:$H$5`, or a [Table](../../data-analysis/03_excel_tables.md) column so the list grows automatically).
4. Keep **In-cell dropdown** ticked → Input Message / Error Alert → OK.

In Microsoft 365 you can feed a list from a dynamic array: Source `=SORT(UNIQUE(Sales!$G$2:$G$1001))` placed in a helper cell, then Source `=$H$2#`.

## Dependent (cascading) drop-downs

Second list depends on the first: choose *Furniture* → see only *Chairs, Desks, Storage*.

1. Build a helper table: each category in a header cell, its sub-categories underneath (use `Office_Supplies` – names can't contain spaces).
2. Select each column of items and **Formulas → Define Name** with the header text (or *Create from Selection → Top row*).
3. A2: List with the category names.
4. B2: List with Source **`=INDIRECT(A2)`** — INDIRECT converts the text in A2 into the named range.

Microsoft 365 alternative without named ranges: `=FILTER(Products!$D$2:$D$40,Products!$C$2:$C$40=A2)` in a helper cell, then validate B2 with `=helper#` (use `UNIQUE` around FILTER to remove repeats).

## Finding invalid existing data

Validation only checks **new** entries. To audit existing data: Data → Data Validation ▾ → **Circle Invalid Data**. Remove circles with *Clear Validation Circles*.

## Copying and removing validation

- Paste Special → **Validation** copies only the rule.
- Data Validation → **Clear All** removes it.
- Pasting normal data **over** validated cells removes the validation — a common reason why rules "disappear".

## A finished example

Sheet **EX-Validation** in [`intermediate_solutions_workbook.xlsx`](../../solutions/intermediate/intermediate_solutions_workbook.xlsx) contains a small order-entry form with list, whole-number and date rules.

## Common mistakes

- List source typed with semicolons in a comma locale (or vice versa).
- Blank cells in the source range → blank lines in the drop-down.
- Forgetting the Error Alert → users see no explanation.
- Treating validation as security — it can be bypassed by pasting.

## Practice

<!-- EXERCISES:i3 -->
Exercises for this topic — [Conditional Formatting, Data Validation & Drop-downs](../../exercises/intermediate/03_conditional_formatting_validation.md) (10 exercises):

- [EX108 · Highlight big orders](../../exercises/intermediate/03_conditional_formatting_validation.md#ex108) ⭐ — [solution](../../solutions/intermediate/EX108_highlight_big_orders.md)
- [EX109 · Highlight whole rows of cancelled orders](../../exercises/intermediate/03_conditional_formatting_validation.md#ex109) ⭐⭐ — [solution](../../solutions/intermediate/EX109_highlight_whole_rows_of_cancelled_orders.md)
- [EX110 · Colour scale for test scores](../../exercises/intermediate/03_conditional_formatting_validation.md#ex110) ⭐ — [solution](../../solutions/intermediate/EX110_colour_scale_for_test_scores.md)
- [EX111 · Data bars for stock levels](../../exercises/intermediate/03_conditional_formatting_validation.md#ex111) ⭐ — [solution](../../solutions/intermediate/EX111_data_bars_for_stock_levels.md)
- [EX112 · Icon set for performance ratings](../../exercises/intermediate/03_conditional_formatting_validation.md#ex112) ⭐⭐ — [solution](../../solutions/intermediate/EX112_icon_set_for_performance_ratings.md)
- [EX113 · Highlight low stock with a formula](../../exercises/intermediate/03_conditional_formatting_validation.md#ex113) ⭐⭐ — [solution](../../solutions/intermediate/EX113_highlight_low_stock_with_a_formula.md)
- [EX114 · Find duplicate emails in messy data](../../exercises/intermediate/03_conditional_formatting_validation.md#ex114) ⭐⭐ — [solution](../../solutions/intermediate/EX114_find_duplicate_emails_in_messy_data.md)
- [EX115 · Drop-down list for Region](../../exercises/intermediate/03_conditional_formatting_validation.md#ex115) ⭐ — [solution](../../solutions/intermediate/EX115_drop_down_list_for_region.md)
- [EX116 · Restrict scores to 0–100](../../exercises/intermediate/03_conditional_formatting_validation.md#ex116) ⭐ — [solution](../../solutions/intermediate/EX116_restrict_scores_to_0_100.md)
- [EX117 · Dependent drop-down lists](../../exercises/intermediate/03_conditional_formatting_validation.md#ex117) ⭐⭐⭐ — [solution](../../solutions/intermediate/EX117_dependent_drop_down_lists.md)
<!-- /EXERCISES -->

🎉 **Level 3 complete!** Continue with [Level 4 – Text functions](../text-functions/README.md).
