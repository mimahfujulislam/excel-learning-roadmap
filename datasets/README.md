# Datasets

[⬅ Back to main README](../README.md)

Every lesson, exercise and project in this repository uses the **same set of realistic, fictional business datasets**. Learning with one consistent "company" means you get to know the data, and each new skill builds on the last.

The company is a fictional **office-equipment retailer** that sells electronics, accessories, furniture and office supplies across four US regions in 2025. It has 150 employees, a payroll, expense claims, a warehouse and customers. A separate **school dataset** and a **personal-finance dataset** are included too.

> **Start here:** open [`excel_practice_data.xlsx`](excel_practice_data.xlsx). It contains **every table as a separate sheet** with real Excel dates and number formats. The CSV files hold the same data, one table per file, for Power Query exercises or other tools.

> **All names, emails and phone numbers are randomly generated.** Any resemblance to real people is coincidental. Emails use the reserved `example.com` / `company.com` / `mail.com` style domains.

## Overview

| Sheet in workbook | CSV file | Rows | Purpose | Used in |
|---|---|---|---|---|
| `Sales` | [sales_data.csv](sales_data.csv) | 1,000 | Order lines for 2025 (main fact table) | Levels 2–11 |
| `Customers` | [customer_data.csv](customer_data.csv) | 200 | Customer master data | Lookups, text, data model |
| `Products` | [product_data.csv](product_data.csv) | 39 | Product catalogue with price and cost | Lookups, margins, inventory |
| `Targets` | [sales_targets.csv](sales_targets.csv) | 8 | Monthly targets per sales rep (wide layout) | HLOOKUP, two-way lookup, unpivot |
| `Employees` | [employee_data.csv](employee_data.csv) | 150 | HR master data | Logical, date, HR projects |
| `Payroll` | [payroll_data.csv](payroll_data.csv) | 378 | Monthly payroll Oct–Dec 2025 (active staff) | Arithmetic, SUMIFS, HR project |
| `Inventory` | [inventory_data.csv](inventory_data.csv) | 39 | Stock movements per product | Inventory project, CF |
| `Expenses` | [finance_data.csv](finance_data.csv) | 600 | Company expense claims 2025 | SUMIFS, finance report |
| `Budget` | [department_budget.csv](department_budget.csv) | 36 | Annual budget per department × category | Budget vs actual, multi-criteria lookup |
| `Students` | [student_data.csv](student_data.csv) | 120 | Students with 5 subject scores | IF, grades, ranking |
| `Transactions` | [customer_transactions.csv](customer_transactions.csv) | 800 | Retail customer transactions 2025 | Customer analysis, RFM |
| `GradeScale` | [grade_scale.csv](grade_scale.csv) | 6 | Score bands → grade (sorted) | Approximate-match lookup |
| `TaxBrackets` | [tax_brackets.csv](tax_brackets.csv) | 4 | Salary bands → tax rate (sorted) | Approximate-match lookup |
| `Commission` | [commission_rates.csv](commission_rates.csv) | 5 | Sales bands → commission rate | Approximate-match lookup |
| `Holidays` | [holidays_2025.csv](holidays_2025.csv) | 11 | Public holidays 2025 | WORKDAY, NETWORKDAYS |
| `MessyContacts` | [messy_customer_contacts.csv](messy_customer_contacts.csv) | 65 | **Deliberately dirty** contact list | Text functions, data cleaning, Power Query |
| `PersonalExpenses` | [personal_expenses.csv](personal_expenses.csv) | 276 | A person's income and spending 2025 | Expense-tracker project |

## How the tables relate

```text
Customers (CustomerID) ──< Sales >── (ProductID) Products ──── Inventory (ProductID)
        │                    │
        └──< Transactions    └── SalesRep ── Targets (SalesRep)

Employees (EmployeeID) ──< Payroll        Employees (EmployeeID) ──< Expenses (SubmittedBy)
Expenses (Department, Category) >── Budget (Department, Category)
Students ── average score ── GradeScale (approximate match)
```

`──<` means *one-to-many*: one customer can have many sales orders. These keys are what you use for VLOOKUP/XLOOKUP/INDEX-MATCH in Level 6 and for relationships in the Data Model in Level 10.

## Column dictionary

### Sales (`sales_data.csv`) — 1,000 rows, A:N

| Col | Column | Type | Description |
|---|---|---|---|
| A | OrderID | Text | Unique order number `SO-10001` … `SO-11000`, sorted by date |
| B | OrderDate | Date | Order date in 2025 (more orders in Q4 — seasonality) |
| C | ShipDate | Date | 1–7 days after the order |
| D | CustomerID | Text | Key to `Customers` |
| E | ProductID | Text | Key to `Products` |
| F | Category | Text | Electronics, Accessories, Furniture, Office Supplies |
| G | Region | Text | North, South, East, West (the customer's region) |
| H | SalesRep | Text | 8 reps, 2 per region |
| I | Quantity | Number | Units ordered |
| J | UnitPrice | Currency | Price per unit at the time of the order |
| K | Discount | Percent | 0 %, 5 %, 10 % or 15 % (stored as 0–0.15) |
| L | Revenue | Currency | `Quantity × UnitPrice × (1 − Discount)`, rounded to cents |
| M | PaymentMethod | Text | Credit Card, Bank Transfer, PayPal, Cash |
| N | OrderStatus | Text | Delivered, Shipped, Cancelled, Returned |

Key figures: total revenue **$908,507.15**, 6,695 units, 200 distinct customers.

### Customers (`customer_data.csv`) — 200 rows, A:J
CustomerID (`C0001`…), CustomerName (First Last), Email, Phone (`(312) 555-0199` format), City, Region, Segment (Consumer / Corporate / Small Business), JoinDate, Age, Gender.

### Products (`product_data.csv`) — 39 rows, A:H
ProductID (`P001`…), ProductName, Category, SubCategory, UnitPrice, UnitCost, Supplier, LaunchDate.

### Targets (`sales_targets.csv`) — 8 rows, A:N
SalesRep, Region, then one column per month **Jan … Dec** with the monthly revenue target. Deliberately "wide" so you can practise HLOOKUP, two-way INDEX/MATCH and Power Query *Unpivot*.

### Employees (`employee_data.csv`) — 150 rows, A:N

| Col | Column | Description |
|---|---|---|
| A | EmployeeID | `E1001` … `E1150` |
| B–C | FirstName, LastName | |
| D | Gender | Male / Female |
| E | Department | Sales, Marketing, Finance, HR, IT, Operations |
| F | JobTitle | Three levels per department |
| G | HireDate | 2012–2025 |
| H | DateOfBirth | |
| I | Location | New York, Chicago, Houston, Seattle |
| J | Salary | Annual salary (USD) |
| K | PerformanceRating | 1 (low) – 5 (excellent) |
| L | Status | Active / Resigned |
| M | ExitDate | Filled only for resigned employees (blank otherwise) |
| N | Email | A few are intentionally **blank** (data-quality practice) |

### Payroll (`payroll_data.csv`) — 378 rows, A:K
PayrollID, EmployeeID, PayPeriod (month-end date Oct/Nov/Dec 2025), BaseMonthly (= Salary/12), HousingAllowance, TransportAllowance, OvertimeHours, OvertimeRate (per hour), Bonus, TaxDeduction, OtherDeductions. *Gross and net pay are left for you to calculate.*

### Inventory (`inventory_data.csv`) — 39 rows, A:H
ProductID, Warehouse, OpeningStock, StockIn, StockOut (= units sold in Sales), ReorderLevel, LeadTimeDays, LastRestockDate. *Closing stock = Opening + In − Out* is left for you to calculate; several products are below their reorder level on purpose.

### Expenses (`finance_data.csv`) — 600 rows, A:I
ExpenseID, Date, Department, Category (Travel, Software, Office Supplies, Utilities, Marketing, Training), Vendor, Amount, PaymentMode, SubmittedBy (EmployeeID), Status (Approved / Pending / Rejected).

### Budget (`department_budget.csv`) — 36 rows, A:C
Department, Category, AnnualBudget — one row per department × expense category. Combine with Expenses for budget-vs-actual analysis.

### Students (`student_data.csv`) — 120 rows, A:K
StudentID, StudentName, Gender, Class (10-A / 10-B / 10-C), DateOfBirth, Math, Science, English, History, Computer (scores 0–100), Attendance (fraction 0–1).

### Transactions (`customer_transactions.csv`) — 800 rows, A:G
TransactionID, CustomerID, TransactionDate, Channel (Online / In-Store / Mobile App), Amount (refunds are negative), PaymentType, TransactionType (Purchase / Refund). Some customers have no transactions (e.g. `C0109`).

### Lookup tables
| Table | Columns | Note |
|---|---|---|
| GradeScale | MinScore, Grade, GPA, Remark | Sorted ascending → use approximate match |
| TaxBrackets | AnnualIncomeFrom, TaxRate | Simplified flat rate per band |
| Commission | SalesFrom, CommissionRate | |
| Holidays | Date, Holiday | US federal holidays 2025 |

### MessyContacts (`messy_customer_contacts.csv`) — 65 rows, A:F
RawName, RawEmail, RawPhone, RawCity, SignupDate, Plan. Problems included **on purpose**: extra/double spaces, mixed upper/lower case, `Last, First` names, five phone formats, dates stored as text in three formats, inconsistent plan names (`basic`, `BASIC`, `premium `), blank plans and **5 exact duplicate rows**.

### PersonalExpenses (`personal_expenses.csv`) — 276 rows, A:F
Date, Description, Category, Type (Income / Expense), Amount, PaymentMethod — a full year of personal finances for the expense-tracker project.

## Regenerating the data

The data was generated by a seeded script so it is reproducible. If you modify the datasets, rerun the solution checks: each level's solution workbook recalculates from its own copy of the data, so results update automatically when you open it in Excel.

## Tips for using the datasets

- Always work on a **copy** of the workbook so you can start over.
- In CSV files, dates are stored as ISO text (`2025-01-31`). Excel converts them automatically when you open the CSV on most systems; Power Query lets you control the conversion.
- Ranges in the exercises use fixed addresses (e.g. `Sales!L2:L1001`). After you learn [Excel Tables](../data-analysis/03_excel_tables.md), try rewriting the formulas with structured references such as `tblSales[Revenue]`.
