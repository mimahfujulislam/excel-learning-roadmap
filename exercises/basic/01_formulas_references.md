# Formulas, Operators & Cell References — Exercises

Level: **Basic (Level 2 – Basic Formulas & Functions)** · 10 exercises · [⬅ Back to basic exercises](README.md) · [📘 Learn this topic first](../../formulas-and-functions/basic-functions/01_understanding_formulas.md)

> Work in a **copy** of [`datasets/excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx) unless the exercise says otherwise. Try every exercise yourself before opening its solution.

| ID | Exercise | Difficulty | Concept |
|---|---|---|---|
| [EX033](#ex033) | Operator precedence | ⭐ Easy | Arithmetic operators & precedence |
| [EX034](#ex034) | Calculate gross order value | ⭐ Easy | Multiplication & relative references |
| [EX035](#ex035) | Recalculate revenue after discount | ⭐ Easy | Arithmetic with parentheses |
| [EX036](#ex036) | Profit per unit and margin % | ⭐ Easy | Subtraction, division & percentages |
| [EX037](#ex037) | Closing stock in inventory | ⭐ Easy | Addition & subtraction |
| [EX038](#ex038) | Share of total revenue (absolute reference) | ⭐⭐ Medium | Absolute references ($) |
| [EX039](#ex039) | Discount price matrix (mixed references) | ⭐⭐⭐ Challenging | Mixed references ($B2, C$1) |
| [EX040](#ex040) | Monthly gross pay | ⭐⭐ Medium | Combining operators |
| [EX041](#ex041) | Monthly net pay | ⭐⭐ Medium | Referencing a calculated column |
| [EX042](#ex042) | Reference another worksheet | ⭐ Easy | Cross-sheet references |

---

<a id="ex033"></a>
### EX033 · Operator precedence

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | None – new blank workbook/sheet |
| **Concept / function** | Arithmetic operators & precedence |

**Problem**

In any empty cells enter the formulas `=2+3*4`, `=(2+3)*4` and `=2^3*2`. Predict each result **before** pressing Enter.

**Expected output:** Three numbers. Two of the formulas give different results even though they use the same numbers.

➡️ **Solution:** [EX033 solution](../../solutions/basic/EX033_operator_precedence.md)

---

<a id="ex034"></a>
### EX034 · Calculate gross order value

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Multiplication & relative references |

**Problem**

On the **Sales** sheet add a column `GrossValue` in **O1** and calculate Quantity × UnitPrice for every order (before discount).

**Expected output:** One number per order in column O; copy the formula down to row 1001.

➡️ **Solution:** [EX034 solution](../../solutions/basic/EX034_calculate_gross_order_value.md)

---

<a id="ex035"></a>
### EX035 · Recalculate revenue after discount

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Arithmetic with parentheses |

**Problem**

Still on Sales, in **P1** type `CheckRevenue` and calculate Quantity × UnitPrice × (1 − Discount). Compare with the existing Revenue column.

**Expected output:** Values identical (to the cent) to column L.

➡️ **Solution:** [EX035 solution](../../solutions/basic/EX035_recalculate_revenue_after_discount.md)

---

<a id="ex036"></a>
### EX036 · Profit per unit and margin %

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Products`](../../datasets/product_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Subtraction, division & percentages |

**Problem**

On the **Products** sheet add `UnitProfit` (I1) = UnitPrice − UnitCost and `Margin%` (J1) = UnitProfit ÷ UnitPrice. Format J as a percentage.

**Expected output:** Two new columns; margin between roughly 25 % and 45 %.

➡️ **Solution:** [EX036 solution](../../solutions/basic/EX036_profit_per_unit_and_margin.md)

---

<a id="ex037"></a>
### EX037 · Closing stock in inventory

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Inventory`](../../datasets/inventory_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Addition & subtraction |

**Problem**

On **Inventory** add `ClosingStock` in I1: OpeningStock + StockIn − StockOut.

**Expected output:** One whole number per product; none should be negative.

➡️ **Solution:** [EX037 solution](../../solutions/basic/EX037_closing_stock_in_inventory.md)

---

<a id="ex038"></a>
### EX038 · Share of total revenue (absolute reference)

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Absolute references ($) |

**Problem**

On Sales, in column Q calculate each order's share of **total** revenue: `Revenue ÷ total of all Revenue`. The total range must not move when you copy the formula.

**Expected output:** Small percentages (e.g. 0.04 %) for each order; the whole column sums to 100 %.

➡️ **Solution:** [EX038 solution](../../solutions/basic/EX038_share_of_total_revenue_absolute_reference.md)

---

<a id="ex039"></a>
### EX039 · Discount price matrix (mixed references)

| | |
|---|---|
| **Difficulty** | ⭐⭐⭐ Challenging |
| **Dataset** | [`Products`](../../datasets/product_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Mixed references ($B2, C$1) |

**Problem**

Build a price matrix on a new sheet: list the first 5 product prices in B2:B6 (=Products!E2…E6), the discount rates 0%, 5%, 10%, 15% in C1:F1. Write **one** formula in C2 that can be copied to the whole C2:F6 block to show the discounted price.

**Expected output:** A 5 × 4 grid of discounted prices produced by a single formula.

➡️ **Solution:** [EX039 solution](../../solutions/basic/EX039_discount_price_matrix_mixed_references.md)

---

<a id="ex040"></a>
### EX040 · Monthly gross pay

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Payroll`](../../datasets/payroll_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Combining operators |

**Problem**

On **Payroll** add `GrossPay` (L1) = BaseMonthly + HousingAllowance + TransportAllowance + OvertimeHours × OvertimeRate + Bonus.

**Expected output:** Gross pay per payroll row, a few thousand dollars each.

➡️ **Solution:** [EX040 solution](../../solutions/basic/EX040_monthly_gross_pay.md)

---

<a id="ex041"></a>
### EX041 · Monthly net pay

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Payroll`](../../datasets/payroll_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Referencing a calculated column |

**Problem**

Continue on Payroll: `NetPay` (M1) = GrossPay − TaxDeduction − OtherDeductions.

**Expected output:** Net pay per row, always lower than gross pay.

➡️ **Solution:** [EX041 solution](../../solutions/basic/EX041_monthly_net_pay.md)

---

<a id="ex042"></a>
### EX042 · Reference another worksheet

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Products`](../../datasets/product_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Cross-sheet references |

**Problem**

On a new sheet called `Summary`, show the name of the first product (Products!B2) in A1 and its price (Products!E2) in B1 using **cross-sheet references**.

**Expected output:** A1 shows a product name, B1 its price — both update if the Products sheet changes.

➡️ **Solution:** [EX042 solution](../../solutions/basic/EX042_reference_another_worksheet.md)
