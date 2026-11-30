# Working Days and Weeks — WORKDAY, NETWORKDAYS, WEEKDAY, WEEKNUM

[⬅ Previous: Date calculations](02_date_calculations.md) · [Level 5 overview](README.md) · [Next level: Lookup functions ➡](../lookup-functions/README.md)

## WORKDAY — add working days

```excel
WORKDAY(start_date, days, [holidays])
WORKDAY.INTL(start_date, days, [weekend], [holidays])
```

Skips Saturdays, Sundays and any dates in the `holidays` range.

```excel
=WORKDAY(B2,5,Holidays!$A$2:$A$12)       expected delivery: 5 working days after the order
=WORKDAY(B2,-3)                          3 working days before
=WORKDAY(EOMONTH(B2,0)+1,-1)             last working day of the month
```

Example: an order on Wed 1-Jan-2025 (a holiday itself) + 5 working days → **Wed 8-Jan-2025**.

## NETWORKDAYS — count working days between two dates

```excel
NETWORKDAYS(start_date, end_date, [holidays])
NETWORKDAYS.INTL(start_date, end_date, [weekend], [holidays])
```

Counts **both** start and end dates if they are working days.

```excel
=NETWORKDAYS(DATE(2025,1,1),DATE(2025,12,31),Holidays!A2:A12)     → 250 working days in 2025
=NETWORKDAYS(B2,C2,Holidays!$A$2:$A$12)                            working days to ship
```

### Different weekends (.INTL)

| weekend code | Weekend days |
|---|---|
| 1 (default) | Saturday, Sunday |
| 7 | Friday, Saturday |
| 11 | Sunday only |
| `"0000011"` | string: Mon…Sun, 1 = weekend |

```excel
=NETWORKDAYS.INTL(A2,B2,7)       Friday–Saturday weekend
=WORKDAY.INTL(A2,10,"0000001")   6-day working week (Sunday off)
```

## WEEKDAY — which day of the week?

```excel
WEEKDAY(serial_number, [return_type])
```

| return_type | Numbering |
|---|---|
| 1 (default) | Sunday = 1 … Saturday = 7 |
| **2** | **Monday = 1 … Sunday = 7** (recommended) |
| 3 | Monday = 0 … Sunday = 6 |

```excel
=WEEKDAY(B2,2)                                 3 for a Wednesday
=IF(WEEKDAY(B2,2)>5,"Weekend","Weekday")
=TEXT(B2,"ddd")                                Wed (the name, as text)
=CHOOSE(WEEKDAY(B2,2),"Mon","Tue","Wed","Thu","Fri","Sat","Sun")
=SUMPRODUCT(--(WEEKDAY(Sales!B2:B1001,2)>5))   number of weekend orders
```

## WEEKNUM and ISOWEEKNUM

```excel
WEEKNUM(serial_number, [return_type])   return_type 1 = weeks start Sunday, 2 = Monday
ISOWEEKNUM(date)                        ISO 8601 week (used in Europe; week 1 contains the first Thursday)
```

`=WEEKNUM(DATE(2025,7,26),2)` → 30. Be aware that WEEKNUM and ISOWEEKNUM can differ around New Year.

## Real-world applications

| Scenario | Formula |
|---|---|
| SLA due date (3 working days) | `=WORKDAY(received,3,holidays)` |
| Working days in a month (capacity) | `=NETWORKDAYS(DATE(2025,m,1),EOMONTH(DATE(2025,m,1),0),holidays)` |
| Payroll date = last working day | `=WORKDAY(EOMONTH(date,0)+1,-1,holidays)` |
| Next restock (lead time in working days) | `=WORKDAY(LastRestockDate,LeadTimeDays,holidays)` |
| Weekly report grouping | `=WEEKNUM(date,2)` |

## Common mistakes

- Holiday list containing text dates → ignored silently. Make sure the Holidays column is real dates.
- Forgetting `$` on the holidays range when copying down.
- Assuming NETWORKDAYS excludes the start date — it includes it.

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

🎉 **Level 5 complete!** Continue with [Level 6 – Lookup and reference functions](../lookup-functions/README.md).
