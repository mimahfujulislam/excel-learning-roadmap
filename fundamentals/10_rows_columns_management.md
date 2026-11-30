# 10. Managing Rows and Columns — Width, Height, Insert, Delete, Hide, Unhide

[⬅ Previous: Formatting](09_formatting_cells.md) · [Level 1 overview](README.md) · [Next: Find & Replace and Freeze Panes ➡](11_find_replace_freeze_panes.md)

## Column width and row height

| Task | How |
|---|---|
| Resize by hand | Drag the border between column letters / row numbers |
| **AutoFit** to content | Double-click the border (select several columns first to fit them all) |
| AutoFit from the Ribbon | Home → Cells → **Format → AutoFit Column Width / Row Height** |
| Exact size | Right-click header → **Column Width…** (characters) / **Row Height…** (points) |
| Same width for many columns | Select them, then set the width once |
| Default width | Home → Format → Default Width |

## Inserting and deleting

| Task | Mouse | Keyboard |
|---|---|---|
| Insert column(s) | Right-click column header → **Insert** | `Ctrl+Shift++` with columns selected |
| Insert row(s) | Right-click row header → **Insert** | `Ctrl+Shift++` with rows selected |
| Delete | Right-click header → **Delete** | `Ctrl+-` |
| Insert cells only (shift down/right) | Right-click a cell → Insert… | |

New columns are inserted to the **left** of the selected column; new rows **above** the selected row. Select **three** rows to insert three rows at once.

Formulas adjust automatically: if `=SUM(L2:L1001)` exists and you insert a row inside the range, it becomes `=SUM(L2:L1002)`. Deleting a cell that a formula needs turns that formula into `#REF!`.

## Hiding and unhiding

- **Hide:** select columns/rows → right-click → **Hide** (`Ctrl+0` for columns, `Ctrl+9` for rows).
- **Unhide:** select the columns/rows on **both sides** of the hidden ones → right-click → **Unhide**.
- A double line between headers (e.g. between G and I) shows that something is hidden.
- Unhide column A: type `A1` in the Name Box → Home → Format → Hide & Unhide → Unhide Columns.

> ⚠️ Hiding is **not** protection. Anyone can unhide. To hide sensitive data from others, remove it, or use Review → Protect Sheet (and even that is not encryption).

## Grouping as an alternative to hiding

Data → **Group** (`Shift+Alt+→`) adds a +/− button to collapse columns/rows. Readers can see that something is collapsed and expand it themselves. See [Named ranges & grouping](../data-analysis/05_named_ranges_grouping.md).

## Common mistakes

- **Deleting a row instead of clearing it** — deleting shifts everything up; clearing (`Delete` key) leaves an empty row.
- **Inserting a column inside a lookup table** — old VLOOKUPs with a fixed column number may now return the wrong column (XLOOKUP and INDEX/MATCH don't have this problem, see [Level 6](../formulas-and-functions/lookup-functions/README.md)).
- **Can't insert a column** — Excel says it would push data off the sheet: something exists in the very last column (XFD). Delete those columns or press `Ctrl+End` to find stray content.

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

[Next: Find & Replace and Freeze Panes ➡](11_find_replace_freeze_panes.md)
