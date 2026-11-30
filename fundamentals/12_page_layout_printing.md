# 12. Basic Page Layout and Printing

[⬅ Previous: Find & Freeze](11_find_replace_freeze_panes.md) · [Level 1 overview](README.md) · [Next level: Basic Formulas ➡](../formulas-and-functions/basic-functions/README.md)

Spreadsheets are built for screens, so printing (or exporting to PDF) needs a little preparation.

## Views

| View (View tab or status-bar icons) | Use |
|---|---|
| Normal | Everyday work |
| **Page Layout** | See pages, margins, headers and footers while editing |
| **Page Break Preview** | Blue lines show the print area and page breaks — drag them to adjust |

## Page Layout tab essentials

| Setting | Where | Typical choice |
|---|---|---|
| Orientation | Page Layout → Orientation | **Landscape** for wide tables |
| Margins | Page Layout → Margins | Normal / Narrow / Custom |
| Paper size | Page Layout → Size | A4 / Letter |
| **Scale to Fit** | Page Layout → Width / Height | Width = **1 page**, Height = Automatic |
| **Print Area** | Page Layout → Print Area → Set Print Area | Print only a selected range |
| Breaks | Page Layout → Breaks → Insert Page Break | Start a new page above/left of the active cell |
| **Print Titles** | Page Layout → Print Titles → *Rows to repeat at top* = `$1:$1` | Headers on every page |
| Gridlines / Headings | Page Layout → Sheet Options → Print | Usually off for reports |

## Headers and footers

Insert → Header & Footer, or Page Setup → Header/Footer tab. Codes such as `&P` (page number), `&N` (number of pages), `&D` (date), `&F` (file name), `&A` (sheet name). A common footer: `Page &P of &N`.

## Printing and PDF

1. `Ctrl+P` opens **Print Preview** — always check it before printing.
2. Choose printer, copies, *Print Active Sheets / Entire Workbook / Selection*.
3. To save a PDF: File → **Export → Create PDF/XPS**, or choose *Microsoft Print to PDF* as the printer.

## Step-by-step: print the Employees list professionally

1. Page Layout → Orientation → **Landscape**; Margins → **Narrow**.
2. Width → **1 page**, Height → Automatic.
3. Print Titles → Rows to repeat at top `$1:$1`.
4. Footer `Page &P of &N`, header `Employee List`.
5. `Ctrl+P` and check each page.

The finished setup is in sheet **EX-Print** of [`beginner_solutions_workbook.xlsx`](../solutions/beginner/beginner_solutions_workbook.xlsx) — open it and press `Ctrl+P`.

## Common mistakes

- **Tiny unreadable print** — fitting 14 columns and 1,000 rows onto *one page* (Width 1 **and** Height 1). Fit to width only.
- **Last column on a separate page** — use landscape, narrower columns, or Width = 1 page.
- **Printing hidden helper columns** — hidden columns are not printed, but columns outside the print area also aren't. Check Page Break Preview.

## Practice

<!-- EXERCISES:b6 -->
Exercises for this topic — [Page Layout & Printing](../exercises/beginner/06_page_layout_printing.md) (3 exercises):

- [EX030 · Prepare the Employees sheet for printing](../exercises/beginner/06_page_layout_printing.md#ex030) ⭐ — [solution](../solutions/beginner/EX030_prepare_the_employees_sheet_for_printing.md)
- [EX031 · Repeat header rows on every printed page](../exercises/beginner/06_page_layout_printing.md#ex031) ⭐⭐ — [solution](../solutions/beginner/EX031_repeat_header_rows_on_every_printed_page.md)
- [EX032 · Set a print area and page break](../exercises/beginner/06_page_layout_printing.md#ex032) ⭐⭐ — [solution](../solutions/beginner/EX032_set_a_print_area_and_page_break.md)
<!-- /EXERCISES -->

🎉 **Level 1 complete!** Continue with [Level 2 – Basic Formulas and Functions](../formulas-and-functions/basic-functions/README.md).
