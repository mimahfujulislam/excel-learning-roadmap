# PRODUCT, ROUND, ROUNDUP, ROUNDDOWN, INT, MOD — Exercises

Level: **Basic (Level 2 – Basic Formulas & Functions)** · 9 exercises · [⬅ Back to basic exercises](README.md) · [📘 Learn this topic first](../../formulas-and-functions/basic-functions/03_rounding_and_math.md)

> Work in a **copy** of [`datasets/excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx) unless the exercise says otherwise. Try every exercise yourself before opening its solution.

| ID | Exercise | Difficulty | Concept |
|---|---|---|---|
| [EX056](#ex056) | Revenue with PRODUCT | ⭐ Easy | PRODUCT |
| [EX057](#ex057) | Round the average order value | ⭐ Easy | ROUND with positive, zero and negative digits |
| [EX058](#ex058) | Boxes needed (ROUNDUP) | ⭐ Easy | ROUNDUP |
| [EX059](#ex059) | Full boxes only (ROUNDDOWN) and leftovers (MOD) | ⭐⭐ Medium | ROUNDDOWN & MOD |
| [EX060](#ex060) | Employee age in whole years (INT) | ⭐⭐ Medium | INT |
| [EX061](#ex061) | Even or odd quantities (MOD) | ⭐⭐ Medium | MOD |
| [EX062](#ex062) | Round prices to .99 endings | ⭐⭐ Medium | INT for price points |
| [EX063](#ex063) | Average salary to the nearest thousand | ⭐ Easy | ROUND with negative digits |
| [EX064](#ex064) | Overtime hours to days and hours | ⭐⭐⭐ Challenging | INT & MOD together |

---

<a id="ex056"></a>
### EX056 · Revenue with PRODUCT

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | PRODUCT |

**Problem**

Recreate the revenue of an order using **PRODUCT** instead of `*`: Quantity, UnitPrice and (1 − Discount).

**Expected output:** Same values as column L (before rounding).

➡️ **Solution:** [EX056 solution](../../solutions/basic/EX056_revenue_with_product.md)

---

<a id="ex057"></a>
### EX057 · Round the average order value

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | ROUND with positive, zero and negative digits |

**Problem**

Round the average revenue per order to (a) 2 decimals, (b) the nearest whole dollar, (c) the nearest hundred.

**Expected output:** Three values.

➡️ **Solution:** [EX057 solution](../../solutions/basic/EX057_round_the_average_order_value.md)

---

<a id="ex058"></a>
### EX058 · Boxes needed (ROUNDUP)

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | ROUNDUP |

**Problem**

Office supplies ship in boxes of **6 units**. For each order calculate how many boxes are needed — a partial box still counts as a full box.

**Expected output:** A whole number of boxes for every order (e.g. 19 units → 4 boxes).

➡️ **Solution:** [EX058 solution](../../solutions/basic/EX058_boxes_needed_roundup.md)

---

<a id="ex059"></a>
### EX059 · Full boxes only (ROUNDDOWN) and leftovers (MOD)

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | ROUNDDOWN & MOD |

**Problem**

For each order, how many **full** boxes of 6 can be packed and how many units are **left over**?

**Expected output:** Two whole numbers per order, e.g. 19 units → 3 full boxes and 1 left over.

➡️ **Solution:** [EX059 solution](../../solutions/basic/EX059_full_boxes_only_rounddown_and_leftovers_mod.md)

---

<a id="ex060"></a>
### EX060 · Employee age in whole years (INT)

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Employees`](../../datasets/employee_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | INT |

**Problem**

Calculate each employee's age on **31-Dec-2025** in whole years using `INT` and the formula `(date − DateOfBirth)/365.25`.

**Expected output:** Ages between about 23 and 60.

➡️ **Solution:** [EX060 solution](../../solutions/basic/EX060_employee_age_in_whole_years_int.md)

---

<a id="ex061"></a>
### EX061 · Even or odd quantities (MOD)

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | MOD |

**Problem**

Flag every order whose Quantity is **even** by calculating `MOD(Quantity,2)`. How many orders have an even quantity?

**Expected output:** A count of orders where MOD(...)=0.

➡️ **Solution:** [EX061 solution](../../solutions/basic/EX061_even_or_odd_quantities_mod.md)

---

<a id="ex062"></a>
### EX062 · Round prices to .99 endings

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Products`](../../datasets/product_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | INT for price points |

**Problem**

Marketing wants every product price to end in **.99**. Using `INT`, convert each UnitPrice in Products to the price just below the next whole dollar (e.g. 24.37 → 24.99).

**Expected output:** Prices ending in .99.

➡️ **Solution:** [EX062 solution](../../solutions/basic/EX062_round_prices_to_99_endings.md)

---

<a id="ex063"></a>
### EX063 · Average salary to the nearest thousand

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Employees`](../../datasets/employee_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | ROUND with negative digits |

**Problem**

Calculate the average employee salary rounded to the nearest **thousand** dollars.

**Expected output:** A value ending in 000.

➡️ **Solution:** [EX063 solution](../../solutions/basic/EX063_average_salary_to_the_nearest_thousand.md)

---

<a id="ex064"></a>
### EX064 · Overtime hours to days and hours

| | |
|---|---|
| **Difficulty** | ⭐⭐⭐ Challenging |
| **Dataset** | [`Payroll`](../../datasets/payroll_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | INT & MOD together |

**Problem**

Convert an employee's total overtime hours over the 3 months (sum for **E1001** in Payroll) into full 8-hour days and remaining hours.

**Expected output:** Two numbers: full days and remaining hours.

➡️ **Solution:** [EX064 solution](../../solutions/basic/EX064_overtime_hours_to_days_and_hours.md)
