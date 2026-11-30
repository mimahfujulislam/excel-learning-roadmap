# Setup and How to Use This Repository

[⬅ Main README](README.md)

## 1. Get the files

**Option A — Git**

```bash
git clone https://github.com/<your-username>/excel-learning-roadmap.git
cd excel-learning-roadmap
```

**Option B — ZIP**: on GitHub click **Code → Download ZIP**, then extract it to a folder such as `Documents/Excel Practice/`.

> Always extract the ZIP before opening workbooks. Files opened directly from inside a ZIP are read-only and links between files won't work.

## 2. Check your Excel version

**File → Account → About Excel.** Then read the [compatibility table](README.md#excel-version-compatibility). Microsoft 365 is recommended; Excel 2016+ works for almost everything; Excel for the web is free with a Microsoft account (no VBA).

## 3. Make a working copy of the practice data

1. Open [`datasets/excel_practice_data.xlsx`](datasets/excel_practice_data.xlsx).
2. **File → Save As** → `practice_working_copy.xlsx` (names like this are ignored by `.gitignore`).
3. Do all exercises in your working copy. If you break something, make a new copy.

The workbook contains one sheet per dataset (`Sales`, `Customers`, `Products`, `Employees`, …). Exercises refer to these sheet names and to fixed ranges such as `Sales!L2:L1001`.

## 4. Opening the CSV files correctly

Double-clicking a CSV lets Excel guess the data types, which usually works. If dates or numbers look wrong (common with non-US regional settings):

1. Open a blank workbook → **Data → From Text/CSV** → choose the file.
2. Check *File Origin* = `65001: Unicode (UTF-8)` and *Delimiter* = `Comma`.
3. Click **Transform Data** to set column types explicitly (dates are stored as `yyyy-mm-dd`), then **Close & Load**.

## 5. Regional settings: commas vs semicolons

If your Excel uses a comma as the decimal separator (e.g. Germany, France, Brazil), formulas use **semicolons** between arguments:

| In this course | In your Excel |
|---|---|
| `=IF(A2>=50,"Pass","Fail")` | `=IF(A2>=50;"Pass";"Fail")` |
| `=ROUND(B2,2)` | `=ROUND(B2;2)` |

Function names are translated in non-English Excel versions (e.g. `SUMIFS` → `SUMMEWENNS` in German). Use the [Microsoft function translator](https://support.microsoft.com/office/functions-translator-add-in-for-excel) add-in or switch the Office display language to English.

## 6. How to use the lessons, exercises and solutions

```text
Read the lesson ──► do the exercises (exercises/…) ──► check the solution (solutions/…)
       ▲                                                          │
       └──────────── review the lesson if your answer differs ◄───┘
```

- Lessons end with a **Practice** section linking to the exercises.
- Each exercise links to its **own solution file** and to the lesson.
- Each level has a **solutions workbook** with an *Answers* sheet: column C shows the formula to type, columns D–H calculate the answer live. See [solutions/README.md](solutions/README.md).

## 7. Projects

Open a project's README first, build it yourself, then compare with the finished workbook in the same folder. Every workbook starts with a **Start Here** sheet. Yellow cells with blue text are inputs. See [projects/README.md](projects/README.md).

## 8. Macros (Level 10, VBA lesson)

1. Save a copy of the practice workbook as **Excel Macro-Enabled Workbook (*.xlsm)**.
2. Press `Alt+F11` → right-click *VBAProject* → **Import File…** → [`advanced-excel/vba/Module1.bas`](advanced-excel/vba/Module1.bas).
3. Run macros with `Alt+F8`. If Excel blocks macros: File → Options → Trust Center → Trust Center Settings → Macro Settings → *Disable VBA macros with notification*, then click **Enable Content** on the yellow bar. Only enable macros in files you trust.
4. Files downloaded from the internet may be blocked entirely: right-click the file in Windows Explorer → **Properties** → tick **Unblock**.

## 9. Power Query and Power Pivot

- Power Query: **Data → Get Data** (Excel 2016+, Microsoft 365 for Mac).
- Power Pivot: Windows only. Enable via File → Options → Add-ins → *Manage: COM Add-ins* → **Go** → tick *Microsoft Power Pivot for Excel*.

## 10. Viewing the Markdown files offline

GitHub renders everything. Offline, use VS Code (`Ctrl+Shift+V` for preview), Obsidian, Typora, or any Markdown browser extension. All links between files are relative and work offline.

## Troubleshooting

| Problem | Fix |
|---|---|
| `#NAME?` in a formula from the course | The function needs a newer version (see the exercise's version note), or your locale needs `;` |
| Dates show as numbers (45658) | Format the cells as Date (`Ctrl+1` → Date) |
| Numbers left-aligned and not summing | Stored as text → [convert them](formulas-and-functions/text-functions/04_text_value_conversion.md#fixing-numbers-stored-as-text-in-bulk) |
| Workbook opens in *Protected View* | Click **Enable Editing** |
| Charts look different in Excel for the web | Some chart types/features are display-only on the web |
| A dynamic-array formula shows `#SPILL!` | Clear the cells where the result needs to spill |
