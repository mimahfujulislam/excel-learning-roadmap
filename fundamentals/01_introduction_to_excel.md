# 1. Introduction to Microsoft Excel

[⬅ Level 1 overview](README.md) · [Next: Workbooks & Worksheets ➡](02_workbooks_worksheets.md)

## What is Excel?

Microsoft Excel is a **spreadsheet** program. A spreadsheet is a large grid of boxes (called **cells**) arranged in rows and columns. You can type text and numbers into the cells, and — this is the powerful part — you can write **formulas** that calculate results from other cells. When an input changes, every result updates automatically.

Think of it as a combination of:

- a **table** (like a paper ledger) for storing information,
- a **calculator** that never forgets how a number was worked out, and
- a **reporting tool** for charts, summaries and dashboards.

## What people use Excel for

| Area | Typical tasks |
|---|---|
| Personal | Budgets, savings plans, trip planning, loan calculations |
| Sales | Order lists, revenue by region, targets vs actuals, commission |
| Finance | Expense tracking, budgets, financial statements, forecasting |
| HR | Employee lists, payroll, leave tracking, headcount dashboards |
| Operations | Inventory, reorder alerts, schedules |
| Education | Grade books, attendance, exam analysis |
| Data analysis | Cleaning data, pivot tables, charts, what-if models |

All of these appear in this repository's [exercises](../exercises/README.md) and [projects](../projects/README.md).

## Key vocabulary (you will see these words everywhere)

| Term | Meaning |
|---|---|
| **Workbook** | An Excel file (`.xlsx`). |
| **Worksheet / sheet** | One page (tab) inside a workbook. A workbook can hold many sheets. |
| **Cell** | One box in the grid, identified by its column letter and row number, e.g. `B3`. |
| **Range** | A rectangular group of cells, e.g. `A1:D10`. |
| **Formula** | An instruction that starts with `=` and calculates a value, e.g. `=B2*C2`. |
| **Function** | A built-in, named calculation used inside formulas, e.g. `SUM`, `AVERAGE`, `IF`. |
| **Ribbon** | The toolbar at the top of the window with tabs such as Home, Insert, Data. |

## Excel versions — which one do you have?

| Version | Notes for this course |
|---|---|
| **Microsoft 365** (subscription) | Recommended. Has every function used here, including XLOOKUP, FILTER, UNIQUE, LET, LAMBDA, TEXTSPLIT. Receives updates continuously. |
| **Excel 2021 / 2024** | Almost everything. Excel 2021 lacks a few 2022+ functions (TEXTSPLIT, TAKE, CHOOSECOLS — 2024 has them). |
| **Excel 2019** | No dynamic arrays (FILTER, UNIQUE, SORT, XLOOKUP). Has IFS, SWITCH, CONCAT, TEXTJOIN, MAXIFS. |
| **Excel 2016** | No IFS, SWITCH, TEXTJOIN, CONCAT, MAXIFS. Every exercise gives an alternative. |
| **Excel for the web** | Free with a Microsoft account. Supports all modern functions, but **no VBA macros**, limited Power Query/Power Pivot, and no Scenario Manager. |
| **Excel for Mac** | Very close to Windows. Power Pivot (Data Model editing) is not available; some shortcuts use `Cmd` instead of `Ctrl`. |

> 💡 To check your version: **File → Account → About Excel**.

Throughout the repository, anything that needs Microsoft 365 or a newer version is clearly marked, and an alternative for older versions is given.

## Free alternatives

Google Sheets and LibreOffice Calc can open the practice files and run most formulas from Levels 1–6. Pivot tables, charts and Power Query work differently, so for Levels 7–10 Microsoft Excel is strongly recommended.

## Your first look

1. Open Excel and choose **Blank workbook**.
2. You see a grid. Columns are labelled **A, B, C…** across the top; rows are numbered **1, 2, 3…** down the side.
3. The highlighted box (green border) is the **active cell**. Its address appears in the **Name Box** at the top left.
4. Type `Hello Excel` and press **Enter**. You've made your first entry!

## Common beginner worries

- **"I'll break something."** You can't. `Ctrl+Z` (Undo) reverses almost every action, and you'll always work on a *copy* of the practice data.
- **"I'm not good at maths."** Excel does the maths. You only need to describe *what* to calculate.
- **"There are too many buttons."** You'll use about 20 of them 90 % of the time. This course introduces them one by one.

## Practice

Start with the beginner exercises: [EX001 – create and save your first workbook](../exercises/beginner/01_interface_workbooks.md#ex001).

[Next: Workbooks & Worksheets ➡](02_workbooks_worksheets.md)
