# Date Calculations — DATEDIF, EDATE, EOMONTH, YEARFRAC

[⬅ Previous: Date basics](01_date_basics.md) · [Level 5 overview](README.md) · [Next: Working days & weeks ➡](03_workdays_and_weeks.md)

## DATEDIF — complete years, months or days between two dates

```excel
DATEDIF(start_date, end_date, unit)
```

| unit | Returns | Example: 12-Jun-1985 → 31-Dec-2025 |
|---|---|---|
| `"y"` | complete years | 40 |
| `"m"` | complete months | 486 |
| `"d"` | days | 14,812 |
| `"ym"` | months after the complete years | 6 |
| `"md"` | days after the complete months (unreliable in edge cases) | 19 |
| `"yd"` | days after the complete years | 202 |

DATEDIF is a **hidden** compatibility function: it does not appear in AutoComplete or the Insert Function dialog, but it works in every Excel version. `start_date` must be ≤ `end_date`, otherwise `#NUM!`.

### Age and tenure

```excel
=DATEDIF(H2,DATE(2025,12,31),"y")                                         age (Employees)
=DATEDIF(G2,TODAY(),"y")                                                  tenure in years today
=DATEDIF(G2,DATE(2025,12,31),"y")&" yrs "&DATEDIF(G2,DATE(2025,12,31),"ym")&" mths"   10 yrs 11 mths
```

## EDATE — same day n months later/earlier

```excel
EDATE(start_date, months)
```

```excel
=EDATE(G2,6)            probation end (6 months after hire)
=EDATE(H2,65*12)        65th birthday (retirement)
=EDATE(DATE(2025,1,31),1)   28-Feb-2025 — EDATE handles short months
=EDATE(B2,-3)           3 months earlier
```

## EOMONTH — end of month

```excel
EOMONTH(start_date, months)
```

```excel
=EOMONTH(B2,0)          last day of the same month
=EOMONTH(B2,1)          last day of next month (payment terms "end of next month")
=EOMONTH(B2,-1)+1       first day of the same month
=DAY(EOMONTH(B2,0))     number of days in the month
```

EOMONTH is ideal for month boundaries in SUMIFS:

```excel
=SUMIFS(Sales!L:L, Sales!B:B,">="&A2, Sales!B:B,"<="&EOMONTH(A2,0))
```

## YEARFRAC — fraction of a year

```excel
YEARFRAC(start_date, end_date, [basis])
```

basis: 0 = US 30/360 (default), **1 = actual/actual**, 2 = actual/360, 3 = actual/365, 4 = European 30/360.

```excel
=YEARFRAC(G2,DATE(2025,12,31),1)        10.93 years of service
=Salary*YEARFRAC(HireDate,DATE(2025,12,31),1)   pro-rata salary for a new joiner (if < 1 year)
=INT(YEARFRAC(DOB,TODAY(),1))           age (alternative to DATEDIF)
```

## Plain date arithmetic

| Question | Formula |
|---|---|
| Days between | `=C2-B2` |
| Due in 30 days | `=B2+30` |
| Overdue? | `=IF(TODAY()>D2,"Overdue","")` |
| Days overdue | `=MAX(0,TODAY()-D2)` |
| Days since last restock (31-Dec-2025) | `=DATE(2025,12,31)-H2` |
| Average delivery time | `=AVERAGE(C2:C1001-B2:B1001)` (365) or `=(SUM(C2:C1001)-SUM(B2:B1001))/COUNT(B2:B1001)` |

## Common mistakes

- `DATEDIF` with start > end → `#NUM!`.
- Using `/365` for ages → off by one around birthdays. Use DATEDIF or YEARFRAC(…,1).
- EDATE/EOMONTH results showing as numbers → apply a date format.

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

[Next: Working days & weeks ➡](03_workdays_and_weeks.md)
