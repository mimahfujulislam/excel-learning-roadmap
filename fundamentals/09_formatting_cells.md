# 9. Formatting Cells — Font, Alignment, Borders, Colours, Numbers, Dates and Times

[⬅ Previous: AutoFill & Flash Fill](08_autofill_flash_fill.md) · [Level 1 overview](README.md) · [Next: Managing Rows & Columns ➡](10_rows_columns_management.md)

> **The golden rule of formatting:** formatting changes how a value **looks**, never the value itself. A cell showing `$1,250` still contains `1250`; a cell showing `10%` contains `0.1`.

The **Format Cells** dialog (`Ctrl+1`) contains every option: Number, Alignment, Font, Border, Fill, Protection.

## Font

Home → Font group: font name, size, **Bold** (`Ctrl+B`), *Italic* (`Ctrl+I`), Underline (`Ctrl+U`), font colour. Use one or two fonts per workbook (e.g. Calibri/Aptos or Arial) and bold for headers and totals.

## Alignment

| Option | Use |
|---|---|
| Left / Center / Right | Text left, numbers right, short codes or headers centred |
| Top / Middle / Bottom | Vertical position in tall rows |
| **Wrap Text** | Long text breaks onto several lines inside the cell |
| Orientation | Rotated headers for narrow columns |
| Indent | Show hierarchy (sub-items) |
| **Merge & Center** | Combines cells — fine for a report title, **avoid inside data tables** |
| Center Across Selection (`Ctrl+1` → Alignment → Horizontal) | Looks like merge but doesn't break sorting/selecting |

## Borders and fill colours

- Home → **Borders ▾**: All Borders, Outside Borders, Thick Bottom Border, More Borders….
- Home → **Fill Color** (paint bucket).
- Tip: light grey borders and one accent colour for headers look professional. Banded rows (alternating light fill) improve readability — Excel Tables ([Level 7](../data-analysis/03_excel_tables.md)) do this automatically.

## Number formats

| Format | Displays `1234.5` as | Shortcut |
|---|---|---|
| General | 1234.5 | `Ctrl+Shift+~` |
| Number (2 dp, separator) | 1,234.50 | `Ctrl+Shift+!` |
| Currency | $1,234.50 | `Ctrl+Shift+$` |
| Accounting | $ 1,234.50 (symbol aligned left) | |
| Percentage (`0.15`) | 15% | `Ctrl+Shift+%` |
| Scientific | 1.23E+03 | |
| Text | treats the entry as text | |

**Increase/Decrease Decimal** buttons change only the display.

### Custom number formats

`Ctrl+1` → Number → **Custom**. A format can have up to four sections: `positive;negative;zero;text`.

| Code | Meaning | Example format → result for 23500 |
|---|---|---|
| `0` | Digit, shows zeros | `00000` → 23500 |
| `#` | Digit, hides extra zeros | `#,##0` → 23,500 |
| `,` after digits | Divide by 1,000 | `#,##0.0,"K"` → 23.5K |
| `"text"` | Literal text | `0" units"` → 23500 units |
| `[Red]` `[Blue]` | Colour | `#,##0;[Red]-#,##0` → negatives red |
| `[>=100000]` | Condition | `[Blue][>=100000]$#,##0;$#,##0` |
| `;;;` | Hide the value | |

## Date and time formats

| Code | Result for 1-Jan-2025 13:05 |
|---|---|
| `d-mmm-yy` | 1-Jan-25 |
| `dd/mm/yyyy` | 01/01/2025 |
| `mm/dd/yyyy` | 01/01/2025 |
| `ddd, dd-mmm-yyyy` | Wed, 01-Jan-2025 |
| `dddd` | Wednesday |
| `mmmm yyyy` | January 2025 |
| `yyyy-mm-dd` | 2025-01-01 (ISO, sorts correctly as text) |
| `hh:mm` | 13:05 |
| `h:mm AM/PM` | 1:05 PM |
| `[h]:mm` | Total hours above 24 (e.g. 37:30 for a timesheet) |

`m` means month, except directly after `h` or before `s`, where it means minutes.

## Cell styles and Format Painter

- **Cell Styles** (Home → Styles): ready-made styles such as *Heading 1*, *Total*, *Good/Bad/Neutral*, *Input*, *Calculation*.
- **Format Painter** (paintbrush): copies formatting from one cell to others. Single-click = one use; **double-click = keep painting** until `Esc`.

## Step-by-step: make the Sales header look professional

1. Select row 1 → **Bold**, white font, dark-blue fill.
2. Center + Wrap Text; add a thick bottom border.
3. Format `UnitPrice` and `Revenue` as Currency, `Discount` as Percent, dates with `dd-mmm-yyyy`.
4. Compare with sheet **EX-Formatting** in [`beginner_solutions_workbook.xlsx`](../solutions/beginner/beginner_solutions_workbook.xlsx).

## Common mistakes

- **"Rounding" with the Decrease Decimal button** — the hidden decimals still count in totals. Use the [ROUND function](../formulas-and-functions/basic-functions/03_rounding_and_math.md) if you need truly rounded values.
- **Typing `15` in a percentage-formatted cell expecting 15 %** — Excel usually handles it, but `=15%` or `0.15` is unambiguous.
- **`#####` in a cell** — the column is too narrow to show the number/date; widen it.
- **Too many colours** — use colour to highlight meaning, not decoration.

## Practice

<!-- EXERCISES:b4 -->
Exercises for this topic — [Formatting Cells, Numbers & Dates](../exercises/beginner/04_formatting.md) (6 exercises):

- [EX017 · Format a header row professionally](../exercises/beginner/04_formatting.md#ex017) ⭐ — [solution](../solutions/beginner/EX017_format_a_header_row_professionally.md)
- [EX018 · Currency and percentage formats](../exercises/beginner/04_formatting.md#ex018) ⭐ — [solution](../solutions/beginner/EX018_currency_and_percentage_formats.md)
- [EX019 · Custom date formats](../exercises/beginner/04_formatting.md#ex019) ⭐⭐ — [solution](../solutions/beginner/EX019_custom_date_formats.md)
- [EX020 · Format numbers in thousands (K)](../exercises/beginner/04_formatting.md#ex020) ⭐⭐ — [solution](../solutions/beginner/EX020_format_numbers_in_thousands_k.md)
- [EX021 · Apply a cell style and Format Painter](../exercises/beginner/04_formatting.md#ex021) ⭐ — [solution](../solutions/beginner/EX021_apply_a_cell_style_and_format_painter.md)
- [EX022 · Format salaries with conditional colours using custom formats](../exercises/beginner/04_formatting.md#ex022) ⭐⭐⭐ — [solution](../solutions/beginner/EX022_format_salaries_with_conditional_colours_usin.md)
<!-- /EXERCISES -->

[Next: Managing Rows & Columns ➡](10_rows_columns_management.md)
