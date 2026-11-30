# 2. Understanding Workbooks and Worksheets

[⬅ Previous: Introduction](01_introduction_to_excel.md) · [Level 1 overview](README.md) · [Next: Interface & Ribbon ➡](03_excel_interface_ribbon.md)

## Concept

A **workbook** is the file. A **worksheet** is a single grid inside it. A workbook is like a binder; worksheets are the pages. Our practice file [`excel_practice_data.xlsx`](../datasets/excel_practice_data.xlsx) is one workbook with 17 worksheets: `Sales`, `Customers`, `Products`, `Employees`, …

Each worksheet has **1,048,576 rows** and **16,384 columns** (A to XFD) — far more than you'll ever need.

## Working with sheet tabs

The sheet tabs sit at the bottom-left of the window.

| Task | How |
|---|---|
| Add a sheet | Click **+** next to the tabs, or `Shift+F11` |
| Rename | Double-click the tab, type, press Enter |
| Colour a tab | Right-click → **Tab Color** |
| Move | Drag the tab left/right |
| Copy | Hold `Ctrl` while dragging, or right-click → **Move or Copy** → tick *Create a copy* |
| Delete | Right-click → **Delete** (cannot be undone!) |
| Next / previous sheet | `Ctrl+Page Down` / `Ctrl+Page Up` |
| Hide / unhide | Right-click → **Hide** / **Unhide…** |
| Select several sheets | `Ctrl`+click tabs (grouped sheets: whatever you type goes into all of them — remember to ungroup!) |

## Step-by-step: organise a budget workbook

1. Create a blank workbook.
2. Rename `Sheet1` to `January`.
3. Add two sheets and rename them `February` and `March`.
4. Colour the tabs (e.g. blue, green, orange).
5. Right-click `January` → Move or Copy → *(move to end)* → tick **Create a copy** → OK. A sheet `January (2)` appears; rename it `Template`.

## Referring to other sheets in formulas

You'll learn formulas in Level 2, but notice now that a formula can read a cell from another sheet:

```excel
=Products!B2
='Sales 2025'!L2        ← quotes are needed when the sheet name has spaces
```

## Common mistakes

- **Typing into grouped sheets by accident.** If the title bar says *[Group]*, right-click a tab → **Ungroup Sheets**.
- **Deleting a sheet that other formulas use.** Those formulas turn into `#REF!` errors.
- **Long sheet names with spaces.** Short names without spaces (`Sales`, `Summary`) make formulas easier to read.

## Real-world use

- One sheet per month or per region, plus a `Summary` sheet that adds them up.
- Raw data on one sheet, calculations on another, a dashboard on a third — the structure used by every [project](../projects/README.md) in this repository.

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

[Next: Interface & Ribbon ➡](03_excel_interface_ribbon.md)
