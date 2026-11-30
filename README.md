# 📊 Complete Microsoft Excel Learning Roadmap

**From absolute beginner to advanced professional — a self-study course with lessons, realistic datasets, 246 practice exercises with verified solutions, and 10 end-to-end projects.**

![Levels](https://img.shields.io/badge/levels-11-1F4E78) ![Exercises](https://img.shields.io/badge/exercises-246-2E75B6) ![Projects](https://img.shields.io/badge/projects-10-5B9BD5) ![Excel](https://img.shields.io/badge/Excel-2016%20%E2%86%92%20Microsoft%20365-217346) ![License](https://img.shields.io/badge/license-MIT%20%2B%20CC%20BY%204.0-lightgrey)

---

## Contents

- [About this repository](#about-this-repository)
- [Who should use it](#who-should-use-it)
- [Learning objectives](#learning-objectives)
- [The learning roadmap](#the-learning-roadmap)
- [Repository navigation](#repository-navigation)
- [Datasets](#datasets)
- [Practice exercises](#practice-exercises)
- [Projects](#projects)
- [Installation and setup](#installation-and-setup)
- [Recommended learning sequence](#recommended-learning-sequence)
- [Software requirements](#software-requirements)
- [Excel version compatibility](#excel-version-compatibility)
- [Contributing](#contributing)
- [License](#license)

---

## About this repository

This repository is a complete, free Excel course you can follow on your own, without an instructor. Every concept is explained in plain language, with syntax, worked examples on real-looking business data, step-by-step demonstrations, common mistakes and real-world uses.

What makes it different:

- **One consistent fictional company.** All lessons, exercises and projects use the same [datasets](datasets/README.md): a retailer with sales orders, customers, products, employees, payroll, expenses and inventory, plus a school and a personal-finance dataset. You get to know the data, and each skill builds on the previous one.
- **Problems and answers are kept separate.** Exercise files never contain answers. Each of the 246 exercises has its own solution file, linked from the problem statement.
- **Verified results.** Every formula-based answer was calculated by recalculating real workbooks (zero formula errors). The level solution workbooks let you check every answer live.
- **Version-aware.** Anything that needs Microsoft 365 is marked, with an alternative for older versions.

## Who should use it

| You are… | Start with | Focus on |
|---|---|---|
| A complete beginner | [Level 1](fundamentals/README.md) | Levels 1–4, projects 1 and 4 |
| A student | [Level 1](fundamentals/README.md) or [Level 2](formulas-and-functions/basic-functions/README.md) | Levels 1–8, projects 1–4 |
| A job seeker | the level you are unsure about | Levels 3–9, projects 2, 7, 8 for a portfolio |
| An aspiring data analyst | [Level 6](formulas-and-functions/lookup-functions/README.md) | Levels 6–10, projects 7–10 |
| A business professional | [Level 3](formulas-and-functions/logical-functions/README.md) | SUMIFS, lookups, pivots, dashboards, Power Query |

## Learning objectives

By the end of the roadmap you will be able to:

1. Navigate Excel confidently, enter and format data, and print professional reports.
2. Write formulas with correct relative, absolute and mixed references.
3. Use logical, text, date and lookup functions to transform and combine data.
4. Clean messy data and manage it with sorting, filtering, Tables and validation.
5. Build what-if models with Goal Seek, Scenario Manager and Data Tables.
6. Create clear charts and interactive dashboards.
7. Analyse data with pivot tables, slicers and pivot charts.
8. Use dynamic arrays, LET and LAMBDA, Power Query, the Data Model, DAX and VBA.
9. Deliver complete, checked analytical workbooks for real business problems.

---

## The learning roadmap

```text
Level 1  Fundamentals ──► Level 2  Basic formulas ──► Level 3  Logical & conditional ──► Level 4  Text
                                                                                              │
Level 8  Visualization ◄── Level 7  Data management ◄── Level 6  Lookups ◄── Level 5  Dates ◄─┘
   │
   └──► Level 9  Pivot tables ──► Level 10  Advanced Excel ──► Level 11  Projects 🎓
```

### Level 1 — Excel Fundamentals (Absolute Beginner) · [overview](fundamentals/README.md)
| Topic | Lesson |
|---|---|
| Introduction to Microsoft Excel | [01_introduction_to_excel.md](fundamentals/01_introduction_to_excel.md) |
| Understanding Workbooks and Worksheets | [02_workbooks_worksheets.md](fundamentals/02_workbooks_worksheets.md) |
| Excel Interface and Ribbon | [03_excel_interface_ribbon.md](fundamentals/03_excel_interface_ribbon.md) |
| Rows, Columns, Cells and Cell References | [04_rows_columns_cells_references.md](fundamentals/04_rows_columns_cells_references.md) |
| Creating, Opening and Saving Workbooks | [05_creating_opening_saving.md](fundamentals/05_creating_opening_saving.md) |
| Data Entry and Editing | [06_data_entry_editing.md](fundamentals/06_data_entry_editing.md) |
| Selecting Cells, Copy, Cut, Paste, Paste Special | [07_selecting_copy_paste.md](fundamentals/07_selecting_copy_paste.md) |
| AutoFill and Flash Fill | [08_autofill_flash_fill.md](fundamentals/08_autofill_flash_fill.md) |
| Formatting: font, alignment, borders, colours, number, date & time formats | [09_formatting_cells.md](fundamentals/09_formatting_cells.md) |
| Row height, column width, insert/delete, hide/unhide | [10_rows_columns_management.md](fundamentals/10_rows_columns_management.md) |
| Find and Replace, Freeze Panes | [11_find_replace_freeze_panes.md](fundamentals/11_find_replace_freeze_panes.md) |
| Basic Page Layout and Printing | [12_page_layout_printing.md](fundamentals/12_page_layout_printing.md) |

### Level 2 — Basic Formulas and Functions · [overview](formulas-and-functions/basic-functions/README.md)
| Topic | Lesson |
|---|---|
| Understanding formulas, arithmetic, relative/absolute/mixed references, copying formulas | [01_understanding_formulas.md](formulas-and-functions/basic-functions/01_understanding_formulas.md) |
| SUM, AVERAGE, MIN, MAX, COUNT, COUNTA, COUNTBLANK | [02_sum_average_min_max_count.md](formulas-and-functions/basic-functions/02_sum_average_min_max_count.md) |
| PRODUCT, ROUND, ROUNDUP, ROUNDDOWN, INT, MOD | [03_rounding_and_math.md](formulas-and-functions/basic-functions/03_rounding_and_math.md) |
| SUBTOTAL, basic error handling, formula auditing | [04_subtotal_and_errors.md](formulas-and-functions/basic-functions/04_subtotal_and_errors.md) |

### Level 3 — Logical and Conditional Functions · [overview](formulas-and-functions/logical-functions/README.md)
| Topic | Lesson |
|---|---|
| IF, nested IF, IFS, AND, OR, NOT, SWITCH | [01_if_ifs_and_or_not.md](formulas-and-functions/logical-functions/01_if_ifs_and_or_not.md) |
| IFERROR, IFNA | [02_iferror_ifna.md](formulas-and-functions/logical-functions/02_iferror_ifna.md) |
| SUMIF(S), COUNTIF(S), AVERAGEIF(S), MAXIFS, MINIFS | [03_conditional_aggregation.md](formulas-and-functions/logical-functions/03_conditional_aggregation.md) |
| Conditional Formatting | [04_conditional_formatting.md](formulas-and-functions/logical-functions/04_conditional_formatting.md) |
| Data Validation and drop-down lists | [05_data_validation_dropdowns.md](formulas-and-functions/logical-functions/05_data_validation_dropdowns.md) |

### Level 4 — Text Functions · [overview](formulas-and-functions/text-functions/README.md)
| Topic | Lesson |
|---|---|
| LEFT, RIGHT, MID, LEN, FIND, SEARCH | [01_extracting_text.md](formulas-and-functions/text-functions/01_extracting_text.md) |
| TRIM, UPPER, LOWER, PROPER, SUBSTITUTE, REPLACE | [02_cleaning_and_case.md](formulas-and-functions/text-functions/02_cleaning_and_case.md) |
| CONCAT, CONCATENATE, TEXTJOIN, TEXTSPLIT, Flash Fill | [03_joining_and_splitting.md](formulas-and-functions/text-functions/03_joining_and_splitting.md) |
| TEXT, VALUE | [04_text_value_conversion.md](formulas-and-functions/text-functions/04_text_value_conversion.md) |

### Level 5 — Date and Time Functions · [overview](formulas-and-functions/date-functions/README.md)
| Topic | Lesson |
|---|---|
| TODAY, NOW, DATE, DAY, MONTH, YEAR | [01_date_basics.md](formulas-and-functions/date-functions/01_date_basics.md) |
| DATEDIF, EDATE, EOMONTH, YEARFRAC | [02_date_calculations.md](formulas-and-functions/date-functions/02_date_calculations.md) |
| WORKDAY, NETWORKDAYS, WEEKDAY, WEEKNUM, real-world applications | [03_workdays_and_weeks.md](formulas-and-functions/date-functions/03_workdays_and_weeks.md) |

### Level 6 — Lookup and Reference Functions · [overview](formulas-and-functions/lookup-functions/README.md)
| Topic | Lesson |
|---|---|
| VLOOKUP, HLOOKUP | [01_vlookup_hlookup.md](formulas-and-functions/lookup-functions/01_vlookup_hlookup.md) |
| XLOOKUP | [02_xlookup.md](formulas-and-functions/lookup-functions/02_xlookup.md) |
| INDEX, MATCH, INDEX with MATCH, XMATCH | [03_index_match_xmatch.md](formulas-and-functions/lookup-functions/03_index_match_xmatch.md) |
| CHOOSE, OFFSET, INDIRECT | [04_choose_offset_indirect.md](formulas-and-functions/lookup-functions/04_choose_offset_indirect.md) |
| Multiple criteria, approximate and exact matching | [05_multi_criteria_and_approximate.md](formulas-and-functions/lookup-functions/05_multi_criteria_and_approximate.md) |

### Level 7 — Data Management and Analysis · [overview](data-analysis/README.md)
| Topic | Lesson |
|---|---|
| Sorting and filtering | [01_sorting_filtering.md](data-analysis/01_sorting_filtering.md) |
| Advanced Filter | [02_advanced_filter.md](data-analysis/02_advanced_filter.md) |
| Excel Tables | [03_excel_tables.md](data-analysis/03_excel_tables.md) |
| Removing duplicates, Text to Columns, data cleaning, missing values, Flash Fill | [04_data_cleaning.md](data-analysis/04_data_cleaning.md) |
| Named ranges, grouping and ungrouping | [05_named_ranges_grouping.md](data-analysis/05_named_ranges_grouping.md) |
| What-If Analysis: Goal Seek, Scenario Manager, Data Tables | [06_what_if_analysis.md](data-analysis/06_what_if_analysis.md) |
| Data Validation (covered in Level 3) | [05_data_validation_dropdowns.md](formulas-and-functions/logical-functions/05_data_validation_dropdowns.md) |

### Level 8 — Data Visualization · [overview](visualization/README.md)
| Topic | Lesson |
|---|---|
| Introduction to charts; column, bar, line, pie, doughnut, area, scatter | [01_chart_basics.md](visualization/01_chart_basics.md) |
| Combo, histogram, waterfall, chart formatting, dynamic charts | [02_advanced_charts.md](visualization/02_advanced_charts.md) |
| Sparklines | [03_sparklines.md](visualization/03_sparklines.md) |
| Creating professional dashboards | [04_dashboards.md](visualization/04_dashboards.md) |

### Level 9 — Pivot Tables and Pivot Charts · [overview](pivot-tables/README.md)
| Topic | Lesson |
|---|---|
| Introduction, creating pivots, Rows/Columns/Values/Filters | [01_pivot_table_basics.md](pivot-tables/01_pivot_table_basics.md) |
| Grouping, sorting & filtering, Value Field Settings, calculated fields | [02_pivot_customization.md](pivot-tables/02_pivot_customization.md) |
| Slicers, timelines, pivot charts, interactive reports | [03_slicers_timelines_pivot_charts.md](pivot-tables/03_slicers_timelines_pivot_charts.md) |
| Dashboard development with pivot tables | [04_pivot_dashboards.md](pivot-tables/04_pivot_dashboards.md) |

### Level 10 — Advanced Excel · [overview](advanced-excel/README.md)
| Topic | Lesson |
|---|---|
| Dynamic arrays: FILTER, SORT, SORTBY, UNIQUE, SEQUENCE | [01_dynamic_arrays.md](advanced-excel/01_dynamic_arrays.md) |
| LET and LAMBDA | [02_let_and_lambda.md](advanced-excel/02_let_and_lambda.md) |
| Array formulas and advanced formula combinations | [03_array_formulas_and_combinations.md](advanced-excel/03_array_formulas_and_combinations.md) · [SUMPRODUCT, RANK, AGGREGATE](formulas-and-functions/advanced-functions/01_sumproduct_rank_aggregate.md) |
| Power Query: data import and transformation | [04_power_query.md](advanced-excel/04_power_query.md) |
| Data modeling, Power Pivot, relationships | [05_data_modeling_power_pivot.md](advanced-excel/05_data_modeling_power_pivot.md) |
| Introduction to DAX | [06_dax.md](advanced-excel/06_dax.md) |
| Advanced dashboard design | [07_advanced_dashboard_design.md](advanced-excel/07_advanced_dashboard_design.md) |
| Excel automation: macros and VBA | [08_vba_macros.md](advanced-excel/08_vba_macros.md) · [sample code](advanced-excel/vba/Module1.bas) |

### Level 11 — Practical Projects · [overview](projects/README.md)
See [Projects](#projects) below.

---

## Repository navigation

```text
excel-learning-roadmap/
├── README.md                     ← you are here
├── SETUP.md                      ← installation & how to use the files
├── CONTRIBUTING.md · LICENSE · CHANGELOG.md
├── datasets/                     ← 17 CSV files + excel_practice_data.xlsx + data dictionary
├── fundamentals/                 ← Level 1 (12 lessons)
├── formulas-and-functions/
│   ├── basic-functions/          ← Level 2
│   ├── logical-functions/        ← Level 3
│   ├── text-functions/           ← Level 4
│   ├── date-functions/           ← Level 5
│   ├── lookup-functions/         ← Level 6
│   └── advanced-functions/       ← SUMPRODUCT, RANK, AGGREGATE, CSE arrays
├── data-analysis/                ← Level 7
├── visualization/                ← Level 8
├── pivot-tables/                 ← Level 9
├── advanced-excel/               ← Level 10 (+ vba/Module1.bas)
├── exercises/                    ← 246 problem statements (no answers)
│   ├── beginner/  basic/  intermediate/  advanced/
├── solutions/                    ← one solution file per exercise + verified workbooks
│   ├── beginner/  basic/  intermediate/  advanced/
└── projects/                     ← 10 projects, each with README + finished .xlsx
```

| Folder | Start page |
|---|---|
| Datasets | [datasets/README.md](datasets/README.md) |
| Exercises | [exercises/README.md](exercises/README.md) |
| Solutions | [solutions/README.md](solutions/README.md) |
| Projects | [projects/README.md](projects/README.md) |

---

## Datasets

All data is fictional and generated reproducibly. Use [`datasets/excel_practice_data.xlsx`](datasets/excel_practice_data.xlsx) (every table as a sheet) or the individual CSV files. The full data dictionary is in [datasets/README.md](datasets/README.md).

| Dataset | Rows | Description |
|---|---|---|
| [sales_data.csv](datasets/sales_data.csv) | 1,000 | Sales orders 2025: dates, customer, product, region, rep, quantity, price, discount, revenue, status |
| [customer_data.csv](datasets/customer_data.csv) | 200 | Customer master: name, contact, city, region, segment, age |
| [product_data.csv](datasets/product_data.csv) | 39 | Product catalogue with price and cost |
| [sales_targets.csv](datasets/sales_targets.csv) | 8 | Monthly targets per sales rep (wide layout) |
| [employee_data.csv](datasets/employee_data.csv) | 150 | HR master: department, job, hire/exit dates, salary, rating |
| [payroll_data.csv](datasets/payroll_data.csv) | 378 | Monthly payroll Oct–Dec 2025 |
| [inventory_data.csv](datasets/inventory_data.csv) | 39 | Stock movements and reorder levels |
| [finance_data.csv](datasets/finance_data.csv) | 600 | Expense claims 2025 |
| [department_budget.csv](datasets/department_budget.csv) | 36 | Budget by department × category |
| [student_data.csv](datasets/student_data.csv) | 120 | Students with five subject scores and attendance |
| [customer_transactions.csv](datasets/customer_transactions.csv) | 800 | Retail transactions incl. refunds |
| [personal_expenses.csv](datasets/personal_expenses.csv) | 276 | Personal income and spending for a year |
| [messy_customer_contacts.csv](datasets/messy_customer_contacts.csv) | 65 | Deliberately dirty data for cleaning practice |
| Lookup tables | — | [grade_scale](datasets/grade_scale.csv), [tax_brackets](datasets/tax_brackets.csv), [commission_rates](datasets/commission_rates.csv), [holidays_2025](datasets/holidays_2025.csv) |

---

## Practice exercises

**246 exercises**, each with a unique ID, a problem statement, the expected type of output, the concept required, a link to the lesson and a link to its own solution file.

| Level | Exercises | Topics | Problems | Solutions |
|---|---|---|---|---|
| Beginner (Level 1) | 32 · EX001–EX032 | interface, data entry, paste special, AutoFill/Flash Fill, formatting, rows/columns, find, freeze, printing | [exercises/beginner](exercises/beginner/README.md) | [solutions/beginner](solutions/beginner/README.md) |
| Basic (Level 2) | 37 · EX033–EX069 | formulas, references, SUM/AVERAGE/COUNT family, rounding, MOD, SUBTOTAL, errors | [exercises/basic](exercises/basic/README.md) | [solutions/basic](solutions/basic/README.md) |
| Intermediate (Levels 3–6) | 111 · EX070–EX180 | logical, conditional aggregation, CF & validation, text, dates, lookups | [exercises/intermediate](exercises/intermediate/README.md) | [solutions/intermediate](solutions/intermediate/README.md) |
| Advanced (Levels 7–10) | 66 · EX181–EX246 | data management, what-if, charts, pivots, dynamic arrays, LET/LAMBDA, Power Query, DAX, VBA | [exercises/advanced](exercises/advanced/README.md) | [solutions/advanced](solutions/advanced/README.md) |

Every lesson ends with links to its exercises. The complete list is in [exercises/README.md](exercises/README.md).

**How the solutions are organised:** one Markdown file per exercise (`solutions/<level>/EXnnn_<name>.md`) containing the formula, a step-by-step explanation, the verified result, alternatives for older versions and common mistakes. Each level also has a **verified solutions workbook** (e.g. [`intermediate_solutions_workbook.xlsx`](solutions/intermediate/intermediate_solutions_workbook.xlsx)) with all datasets and an *Answers* sheet where every answer is calculated live. See [solutions/README.md](solutions/README.md).

---

## Projects

| # | Project | Skills | Files |
|---|---|---|---|
| 1 | [Personal Expense Tracker](projects/01-personal-expense-tracker/README.md) | Tables, SUMIFS, validation, CF, charts | [xlsx](projects/01-personal-expense-tracker/personal_expense_tracker.xlsx) |
| 2 | [Monthly Sales Analysis](projects/02-monthly-sales-analysis/README.md) | SUMIFS, dates, INDEX/MATCH, RANK, charts | [xlsx](projects/02-monthly-sales-analysis/monthly_sales_analysis.xlsx) |
| 3 | [Employee Management System](projects/03-employee-management-system/README.md) | date functions, approximate lookup, lookup card | [xlsx](projects/03-employee-management-system/employee_management_system.xlsx) |
| 4 | [Student Result Management System](projects/04-student-result-management/README.md) | grades, ranks, class stats, report card | [xlsx](projects/04-student-result-management/student_result_management.xlsx) |
| 5 | [Inventory Management System](projects/05-inventory-management/README.md) | reorder logic, WORKDAY, AGGREGATE lists | [xlsx](projects/05-inventory-management/inventory_management_system.xlsx) |
| 6 | [Monthly Financial Report](projects/06-monthly-financial-report/README.md) | budget vs actual, YTD, month selector | [xlsx](projects/06-monthly-financial-report/monthly_financial_report.xlsx) |
| 7 | [HR Analytics Dashboard](projects/07-hr-analytics-dashboard/README.md) | headcount, attrition, HR KPIs | [xlsx](projects/07-hr-analytics-dashboard/hr_analytics_dashboard.xlsx) |
| 8 | [Sales Performance Dashboard](projects/08-sales-performance-dashboard/README.md) | region selector, targets, commission | [xlsx](projects/08-sales-performance-dashboard/sales_performance_dashboard.xlsx) |
| 9 | [Customer Analysis Report](projects/09-customer-analysis-report/README.md) | customer metrics, RFM segmentation | [xlsx](projects/09-customer-analysis-report/customer_analysis_report.xlsx) |
| 10 | [Business Performance Dashboard](projects/10-business-performance-dashboard/README.md) | multi-source scorecard, checks | [xlsx](projects/10-business-performance-dashboard/business_performance_dashboard.xlsx) |

---

## Installation and setup

```bash
git clone https://github.com/<your-username>/excel-learning-roadmap.git
cd excel-learning-roadmap
```

Or click **Code → Download ZIP** on GitHub and extract it. Then:

1. Open [`datasets/excel_practice_data.xlsx`](datasets/excel_practice_data.xlsx) and immediately **Save As** a working copy (keep the original clean).
2. Read the lessons on GitHub (or in any Markdown viewer, e.g. VS Code). Do the exercises in your working copy.
3. Check your answers in the matching solution file or the level's solutions workbook.

Full instructions, including how to open CSV files correctly, enable macros for the VBA lesson and use Excel for the web: **[SETUP.md](SETUP.md)**.

## Recommended learning sequence

| Week | Study | Practise | Build |
|---|---|---|---|
| 1 | Level 1 | EX001–EX032 | — |
| 2 | Level 2 | EX033–EX069 | — |
| 3 | Level 3 | EX070–EX117 | Project 1 |
| 4 | Levels 4–5 | EX118–EX159 | Project 3 |
| 5 | Level 6 | EX160–EX180 | Projects 2, 4 |
| 6 | Level 7 | EX181–EX199 | Project 5 |
| 7 | Levels 8–9 | EX200–EX220 | Projects 6, 8 |
| 8 | Level 10 | EX221–EX246 | Projects 7, 9 |
| 9 | Review | redo the ⭐⭐⭐ exercises | Project 10 (capstone) |

Study tips: type every formula yourself instead of copying, try each exercise before opening the solution, and keep a personal "formula cheat sheet".

## Software requirements

| Requirement | Notes |
|---|---|
| **Microsoft Excel** (recommended: Microsoft 365) | Desktop for Windows or Mac. Excel 2016+ works for almost everything. |
| Excel for the web (free) | Works for Levels 1–9 and dynamic arrays; no VBA and limited Power Query/Power Pivot. |
| A Markdown viewer | GitHub itself, VS Code, Obsidian, or any browser extension. |
| Optional | Git (to clone and contribute), Power BI Desktop (to take DAX further). |

## Excel version compatibility

| Feature | 2016 | 2019 | 2021 | 2024 / Microsoft 365 | Web | Mac 365 |
|---|:---:|:---:|:---:|:---:|:---:|:---:|
| Levels 1–2, most of 3–7 | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| IFS, SWITCH, MAXIFS/MINIFS, CONCAT, TEXTJOIN | ❌ | ✅ | ✅ | ✅ | ✅ | ✅ |
| XLOOKUP, XMATCH, FILTER, SORT, UNIQUE, SEQUENCE, LET | ❌ | ❌ | ✅ | ✅ | ✅ | ✅ |
| LAMBDA, TEXTSPLIT, TAKE, CHOOSECOLS, VSTACK | ❌ | ❌ | ❌ | ✅ | ✅ | ✅ |
| Histogram, waterfall charts | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Power Query | ✅ | ✅ | ✅ | ✅ | ⚠️ limited | ✅ |
| Power Pivot / Data Model editing, DAX | ✅* | ✅* | ✅ | ✅ | ❌ | ❌ |
| VBA macros | ✅ | ✅ | ✅ | ✅ | ❌ | ✅ |

\* Windows editions that include Power Pivot. Throughout the course, exercises marked **Microsoft 365 / Excel 2021+** include an older-version alternative.

**Notes on the provided files.** The workbooks were generated with open-source tools and recalculated with LibreOffice to verify every result. Excel recalculates everything automatically when you open them. Microsoft 365-only functions are shown in the solution files and checked with equivalent classic formulas inside the workbooks, so the workbooks open correctly in every version.

---

## Contributing

Contributions are welcome: corrections, clearer explanations, new exercises, translations, new projects. Please read **[CONTRIBUTING.md](CONTRIBUTING.md)** for the conventions (file naming, exercise template, how to verify formulas, and the rule that problems and answers stay separate).

## License

- **Code, workbooks and datasets:** [MIT License](LICENSE)
- **Written lessons and exercises:** [Creative Commons Attribution 4.0 (CC BY 4.0)](LICENSE) (see the second section of the file)

Microsoft, Excel, Power Query, Power Pivot and Microsoft 365 are trademarks of the Microsoft group of companies. This project is an independent educational resource and is not affiliated with or endorsed by Microsoft.

---

⭐ If this roadmap helps you, star the repository and share it with someone who is learning Excel.
