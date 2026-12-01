# SUM, AVERAGE, MIN, MAX, COUNT, COUNTA, COUNTBLANK — Exercises

Level: **Basic (Level 2 – Basic Formulas & Functions)** · 13 exercises · [⬅ Back to basic exercises](README.md) · [📘 Learn this topic first](../../formulas-and-functions/basic-functions/02_sum_average_min_max_count.md)

> Work in a **copy** of [`datasets/excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx) unless the exercise says otherwise. Try every exercise yourself before opening its solution.

| ID | Exercise | Difficulty | Concept |
|---|---|---|---|
| [EX043](#ex043) | Total revenue | ⭐ Easy | SUM |
| [EX044](#ex044) | Total units sold | ⭐ Easy | SUM |
| [EX045](#ex045) | Average order value | ⭐ Easy | AVERAGE |
| [EX046](#ex046) | Largest and smallest order | ⭐ Easy | MAX & MIN |
| [EX047](#ex047) | Count orders with COUNT vs COUNTA | ⭐ Easy | COUNT vs COUNTA |
| [EX048](#ex048) | Missing employee emails | ⭐ Easy | COUNTBLANK |
| [EX049](#ex049) | Active vs. resigned (counting dates) | ⭐⭐ Medium | COUNT & COUNTBLANK on dates |
| [EX050](#ex050) | Student total and average score | ⭐ Easy | SUM & AVERAGE across a row |
| [EX051](#ex051) | Highest score in Math and the class average | ⭐ Easy | MAX, MIN, AVERAGE |
| [EX052](#ex052) | Salary range of the company | ⭐⭐ Medium | Combining MAX and MIN |
| [EX053](#ex053) | Total annual payroll cost | ⭐ Easy | SUM |
| [EX054](#ex054) | Total and average expense | ⭐ Easy | SUM, COUNT, AVERAGE |
| [EX055](#ex055) | Count customers and recorded ages | ⭐ Easy | COUNTA & COUNT |

---

<a id="ex043"></a>
### EX043 · Total revenue

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | SUM |

**Problem**

Calculate the **total revenue** of all orders in 2025 (Sales!L2:L1001).

**Expected output:** One currency value (in the high six figures).

➡️ **Solution:** [EX043 solution](../../solutions/basic/EX043_total_revenue.md)

---

<a id="ex044"></a>
### EX044 · Total units sold

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | SUM |

**Problem**

Calculate the total **Quantity** sold across all orders.

**Expected output:** A whole number (thousands of units).

➡️ **Solution:** [EX044 solution](../../solutions/basic/EX044_total_units_sold.md)

---

<a id="ex045"></a>
### EX045 · Average order value

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | AVERAGE |

**Problem**

What is the **average revenue per order**? Round the display to 2 decimals.

**Expected output:** A currency value.

➡️ **Solution:** [EX045 solution](../../solutions/basic/EX045_average_order_value.md)

---

<a id="ex046"></a>
### EX046 · Largest and smallest order

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | MAX & MIN |

**Problem**

Find the **largest** and **smallest** single-order revenue.

**Expected output:** Two currency values.

➡️ **Solution:** [EX046 solution](../../solutions/basic/EX046_largest_and_smallest_order.md)

---

<a id="ex047"></a>
### EX047 · Count orders with COUNT vs COUNTA

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | COUNT vs COUNTA |

**Problem**

Count the orders two ways: `COUNT` on Quantity (column I) and `COUNTA` on OrderID (column A). Why do both work, and why would `COUNT(A2:A1001)` return 0?

**Expected output:** Two equal counts and one zero.

➡️ **Solution:** [EX047 solution](../../solutions/basic/EX047_count_orders_with_count_vs_counta.md)

---

<a id="ex048"></a>
### EX048 · Missing employee emails

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Employees`](../../datasets/employee_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | COUNTBLANK |

**Problem**

How many employees have **no email address** recorded (Employees!N2:N151)?

**Expected output:** A small whole number.

➡️ **Solution:** [EX048 solution](../../solutions/basic/EX048_missing_employee_emails.md)

---

<a id="ex049"></a>
### EX049 · Active vs. resigned (counting dates)

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Employees`](../../datasets/employee_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | COUNT & COUNTBLANK on dates |

**Problem**

ExitDate (column M) is filled only for employees who resigned. Use **COUNT** to find how many resigned and **COUNTBLANK** to find how many are still employed.

**Expected output:** Two whole numbers that add up to 150.

➡️ **Solution:** [EX049 solution](../../solutions/basic/EX049_active_vs_resigned_counting_dates.md)

---

<a id="ex050"></a>
### EX050 · Student total and average score

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Students`](../../datasets/student_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | SUM & AVERAGE across a row |

**Problem**

On **Students** add `Total` (L1) = sum of the five subject scores (F:J) and `Average` (M1) = their average.

**Expected output:** Total out of 500 and an average out of 100 for every student.

➡️ **Solution:** [EX050 solution](../../solutions/basic/EX050_student_total_and_average_score.md)

---

<a id="ex051"></a>
### EX051 · Highest score in Math and the class average

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Students`](../../datasets/student_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | MAX, MIN, AVERAGE |

**Problem**

Find the highest Math score, the lowest Math score and the overall Math average for all 120 students.

**Expected output:** Three numbers.

➡️ **Solution:** [EX051 solution](../../solutions/basic/EX051_highest_score_in_math_and_the_class_average.md)

---

<a id="ex052"></a>
### EX052 · Salary range of the company

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Employees`](../../datasets/employee_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Combining MAX and MIN |

**Problem**

Calculate the **salary range** (highest salary minus lowest salary) using a single formula.

**Expected output:** One currency value.

➡️ **Solution:** [EX052 solution](../../solutions/basic/EX052_salary_range_of_the_company.md)

---

<a id="ex053"></a>
### EX053 · Total annual payroll cost

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Employees`](../../datasets/employee_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | SUM |

**Problem**

What is the total annual salary cost of **all** 150 employees in the Employees sheet?

**Expected output:** One currency value (millions).

➡️ **Solution:** [EX053 solution](../../solutions/basic/EX053_total_annual_payroll_cost.md)

---

<a id="ex054"></a>
### EX054 · Total and average expense

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Expenses`](../../datasets/finance_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | SUM, COUNT, AVERAGE |

**Problem**

On **Expenses**, calculate total spending, the number of expense claims and the average claim amount.

**Expected output:** A total, a count and an average.

➡️ **Solution:** [EX054 solution](../../solutions/basic/EX054_total_and_average_expense.md)

---

<a id="ex055"></a>
### EX055 · Count customers and recorded ages

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Customers`](../../datasets/customer_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | COUNTA & COUNT |

**Problem**

Count how many customers exist (COUNTA on CustomerID) and how many have a recorded Age (COUNT on Age).

**Expected output:** Two whole numbers.

➡️ **Solution:** [EX055 solution](../../solutions/basic/EX055_count_customers_and_recorded_ages.md)
