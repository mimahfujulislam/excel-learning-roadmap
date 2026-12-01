# Date & Time Functions — Exercises

Level: **Intermediate (Levels 3–6 – Logical, Text, Date & Lookup Functions)** · 20 exercises · [⬅ Back to intermediate exercises](README.md) · [📘 Learn this topic first](../../formulas-and-functions/date-functions/README.md)

> Work in a **copy** of [`datasets/excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx) unless the exercise says otherwise. Try every exercise yourself before opening its solution.

| ID | Exercise | Difficulty | Concept |
|---|---|---|---|
| [EX140](#ex140) | Today, now and days left in the year | ⭐ Easy | TODAY, NOW |
| [EX141](#ex141) | Build a date from parts | ⭐ Easy | DATE |
| [EX142](#ex142) | Year, month, day columns | ⭐ Easy | YEAR, MONTH, DAY |
| [EX143](#ex143) | Month name and quarter | ⭐⭐ Medium | TEXT, MONTH, ROUNDUP |
| [EX144](#ex144) | Delivery time in days | ⭐⭐ Medium | Date subtraction |
| [EX145](#ex145) | Employee age with DATEDIF | ⭐ Easy | DATEDIF |
| [EX146](#ex146) | Tenure as years and months | ⭐⭐ Medium | DATEDIF y & ym |
| [EX147](#ex147) | Probation end date | ⭐ Easy | EDATE |
| [EX148](#ex148) | Payment due at end of next month | ⭐ Easy | EOMONTH |
| [EX149](#ex149) | Expected delivery in working days | ⭐⭐ Medium | WORKDAY |
| [EX150](#ex150) | Working days in 2025 | ⭐ Easy | NETWORKDAYS |
| [EX151](#ex151) | Working days to ship | ⭐⭐ Medium | NETWORKDAYS |
| [EX152](#ex152) | Weekend orders | ⭐⭐ Medium | WEEKDAY |
| [EX153](#ex153) | Week number | ⭐ Easy | WEEKNUM |
| [EX154](#ex154) | Years of service as a decimal | ⭐⭐ Medium | YEARFRAC |
| [EX155](#ex155) | Orders in November | ⭐⭐ Medium | COUNTIFS with DATE/EOMONTH |
| [EX156](#ex156) | Days since last restock | ⭐⭐ Medium | Date difference + IF |
| [EX157](#ex157) | Retirement date | ⭐⭐ Medium | EDATE |
| [EX158](#ex158) | December work anniversaries | ⭐⭐⭐ Challenging | MONTH in SUMPRODUCT |
| [EX159](#ex159) | Fiscal year starting in July | ⭐⭐⭐ Challenging | YEAR + MONTH logic |

---

<a id="ex140"></a>
### EX140 · Today, now and days left in the year

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | None – new blank workbook/sheet |
| **Concept / function** | TODAY, NOW |

**Problem**

Enter `=TODAY()` and `=NOW()`. Then calculate how many days remain until 31-Dec of the current year.

**Expected output:** Today's date, the current date-time, and a day count.

➡️ **Solution:** [EX140 solution](../../solutions/intermediate/EX140_today_now_and_days_left_in_the_year.md)

---

<a id="ex141"></a>
### EX141 · Build a date from parts

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | None – new blank workbook/sheet |
| **Concept / function** | DATE |

**Problem**

Return the date 15-Jul-2025 with DATE, then the date 45 days later.

**Expected output:** Two dates.

➡️ **Solution:** [EX141 solution](../../solutions/intermediate/EX141_build_a_date_from_parts.md)

---

<a id="ex142"></a>
### EX142 · Year, month, day columns

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | YEAR, MONTH, DAY |

**Problem**

From OrderDate extract Year, Month and Day into three columns.

**Expected output:** Three numbers per order.

➡️ **Solution:** [EX142 solution](../../solutions/intermediate/EX142_year_month_day_columns.md)

---

<a id="ex143"></a>
### EX143 · Month name and quarter

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | TEXT, MONTH, ROUNDUP |

**Problem**

Add `MonthName` (`January`) and `Quarter` (`Q1`) columns from OrderDate.

**Expected output:** Text per order.

➡️ **Solution:** [EX143 solution](../../solutions/intermediate/EX143_month_name_and_quarter.md)

---

<a id="ex144"></a>
### EX144 · Delivery time in days

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Date subtraction |

**Problem**

Calculate days between OrderDate and ShipDate for each order, and the **average** delivery time in one cell.

**Expected output:** Days per order + an average.

➡️ **Solution:** [EX144 solution](../../solutions/intermediate/EX144_delivery_time_in_days.md)

---

<a id="ex145"></a>
### EX145 · Employee age with DATEDIF

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Employees`](../../datasets/employee_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | DATEDIF |

**Problem**

Calculate each employee's age in completed years on 31-Dec-2025.

**Expected output:** Ages.

➡️ **Solution:** [EX145 solution](../../solutions/intermediate/EX145_employee_age_with_datedif.md)

---

<a id="ex146"></a>
### EX146 · Tenure as years and months

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Employees`](../../datasets/employee_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | DATEDIF y & ym |

**Problem**

Show tenure like `10 yrs 11 mths` (hire date to 31-Dec-2025).

**Expected output:** Text per employee.

➡️ **Solution:** [EX146 solution](../../solutions/intermediate/EX146_tenure_as_years_and_months.md)

---

<a id="ex147"></a>
### EX147 · Probation end date

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Employees`](../../datasets/employee_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | EDATE |

**Problem**

Probation lasts **6 months** from HireDate. Calculate the end date.

**Expected output:** A date per employee.

➡️ **Solution:** [EX147 solution](../../solutions/intermediate/EX147_probation_end_date.md)

---

<a id="ex148"></a>
### EX148 · Payment due at end of next month

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | EOMONTH |

**Problem**

Invoices are due on the **last day of the month after** the order. Calculate the due date.

**Expected output:** A month-end date per order.

➡️ **Solution:** [EX148 solution](../../solutions/intermediate/EX148_payment_due_at_end_of_next_month.md)

---

<a id="ex149"></a>
### EX149 · Expected delivery in working days

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv), [`Holidays`](../../datasets/holidays_2025.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | WORKDAY |

**Problem**

Delivery takes **5 working days** after the order, excluding weekends and the holidays listed in `Holidays!A2:A12`.

**Expected output:** A date per order.

➡️ **Solution:** [EX149 solution](../../solutions/intermediate/EX149_expected_delivery_in_working_days.md)

---

<a id="ex150"></a>
### EX150 · Working days in 2025

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Holidays`](../../datasets/holidays_2025.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | NETWORKDAYS |

**Problem**

How many working days (Mon–Fri, minus holidays) are there in 2025?

**Expected output:** One number.

➡️ **Solution:** [EX150 solution](../../solutions/intermediate/EX150_working_days_in_2025.md)

---

<a id="ex151"></a>
### EX151 · Working days to ship

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv), [`Holidays`](../../datasets/holidays_2025.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | NETWORKDAYS |

**Problem**

Count the working days between OrderDate and ShipDate for each order (NETWORKDAYS).

**Expected output:** A number per order.

➡️ **Solution:** [EX151 solution](../../solutions/intermediate/EX151_working_days_to_ship.md)

---

<a id="ex152"></a>
### EX152 · Weekend orders

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | WEEKDAY |

**Problem**

Return the weekday number (Mon = 1 … Sun = 7) for each order and count orders placed on a weekend.

**Expected output:** A number per order and a count.

➡️ **Solution:** [EX152 solution](../../solutions/intermediate/EX152_weekend_orders.md)

---

<a id="ex153"></a>
### EX153 · Week number

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | WEEKNUM |

**Problem**

Return the week number of each OrderDate.

**Expected output:** 1–53.

➡️ **Solution:** [EX153 solution](../../solutions/intermediate/EX153_week_number.md)

---

<a id="ex154"></a>
### EX154 · Years of service as a decimal

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Employees`](../../datasets/employee_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | YEARFRAC |

**Problem**

Calculate service years with decimals (e.g. 10.93) from HireDate to 31-Dec-2025.

**Expected output:** Decimal years.

➡️ **Solution:** [EX154 solution](../../solutions/intermediate/EX154_years_of_service_as_a_decimal.md)

---

<a id="ex155"></a>
### EX155 · Orders in November

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | COUNTIFS with DATE/EOMONTH |

**Problem**

Count orders placed in **November 2025**.

**Expected output:** Whole number.

➡️ **Solution:** [EX155 solution](../../solutions/intermediate/EX155_orders_in_november.md)

---

<a id="ex156"></a>
### EX156 · Days since last restock

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Inventory`](../../datasets/inventory_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Date difference + IF |

**Problem**

On Inventory, calculate days since LastRestockDate as of 31-Dec-2025 and flag `Check` if more than 60.

**Expected output:** Days + flag.

➡️ **Solution:** [EX156 solution](../../solutions/intermediate/EX156_days_since_last_restock.md)

---

<a id="ex157"></a>
### EX157 · Retirement date

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Employees`](../../datasets/employee_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | EDATE |

**Problem**

Employees retire on their **65th birthday**. Calculate the retirement date.

**Expected output:** A date per employee.

➡️ **Solution:** [EX157 solution](../../solutions/intermediate/EX157_retirement_date.md)

---

<a id="ex158"></a>
### EX158 · December work anniversaries

| | |
|---|---|
| **Difficulty** | ⭐⭐⭐ Challenging |
| **Dataset** | [`Employees`](../../datasets/employee_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | MONTH in SUMPRODUCT |

**Problem**

How many employees have their hire anniversary in **December**?

**Expected output:** Whole number.

➡️ **Solution:** [EX158 solution](../../solutions/intermediate/EX158_december_work_anniversaries.md)

---

<a id="ex159"></a>
### EX159 · Fiscal year starting in July

| | |
|---|---|
| **Difficulty** | ⭐⭐⭐ Challenging |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | YEAR + MONTH logic |

**Problem**

The company's fiscal year starts on 1-July. Label each order `FY2025` or `FY2026`.

**Expected output:** Fiscal-year label.

➡️ **Solution:** [EX159 solution](../../solutions/intermediate/EX159_fiscal_year_starting_in_july.md)
