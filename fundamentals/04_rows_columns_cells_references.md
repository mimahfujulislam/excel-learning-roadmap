# 4. Rows, Columns, Cells and Cell References

[⬅ Previous: Interface](03_excel_interface_ribbon.md) · [Level 1 overview](README.md) · [Next: Creating, Opening & Saving ➡](05_creating_opening_saving.md)

## Concept

- A **column** runs vertically and has a **letter**: A, B, … Z, AA, AB … XFD.
- A **row** runs horizontally and has a **number**: 1 … 1,048,576.
- A **cell** is where a column and a row meet. Its **address** (or *cell reference*) is the column letter followed by the row number: `C7` = column C, row 7.

## Writing references

| Reference | Meaning | Example in the Sales sheet |
|---|---|---|
| `B2` | One cell | The first order date |
| `A1:N1` | A range from A1 to N1 (one row) | All headers |
| `L2:L1001` | A range in one column | Every Revenue value |
| `A1:N1001` | A block | The whole Sales table |
| `L:L` | The entire column L | |
| `2:2` | The entire row 2 | |
| `A2:A10,C2:C10` | Two separate ranges (comma = *union*) | |
| `Products!B2` | Cell B2 on another sheet | First product name |

The colon `:` means "from … to". The first cell is the top-left corner, the second is the bottom-right corner.

## Navigating like a pro

| Action | Keys |
|---|---|
| Move one cell | Arrow keys, `Tab` (right), `Enter` (down) |
| Jump to the last filled cell in a direction | `Ctrl+Arrow` |
| Go to cell A1 | `Ctrl+Home` |
| Go to the bottom-right of the used range | `Ctrl+End` |
| Go to any address | Type it in the **Name Box**, or `F5` / `Ctrl+G` |
| Page down / up | `Page Down` / `Page Up` |

### Example on the Sales sheet

1. Open the `Sales` sheet and press `Ctrl+Home` — you are in A1 (`OrderID`).
2. Press `Ctrl+↓` — you land in **A1001**. The table has 1,000 orders plus a header row.
3. Press `Ctrl+→` from A1 — you land in **N1** (`OrderStatus`), the last column.

## Relative vs. absolute references — a preview

When you copy a formula, Excel adjusts the cell references automatically (*relative* references). Adding `$` signs locks them (*absolute* references, e.g. `$L$2`). This is explained fully in [Level 2 – Understanding formulas](../formulas-and-functions/basic-functions/01_understanding_formulas.md#relative-absolute-and-mixed-references). For now remember: **a reference is a pointer to a cell, not a copy of its value.**

## Common mistakes

- **Writing the row first** (`7C`). Excel always expects column then row: `C7`.
- **Confusing the letter O with zero or I with 1** in hand-typed addresses.
- **Forgetting the sheet name** when referring to another sheet: `=B2` means *B2 on this sheet*.

## Real-world use

Every formula, chart and pivot table you'll ever build is defined by references to cells and ranges. Being fluent with addresses and navigation makes everything else faster.

## Practice

<!-- EXERCISES:b1 -->
Exercises for this topic — [Excel Interface, Workbooks & Worksheets](../exercises/beginner/01_interface_workbooks.md) (6 exercises):

- [EX001 · Create and save your first workbook](../exercises/beginner/01_interface_workbooks.md#ex001) ⭐ — [solution](../solutions/beginner/EX001_create_and_save_your_first_workbook.md)
- [EX002 · Rename, add and colour worksheets](../exercises/beginner/01_interface_workbooks.md#ex002) ⭐ — [solution](../solutions/beginner/EX002_rename_add_and_colour_worksheets.md)
- [EX003 · Navigate a large dataset with the keyboard](../exercises/beginner/01_interface_workbooks.md#ex003) ⭐ — [solution](../solutions/beginner/EX003_navigate_a_large_dataset_with_the_keyboard.md)
- [EX004 · Identify cell addresses and ranges](../exercises/beginner/01_interface_workbooks.md#ex004) ⭐ — [solution](../solutions/beginner/EX004_identify_cell_addresses_and_ranges.md)
- [EX005 · Use the Name Box to jump and select](../exercises/beginner/01_interface_workbooks.md#ex005) ⭐ — [solution](../solutions/beginner/EX005_use_the_name_box_to_jump_and_select.md)
- [EX006 · Read quick statistics from the status bar](../exercises/beginner/01_interface_workbooks.md#ex006) ⭐ — [solution](../solutions/beginner/EX006_read_quick_statistics_from_the_status_bar.md)
<!-- /EXERCISES -->

[Next: Creating, Opening & Saving ➡](05_creating_opening_saving.md)
