# Formatting Cells, Numbers & Dates — Exercises

Level: **Beginner (Level 1 – Excel Fundamentals)** · 6 exercises · [⬅ Back to beginner exercises](README.md) · [📘 Learn this topic first](../../fundamentals/09_formatting_cells.md)

> Work in a **copy** of [`datasets/excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx) unless the exercise says otherwise. Try every exercise yourself before opening its solution.

| ID | Exercise | Difficulty | Concept |
|---|---|---|---|
| [EX017](#ex017) | Format a header row professionally | ⭐ Easy | Font, alignment, borders & colours |
| [EX018](#ex018) | Currency and percentage formats | ⭐ Easy | Number formatting |
| [EX019](#ex019) | Custom date formats | ⭐⭐ Medium | Date and time formatting |
| [EX020](#ex020) | Format numbers in thousands (K) | ⭐⭐ Medium | Custom number formats |
| [EX021](#ex021) | Apply a cell style and Format Painter | ⭐ Easy | Cell styles & Format Painter |
| [EX022](#ex022) | Format salaries with conditional colours using custom formats | ⭐⭐⭐ Challenging | Custom number formats with conditions |

---

<a id="ex017"></a>
### EX017 · Format a header row professionally

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Font, alignment, borders & colours |

**Problem**

Format row 1 of the **Sales** sheet: bold white text, dark-blue fill, centred, with a bottom border. Then apply **Wrap Text** so long headers fit.

**Expected output:** A visually distinct header row.

➡️ **Solution:** [EX017 solution](../../solutions/beginner/EX017_format_a_header_row_professionally.md)

---

<a id="ex018"></a>
### EX018 · Currency and percentage formats

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Number formatting |

**Problem**

On the Sales sheet format **UnitPrice** and **Revenue** as currency with 2 decimals and a thousands separator, and **Discount** as a percentage with 0 decimals.

**Expected output:** Revenue like `$1,249.95`, Discount like `10%`.

➡️ **Solution:** [EX018 solution](../../solutions/beginner/EX018_currency_and_percentage_formats.md)

---

<a id="ex019"></a>
### EX019 · Custom date formats

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Date and time formatting |

**Problem**

Format the **OrderDate** column so dates look like `Wed, 01-Jan-2025`, and **ShipDate** like `January 2025`.

**Expected output:** Two date columns with custom display formats; underlying values unchanged.

➡️ **Solution:** [EX019 solution](../../solutions/beginner/EX019_custom_date_formats.md)

---

<a id="ex020"></a>
### EX020 · Format numbers in thousands (K)

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Targets`](../../datasets/sales_targets.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Custom number formats |

**Problem**

Format the monthly target cells of **Targets** (C2:N9) so 23,500 displays as `23.5K` without changing the stored value.

**Expected output:** Targets displayed as `23.5K`, `18.0K` etc.

➡️ **Solution:** [EX020 solution](../../solutions/beginner/EX020_format_numbers_in_thousands_k.md)

---

<a id="ex021"></a>
### EX021 · Apply a cell style and Format Painter

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Employees`](../../datasets/employee_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Cell styles & Format Painter |

**Problem**

Format the first header cell of **Employees** (A1) with the *Heading 2* cell style, then copy that formatting to all other headers using **Format Painter**.

**Expected output:** All Employees headers share the same style.

➡️ **Solution:** [EX021 solution](../../solutions/beginner/EX021_apply_a_cell_style_and_format_painter.md)

---

<a id="ex022"></a>
### EX022 · Format salaries with conditional colours using custom formats

| | |
|---|---|
| **Difficulty** | ⭐⭐⭐ Challenging |
| **Dataset** | [`Employees`](../../datasets/employee_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Custom number formats with conditions |

**Problem**

Format **Salary** in Employees so values display with `$` and thousands separators, and any salary ≥ 100,000 appears in **blue**.

**Expected output:** Salaries such as `$42,400`; six-figure salaries in blue.

➡️ **Solution:** [EX022 solution](../../solutions/beginner/EX022_format_salaries_with_conditional_colours_usin.md)
