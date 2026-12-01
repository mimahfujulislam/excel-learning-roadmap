# Solutions

[⬅ Main README](../README.md) · [Exercises](../exercises/README.md)

> **Try first, then check.** You learn far more from struggling with an exercise for ten minutes than from reading its answer. Open a solution only after you have a result of your own, or when you are truly stuck.

## How solutions are organised

```text
solutions/
├── beginner/      EX001–EX032  (Level 1)        + beginner_solutions_workbook.xlsx
├── basic/         EX033–EX069  (Level 2)        + basic_solutions_workbook.xlsx
├── intermediate/  EX070–EX180  (Levels 3–6)     + intermediate_solutions_workbook.xlsx
└── advanced/      EX181–EX246  (Levels 7–10)    + advanced_solutions_workbook.xlsx
```

| Level | Index | Verified workbook |
|---|---|---|
| Beginner | [beginner/README.md](beginner/README.md) | [beginner_solutions_workbook.xlsx](beginner/beginner_solutions_workbook.xlsx) |
| Basic | [basic/README.md](basic/README.md) | [basic_solutions_workbook.xlsx](basic/basic_solutions_workbook.xlsx) |
| Intermediate | [intermediate/README.md](intermediate/README.md) | [intermediate_solutions_workbook.xlsx](intermediate/intermediate_solutions_workbook.xlsx) |
| Advanced | [advanced/README.md](advanced/README.md) | [advanced_solutions_workbook.xlsx](advanced/advanced_solutions_workbook.xlsx) |

### 1. One solution file per exercise

Every exercise has its own Markdown file named `EXnnn_short_title.md`, for example [`intermediate/EX088_revenue_of_the_east_region.md`](intermediate/EX088_revenue_of_the_east_region.md). You can reach it in three ways:

- the **➡️ Solution** link under the exercise,
- the level index (e.g. [intermediate/README.md](intermediate/README.md)),
- the full list in [exercises/README.md](../exercises/README.md).

Each solution file contains:

| Section | What you find |
|---|---|
| **Formula** | the exact formula to type (for row-by-row formulas: the version for row 2, to be copied down) |
| **Step-by-step** | click-by-click instructions for interface tasks (formatting, filters, pivots, charts…) |
| **How it works & expected result** | the logic explained piece by piece, and the **verified result** |
| **Alternative / older Excel versions** | what to use if your Excel lacks the function |
| **Common mistake** | the error most learners make |
| **Check it yourself** | where to find the live answer in the level workbook, and the checking formula |

### 2. The verified solutions workbooks

Each level has one workbook that contains **all datasets** plus:

- a **README** sheet explaining the workbook,
- an **Answers** sheet: one row per exercise. Column C shows *the formula you type*; columns D–H contain *live checking formulas* that calculate the expected results,
- **EX-…** sheets with finished examples for interface exercises: formatted tables, frozen panes and print setup (beginner); conditional formatting and data validation (intermediate); charts, an Excel Table and what-if models (advanced).

Because the data is included, everything recalculates: change a value on the `Sales` sheet and watch the answers change.

## How to open and use the Excel files

1. Download or clone the repository (see [SETUP.md](../SETUP.md)) and **extract** the ZIP before opening files.
2. Open the workbook in Excel. If you see *Protected View*, click **Enable Editing** so formulas recalculate.
3. Go to the **Answers** sheet. Use `Ctrl+F` to find an exercise ID (e.g. `EX160`).
4. Click a result cell (column D–H) and look at the **formula bar** to see the checking formula. Use **Formulas → Evaluate Formula** to watch it calculate step by step.
5. Press `` Ctrl+` `` to show all formulas at once.

## How to understand the formulas

- Read formulas **from the inside out**: the innermost function is calculated first.
- Select part of a formula in the formula bar and press **F9** to see its value (press **Esc** afterwards so the formula isn't changed).
- Row-by-row exercises are verified on the first data rows (usually rows 2–4, sometimes chosen rows that show different outcomes). Results for those rows appear as *Row 2, Row 3…* in the solution.
- Checking formulas in the workbook sometimes differ from the formula you type, for good reasons:
  - they include the **sheet name** (`Sales!L2`) because the Answers sheet is separate from the data,
  - Microsoft 365-only functions (XLOOKUP, FILTER, UNIQUE, LET, LAMBDA, TEXTSPLIT…) are checked with an **equivalent classic formula**, so the workbook gives the same answers in every Excel version,
  - for interface tasks (pivot tables, filters, charts) the checking formula calculates the number you should **see** in Excel (e.g. a SUMIFS equal to a pivot cell).
- Formulas such as `TODAY()` change every day. Exercises that use dates calculate *as of 31-Dec-2025* (`DATE(2025,12,31)`) so the answers are reproducible.

## How to compare your answer with the solution

1. Calculate your answer in your **working copy** of [`excel_practice_data.xlsx`](../datasets/excel_practice_data.xlsx).
2. Compare it with the **verified result** in the solution file. Watch the formatting: `0.255` is the same as `25.5%`.
3. Results match but your formula differs? Great, there is often more than one correct method. Read the solution's explanation to learn the other approach.
4. Results differ? Check these common causes:
   - wrong range size (e.g. `L2:L100` instead of `L2:L1001`)
   - missing `$` signs when copying formulas
   - text with extra spaces, or numbers stored as text
   - approximate instead of exact match in lookups (`FALSE` / `0` missing)
   - an active filter, or values hidden by formatting (e.g. decimals not shown)
5. Still stuck? Open the level workbook, find the row in **Answers**, and use **Evaluate Formula** on the checking formula.

## Found a problem?

If a solution looks wrong, please open an issue or a pull request — see [CONTRIBUTING.md](../CONTRIBUTING.md).
