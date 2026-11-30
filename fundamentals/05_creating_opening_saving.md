# 5. Creating, Opening and Saving Workbooks

[⬅ Previous: Rows, Columns & Cells](04_rows_columns_cells_references.md) · [Level 1 overview](README.md) · [Next: Data Entry ➡](06_data_entry_editing.md)

## Creating a workbook

- **Blank:** File → New → **Blank workbook**, or `Ctrl+N`.
- **From a template:** File → New → search e.g. *budget*, *invoice*, *calendar*. Templates are pre-built workbooks you can adapt.

## Opening files

- File → **Open** (`Ctrl+O`) → Browse, or pick from *Recent*.
- Double-click a file in File Explorer / Finder.
- **CSV files** open directly, but Excel guesses the data types. For full control use **Data → From Text/CSV** (Power Query, [Level 10](../advanced-excel/04_power_query.md)).
- Files from the internet open in **Protected View** (yellow bar). Click **Enable Editing** only if you trust the source.

## Saving

| Action | How |
|---|---|
| Save | `Ctrl+S` |
| Save As (new name/location/format) | `F12` or File → Save As |
| AutoSave | Toggle at the top-left — available for files stored in OneDrive/SharePoint |

### File formats you should know

| Extension | What it is | When to use |
|---|---|---|
| `.xlsx` | Standard workbook | Default for almost everything |
| `.xlsm` | Macro-enabled workbook | Files that contain VBA macros ([Level 10](../advanced-excel/08_vba_macros.md)) |
| `.xlsb` | Binary workbook | Very large files (faster, smaller) |
| `.xltx` | Template | Reusable starting points |
| `.csv` | Comma-separated text | Exchanging data with other systems. **Only one sheet, no formatting, no formulas.** |
| `.pdf` | Print-ready document | Sharing a read-only report |
| `.xls` | Old format (Excel 97–2003) | Avoid — limited to 65,536 rows |

## Step-by-step: save a working copy of the practice data

1. Open [`datasets/excel_practice_data.xlsx`](../datasets/excel_practice_data.xlsx).
2. Press `F12` (Save As).
3. Choose your `Excel Practice` folder, name it `practice_working_copy.xlsx`, click **Save**.
4. Now you can experiment freely — the original stays untouched.

## Recovering unsaved work

File → Info → **Manage Workbook → Recover Unsaved Workbooks**. Set AutoRecover frequency under File → Options → Save (e.g. every 5 minutes).

## Common mistakes

- **Saving a multi-sheet workbook as CSV**: Excel warns that only the active sheet is kept — read the warning!
- **Saving macros in `.xlsx`**: the macros are removed. Use `.xlsm`.
- **Working directly in an email attachment**: changes are saved to a temporary folder. Save to a real location first.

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

[Next: Data Entry ➡](06_data_entry_editing.md)
