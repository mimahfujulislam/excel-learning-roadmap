# AutoFill & Flash Fill — Exercises

Level: **Beginner (Level 1 – Excel Fundamentals)** · 4 exercises · [⬅ Back to beginner exercises](README.md) · [📘 Learn this topic first](../../fundamentals/08_autofill_flash_fill.md)

> Work in a **copy** of [`datasets/excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx) unless the exercise says otherwise. Try every exercise yourself before opening its solution.

| ID | Exercise | Difficulty | Concept |
|---|---|---|---|
| [EX013](#ex013) | AutoFill number and date series | ⭐ Easy | AutoFill |
| [EX014](#ex014) | AutoFill custom steps (every 5) | ⭐ Easy | AutoFill with a step value |
| [EX015](#ex015) | Flash Fill – first names | ⭐ Easy | Flash Fill |
| [EX016](#ex016) | Flash Fill – build email-style usernames | ⭐⭐ Medium | Flash Fill |

---

<a id="ex013"></a>
### EX013 · AutoFill number and date series

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | None – new blank workbook/sheet |
| **Concept / function** | AutoFill |

**Problem**

In a new sheet, use AutoFill to create: (a) 1 to 100 in A1:A100, (b) every month-end date of 2026 in B1:B12, (c) Mon, Tue … for 14 days in C1:C14.

**Expected output:** Three filled series: numbers 1–100, 12 month-end dates, two weeks of weekday names.

➡️ **Solution:** [EX013 solution](../../solutions/beginner/EX013_autofill_number_and_date_series.md)

---

<a id="ex014"></a>
### EX014 · AutoFill custom steps (every 5)

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | None – new blank workbook/sheet |
| **Concept / function** | AutoFill with a step value |

**Problem**

Create the sequence 0, 5, 10 … 250 in column A and the times 08:00, 08:30 … 17:00 in column B.

**Expected output:** 51 numbers in A; 19 half-hour time slots in B.

➡️ **Solution:** [EX014 solution](../../solutions/beginner/EX014_autofill_custom_steps_every_5.md)

---

<a id="ex015"></a>
### EX015 · Flash Fill – first names

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Customers`](../../datasets/customer_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Flash Fill |

**Problem**

On the **Customers** sheet, insert a new column after CustomerName titled `FirstName`. Type the first name of the first two customers by hand, then use **Flash Fill** to complete the column.

**Expected output:** A FirstName column filled for all 200 customers.

➡️ **Solution:** [EX015 solution](../../solutions/beginner/EX015_flash_fill_first_names.md)

---

<a id="ex016"></a>
### EX016 · Flash Fill – build email-style usernames

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Employees`](../../datasets/employee_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Flash Fill |

**Problem**

On the **Employees** sheet, in a new column type `kevin.patel` for row 2 (first name + `.` + last name, lowercase). Use Flash Fill to create usernames for everyone.

**Expected output:** Lower-case usernames like `firstname.lastname` for all 150 employees.

➡️ **Solution:** [EX016 solution](../../solutions/beginner/EX016_flash_fill_build_email_style_usernames.md)
