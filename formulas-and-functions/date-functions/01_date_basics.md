# How Dates Work — TODAY, NOW, DATE, DAY, MONTH, YEAR

[⬅ Level 5 overview](README.md) · [Next: Date calculations ➡](02_date_calculations.md)

## Dates are serial numbers

Excel stores every date as the number of days since **1-Jan-1900** (day 1). Times are **fractions** of a day.

| You see | Excel stores |
|---|---|
| 1-Jan-1900 | 1 |
| 1-Jan-2025 | 45658 |
| 31-Dec-2025 | 46022 |
| 12:00 (noon) | 0.5 |
| 06:00 | 0.25 |
| 1-Jan-2025 18:00 | 45658.75 |

Change any date cell's format to *General* to see its serial number. This is why:

```excel
=C2-B2          days between order and ship date          → 4
=B2+30          30 days after the order date
=B2+7*4         4 weeks later
=NOW()-TODAY()  the time of day as a fraction
```

> Format the result of a subtraction as **Number/General**; otherwise Excel may display `4` as `04-Jan-1900`.

## TODAY and NOW

```excel
TODAY()   current date (no time)
NOW()     current date + time
```

Both are **volatile**: they update whenever the workbook recalculates. To insert a **fixed** timestamp press `Ctrl+;` (date) or `Ctrl+Shift+;` (time).

```excel
=TODAY()-B2                              days since the order
=DATE(YEAR(TODAY()),12,31)-TODAY()       days left in the current year
```

## DATE — build a date safely

```excel
DATE(year, month, day)
```

Always build dates in formulas with DATE rather than typing them as text — it works in every regional setting.

```excel
=DATE(2025,7,15)          15-Jul-2025
=DATE(2025,13,1)          1-Jan-2026   (month 13 rolls over)
=DATE(2025,3,0)           28-Feb-2025  (day 0 = last day of the previous month)
=DATE(YEAR(B2),MONTH(B2),1)    first day of the order's month
```

## YEAR, MONTH, DAY — split a date

```excel
YEAR(date)   MONTH(date)   DAY(date)
```

| Order date | `YEAR` | `MONTH` | `DAY` |
|---|---|---|---|
| 26-Jul-2025 | 2025 | 7 | 26 |

### Derived columns for reporting

| Column | Formula | Example |
|---|---|---|
| Month name | `=TEXT(B2,"mmmm")` | July |
| Short month | `=TEXT(B2,"mmm")` | Jul |
| Quarter | `="Q"&ROUNDUP(MONTH(B2)/3,0)` | Q3 |
| Year-month key | `=TEXT(B2,"yyyy-mm")` | 2025-07 |
| Fiscal year (July start) | `="FY"&(YEAR(B2)+(MONTH(B2)>=7))` | FY2026 |

## TIME, HOUR, MINUTE, SECOND

```excel
=TIME(14,30,0)          14:30
=HOUR(A2)  =MINUTE(A2)
=(B2-A2)*24             hours between two date-times
```

Use the format `[h]:mm` for durations over 24 hours (timesheets).

## Common mistakes

- **Text dates** (left-aligned): `"01/24/2024"` typed in a day/month system is text, not a date. Convert with DATEVALUE or Power Query.
- **Comparing with typed text**: `=B2>"30/06/2025"` → wrong. Use `B2>DATE(2025,6,30)`.
- **US vs European order**: `03/04/2025` is 4-Mar in the US and 3-Apr in Europe. Prefer `yyyy-mm-dd` or `dd-mmm-yyyy`.
- **The 1900 leap-year bug**: Excel thinks 29-Feb-1900 existed — only matters for dates before March 1900.

## Practice

<!-- EXERCISES:i5 -->
Exercises for this topic — [Date & Time Functions](../../exercises/intermediate/05_date_functions.md) (20 exercises):

- [EX140 · Today, now and days left in the year](../../exercises/intermediate/05_date_functions.md#ex140) ⭐ — [solution](../../solutions/intermediate/EX140_today_now_and_days_left_in_the_year.md)
- [EX141 · Build a date from parts](../../exercises/intermediate/05_date_functions.md#ex141) ⭐ — [solution](../../solutions/intermediate/EX141_build_a_date_from_parts.md)
- [EX142 · Year, month, day columns](../../exercises/intermediate/05_date_functions.md#ex142) ⭐ — [solution](../../solutions/intermediate/EX142_year_month_day_columns.md)
- [EX143 · Month name and quarter](../../exercises/intermediate/05_date_functions.md#ex143) ⭐⭐ — [solution](../../solutions/intermediate/EX143_month_name_and_quarter.md)
- [EX144 · Delivery time in days](../../exercises/intermediate/05_date_functions.md#ex144) ⭐⭐ — [solution](../../solutions/intermediate/EX144_delivery_time_in_days.md)
- [EX145 · Employee age with DATEDIF](../../exercises/intermediate/05_date_functions.md#ex145) ⭐ — [solution](../../solutions/intermediate/EX145_employee_age_with_datedif.md)
- [EX146 · Tenure as years and months](../../exercises/intermediate/05_date_functions.md#ex146) ⭐⭐ — [solution](../../solutions/intermediate/EX146_tenure_as_years_and_months.md)
- [EX147 · Probation end date](../../exercises/intermediate/05_date_functions.md#ex147) ⭐ — [solution](../../solutions/intermediate/EX147_probation_end_date.md)
- [EX148 · Payment due at end of next month](../../exercises/intermediate/05_date_functions.md#ex148) ⭐ — [solution](../../solutions/intermediate/EX148_payment_due_at_end_of_next_month.md)
- [EX149 · Expected delivery in working days](../../exercises/intermediate/05_date_functions.md#ex149) ⭐⭐ — [solution](../../solutions/intermediate/EX149_expected_delivery_in_working_days.md)
- [EX150 · Working days in 2025](../../exercises/intermediate/05_date_functions.md#ex150) ⭐ — [solution](../../solutions/intermediate/EX150_working_days_in_2025.md)
- [EX151 · Working days to ship](../../exercises/intermediate/05_date_functions.md#ex151) ⭐⭐ — [solution](../../solutions/intermediate/EX151_working_days_to_ship.md)
- [EX152 · Weekend orders](../../exercises/intermediate/05_date_functions.md#ex152) ⭐⭐ — [solution](../../solutions/intermediate/EX152_weekend_orders.md)
- [EX153 · Week number](../../exercises/intermediate/05_date_functions.md#ex153) ⭐ — [solution](../../solutions/intermediate/EX153_week_number.md)
- [EX154 · Years of service as a decimal](../../exercises/intermediate/05_date_functions.md#ex154) ⭐⭐ — [solution](../../solutions/intermediate/EX154_years_of_service_as_a_decimal.md)
- [EX155 · Orders in November](../../exercises/intermediate/05_date_functions.md#ex155) ⭐⭐ — [solution](../../solutions/intermediate/EX155_orders_in_november.md)
- [EX156 · Days since last restock](../../exercises/intermediate/05_date_functions.md#ex156) ⭐⭐ — [solution](../../solutions/intermediate/EX156_days_since_last_restock.md)
- [EX157 · Retirement date](../../exercises/intermediate/05_date_functions.md#ex157) ⭐⭐ — [solution](../../solutions/intermediate/EX157_retirement_date.md)
- [EX158 · December work anniversaries](../../exercises/intermediate/05_date_functions.md#ex158) ⭐⭐⭐ — [solution](../../solutions/intermediate/EX158_december_work_anniversaries.md)
- [EX159 · Fiscal year starting in July](../../exercises/intermediate/05_date_functions.md#ex159) ⭐⭐⭐ — [solution](../../solutions/intermediate/EX159_fiscal_year_starting_in_july.md)
<!-- /EXERCISES -->

[Next: Date calculations ➡](02_date_calculations.md)
