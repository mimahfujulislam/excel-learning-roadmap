# Level 5 — Date and Time Functions

[⬅ Formulas overview](../README.md) · [⬅ Level 4](../text-functions/README.md) · [Next level: Lookup functions ➡](../lookup-functions/README.md)

Deadlines, ages, tenure, delivery times, month-end reporting, working-day schedules — dates are everywhere in business. Once you understand that **a date is just a number**, all of these become simple arithmetic.

## Lessons

| # | Lesson | Functions |
|---|---|---|
| 1 | [How dates work + building and splitting dates](01_date_basics.md) | serial numbers, TODAY, NOW, DATE, DAY, MONTH, YEAR, TIME |
| 2 | [Date calculations](02_date_calculations.md) | DATEDIF, EDATE, EOMONTH, YEARFRAC, date arithmetic |
| 3 | [Working days and weeks](03_workdays_and_weeks.md) | WORKDAY, NETWORKDAYS (+ .INTL), WEEKDAY, WEEKNUM, ISOWEEKNUM |

## A fixed "as-of" date

Many exercises calculate ages and tenure **as of 31-Dec-2025** with `DATE(2025,12,31)` so that everyone gets the same verified answers. In real reports you would use `TODAY()` instead.

## Exercises

[Date-function exercises](../../exercises/intermediate/05_date_functions.md) — using Sales, Employees, Inventory and the Holidays table.

## Quick reference

| Function | Syntax | Example | Result |
|---|---|---|---|
| TODAY | `TODAY()` | `=TODAY()` | current date |
| NOW | `NOW()` | `=NOW()` | current date and time |
| DATE | `DATE(y,m,d)` | `=DATE(2025,7,15)` | 15-Jul-2025 |
| YEAR / MONTH / DAY | `YEAR(date)` | `=MONTH(DATE(2025,7,15))` | 7 |
| DATEDIF | `DATEDIF(start,end,unit)` | `=DATEDIF(DATE(1985,6,12),DATE(2025,12,31),"y")` | 40 |
| EDATE | `EDATE(start,months)` | `=EDATE(DATE(2025,1,31),1)` | 28-Feb-2025 |
| EOMONTH | `EOMONTH(start,months)` | `=EOMONTH(DATE(2025,1,15),0)` | 31-Jan-2025 |
| WORKDAY | `WORKDAY(start,days,[holidays])` | `=WORKDAY(DATE(2025,1,1),5,Holidays!A2:A12)` | 08-Jan-2025 |
| NETWORKDAYS | `NETWORKDAYS(start,end,[holidays])` | `=NETWORKDAYS(DATE(2025,1,1),DATE(2025,12,31),Holidays!A2:A12)` | 250 |
| WEEKDAY | `WEEKDAY(date,[type])` | `=WEEKDAY(DATE(2025,1,1),2)` | 3 (Wednesday) |
| WEEKNUM | `WEEKNUM(date,[type])` | `=WEEKNUM(DATE(2025,7,26),2)` | 30 |
| YEARFRAC | `YEARFRAC(start,end,[basis])` | `=YEARFRAC(DATE(2025,1,1),DATE(2025,7,1),1)` | ≈0.50 |
