# 11. Find & Replace and Freeze Panes

[⬅ Previous: Rows & Columns](10_rows_columns_management.md) · [Level 1 overview](README.md) · [Next: Page Layout & Printing ➡](12_page_layout_printing.md)

## Find (`Ctrl+F`)

1. Press `Ctrl+F`, type what you are looking for, click **Find Next** (one by one) or **Find All** (a list of every match with sheet, cell and value). The bottom of the dialog shows `N cell(s) found`.
2. In the Find All list, `Ctrl+A` selects all matching cells at once — then you can format them together.

**Options ▸** gives you:

| Option | Meaning |
|---|---|
| Within: Sheet / Workbook | Search the active sheet or every sheet |
| Search: By Rows / By Columns | Search order |
| Look in: Formulas / Values / Notes | Search what's typed (formulas) or what's displayed (values) |
| Match case | `North` ≠ `north` |
| Match entire cell contents | `Desk` won't match `Standing Desk Electric` |
| Format… | Find cells with a specific format |

### Wildcards

| Wildcard | Matches | Example |
|---|---|---|
| `*` | Any number of characters | `*Desk*` → anything containing *Desk* |
| `?` | Exactly one character | `P00?` → P001…P009 |
| `~` | Treat the next `*` or `?` literally | `~*` finds a real asterisk |

The same wildcards work in COUNTIF, SUMIF, VLOOKUP and XLOOKUP ([Level 3](../formulas-and-functions/logical-functions/03_conditional_aggregation.md)).

## Replace (`Ctrl+H`)

1. Select the column(s) to limit the replacement (otherwise the whole sheet is used).
2. Find what: `Bank Transfer` · Replace with: `Wire Transfer`.
3. **Replace All** — Excel reports how many replacements were made.

Useful tricks:

- Replace double spaces `"  "` with single spaces (repeat until 0 replacements) — or use [TRIM](../formulas-and-functions/text-functions/02_cleaning_and_case.md).
- Replace `-` with nothing to remove dashes from codes.
- Replace a word with itself plus formatting (Options → Format) to highlight it everywhere.

> ⚠️ Replace All also changes **formulas** if *Look in* is Formulas — replacing `L` with `M` could break every formula that contains `L`. Always limit the selection and check *Match entire cell contents* when appropriate. `Ctrl+Z` undoes the whole operation.

## Go To Special (`F5` → Special…)

Selects cells by type: **Blanks**, **Constants**, **Formulas**, **Errors**, **Visible cells only**, **Conditional formats**, **Data validation**. Example: select all blanks in a column and type a value + `Ctrl+Enter` to fill them all (see [EX190](../exercises/advanced/01_data_management.md#ex190)).

## Freeze Panes

When you scroll down a 1,000-row table the headers disappear. **Freeze Panes** keeps them visible.

| Option (View → Freeze Panes) | Freezes |
|---|---|
| **Freeze Top Row** | Row 1 |
| **Freeze First Column** | Column A |
| **Freeze Panes** | Everything **above and left** of the active cell |
| Unfreeze Panes | Removes freezing |

### Step-by-step: freeze headers and the OrderID column

1. Click **B2**.
2. View → Freeze Panes → **Freeze Panes**.
3. Scroll down and right: row 1 and column A stay in place.

### Related view tools

- **Split** (View → Split): divides the window into 2–4 independently scrollable panes.
- **New Window + Arrange All**: view two sheets of the same workbook side by side.
- **Zoom**: `Ctrl`+mouse wheel.

## Common mistakes

- **Freezing at the wrong cell** — e.g. clicking A1 before Freeze Panes does nothing useful. Unfreeze, select the right cell, freeze again.
- **Searching for a number formatted as currency**: search `1250`, not `$1,250`, when *Look in* is Formulas.

## Practice

<!-- EXERCISES:b5 -->
Exercises for this topic — [Rows, Columns, Find & Replace, Freeze Panes](../exercises/beginner/05_rows_columns_find_freeze.md) (7 exercises):

- [EX023 · AutoFit and set exact column widths](../exercises/beginner/05_rows_columns_find_freeze.md#ex023) ⭐ — [solution](../solutions/beginner/EX023_autofit_and_set_exact_column_widths.md)
- [EX024 · Insert and delete rows and columns](../exercises/beginner/05_rows_columns_find_freeze.md#ex024) ⭐ — [solution](../solutions/beginner/EX024_insert_and_delete_rows_and_columns.md)
- [EX025 · Hide and unhide columns](../exercises/beginner/05_rows_columns_find_freeze.md#ex025) ⭐ — [solution](../solutions/beginner/EX025_hide_and_unhide_columns.md)
- [EX026 · Find all orders of one sales rep](../exercises/beginner/05_rows_columns_find_freeze.md#ex026) ⭐ — [solution](../solutions/beginner/EX026_find_all_orders_of_one_sales_rep.md)
- [EX027 · Replace a payment method name](../exercises/beginner/05_rows_columns_find_freeze.md#ex027) ⭐ — [solution](../solutions/beginner/EX027_replace_a_payment_method_name.md)
- [EX028 · Freeze the header row and first column](../exercises/beginner/05_rows_columns_find_freeze.md#ex028) ⭐ — [solution](../solutions/beginner/EX028_freeze_the_header_row_and_first_column.md)
- [EX029 · Wildcard search](../exercises/beginner/05_rows_columns_find_freeze.md#ex029) ⭐⭐ — [solution](../solutions/beginner/EX029_wildcard_search.md)
<!-- /EXERCISES -->

[Next: Page Layout & Printing ➡](12_page_layout_printing.md)
