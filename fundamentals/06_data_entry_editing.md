# 6. Data Entry and Editing

[⬅ Previous: Creating & Saving](05_creating_opening_saving.md) · [Level 1 overview](README.md) · [Next: Selecting, Copy & Paste ➡](07_selecting_copy_paste.md)

## The three kinds of data

| Type | Examples | Default alignment | Notes |
|---|---|---|---|
| **Text** | `North`, `SO-10001`, `(312) 555-0199` | Left | Anything Excel can't read as a number |
| **Numbers** | `24.99`, `-150`, `15%`, `$1,200` | Right | Typing `15%` stores 0.15 |
| **Dates & times** | `31-Dec-2025`, `2025-12-31`, `14:30` | Right | Stored as numbers (see below) |

> 💡 **Alignment is a quick health check.** If a column of "numbers" is left-aligned, they were probably stored as text and won't calculate. Level 4 ([VALUE](../formulas-and-functions/text-functions/04_text_value_conversion.md)) and Level 7 ([data cleaning](../data-analysis/04_data_cleaning.md)) show how to fix that.

### How Excel stores dates

A date is a **serial number**: the count of days since 1-Jan-1900. `1-Jan-2025` is stored as `45658`. The display is just formatting. Because dates are numbers you can subtract them (`=C2-B2` → days between) and add days (`=B2+30`). Times are fractions of a day: `12:00` = 0.5.

Type dates in an unambiguous way — `2025-12-31` or `31-Dec-2025` — to avoid confusion between US (month/day) and European (day/month) settings.

## Entering data efficiently

| Key | Effect |
|---|---|
| `Enter` | Confirm and move **down** |
| `Tab` | Confirm and move **right** (after a row of Tabs, Enter returns to the first column) |
| `Esc` | Cancel the entry |
| `Alt+Enter` | New line **inside** a cell |
| `Ctrl+Enter` | Put the same entry into **all selected cells** |
| `Ctrl+;` / `Ctrl+Shift+;` | Insert today's date / the current time (static) |
| `Ctrl+D` / `Ctrl+R` | Fill down / fill right from the cell above/left |

**AutoComplete:** when you start typing a value that already exists in the column, Excel suggests it — press Enter to accept.

## Editing

- **Replace the content:** select the cell and type.
- **Edit part of the content:** double-click the cell, press `F2`, or click in the formula bar.
- **Undo / Redo:** `Ctrl+Z` / `Ctrl+Y` (up to 100 steps).
- **Delete content:** `Delete` key — removes the value but **keeps the formatting**.
- **Clear options** (Home → Editing → Clear): *Clear All*, *Clear Formats*, *Clear Contents*, *Clear Comments and Notes*, *Clear Hyperlinks*.

## Step-by-step: a small product list

1. Click **A1**, type `Product` → Tab → `Price` → Tab → `Stock` → Enter.
2. Enter three rows of data (see [EX007](../exercises/beginner/02_data_entry_selection.md#ex007)).
3. Notice the alignment of text vs numbers.
4. Edit one price with `F2`.

## Numbers that should stay text

Product codes like `00123` or phone numbers lose leading zeros because Excel treats them as numbers. Either format the column as **Text** *before* typing (Home → Number Format → Text) or start the entry with an apostrophe: `'00123`. The apostrophe is not displayed.

## Common mistakes

- **Typing units into numbers** (`25 kg`, `$1,200 USD`): Excel stores text. Put the unit in the header instead: `Weight (kg)`.
- **Leaving spaces before or after values** (`"North "`): lookups and COUNTIF will treat them as different values.
- **Merging cells inside data tables:** it breaks sorting, filtering and pivot tables. Use *Center Across Selection* (Format Cells → Alignment) for titles instead.
- **Several values in one cell** (`Chicago, IL`): one fact per cell makes analysis possible.

## Good data-entry habits (the "tidy data" rules)

1. One header row with unique, clear column names.
2. One record per row, one field per column.
3. No blank rows or columns inside the table.
4. Consistent spelling and formats in each column.

Every dataset in [datasets/](../datasets/README.md) follows these rules — except `MessyContacts`, which breaks them on purpose so you can practise cleaning.

## Practice

<!-- EXERCISES:b2 -->
Exercises for this topic — [Data Entry, Editing, Selecting & Paste Special](../exercises/beginner/02_data_entry_selection.md) (6 exercises):

- [EX007 · Enter a small product price list](../exercises/beginner/02_data_entry_selection.md#ex007) ⭐ — [solution](../solutions/beginner/EX007_enter_a_small_product_price_list.md)
- [EX008 · Undo, redo and clear content vs. clear all](../exercises/beginner/02_data_entry_selection.md#ex008) ⭐ — [solution](../solutions/beginner/EX008_undo_redo_and_clear_content_vs_clear_all.md)
- [EX009 · Select non-adjacent columns](../exercises/beginner/02_data_entry_selection.md#ex009) ⭐ — [solution](../solutions/beginner/EX009_select_non_adjacent_columns.md)
- [EX010 · Paste Special – Values only](../exercises/beginner/02_data_entry_selection.md#ex010) ⭐⭐ — [solution](../solutions/beginner/EX010_paste_special_values_only.md)
- [EX011 · Paste Special – Multiply to apply a price increase](../exercises/beginner/02_data_entry_selection.md#ex011) ⭐⭐ — [solution](../solutions/beginner/EX011_paste_special_multiply_to_apply_a_price_incre.md)
- [EX012 · Transpose a table](../exercises/beginner/02_data_entry_selection.md#ex012) ⭐⭐ — [solution](../solutions/beginner/EX012_transpose_a_table.md)
<!-- /EXERCISES -->

[Next: Selecting, Copy & Paste ➡](07_selecting_copy_paste.md)
