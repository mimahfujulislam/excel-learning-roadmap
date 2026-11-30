# PRODUCT, ROUND, ROUNDUP, ROUNDDOWN, INT and MOD

[⬅ Previous: SUM, AVERAGE…](02_sum_average_min_max_count.md) · [Level 2 overview](README.md) · [Next: SUBTOTAL & errors ➡](04_subtotal_and_errors.md)

## PRODUCT

```excel
PRODUCT(number1, [number2], …)
```

Multiplies all its arguments. `=PRODUCT(I2, J2, 1-K2)` is the same as `=I2*J2*(1-K2)`. Useful for multiplying a whole range: `=PRODUCT(B2:B6)`. Empty cells and text are ignored (unlike `*`, which treats an empty cell as 0).

## ROUND, ROUNDUP, ROUNDDOWN

```excel
ROUND(number, num_digits)
ROUNDUP(number, num_digits)
ROUNDDOWN(number, num_digits)
```

| num_digits | Rounds to | `ROUND(1234.567, d)` | `ROUNDUP` | `ROUNDDOWN` |
|---|---|---|---|---|
| 2 | hundredths (cents) | 1234.57 | 1234.57 | 1234.56 |
| 1 | tenths | 1234.6 | 1234.6 | 1234.5 |
| 0 | whole number | 1235 | 1235 | 1234 |
| -1 | tens | 1230 | 1240 | 1230 |
| -2 | hundreds | 1200 | 1300 | 1200 |
| -3 | thousands | 1000 | 2000 | 1000 |

- **ROUND** follows the usual rule (5 and above rounds up).
- **ROUNDUP** always rounds **away from zero** — use it for "how many boxes/buses/rooms do I need?".
- **ROUNDDOWN** always rounds **toward zero** — "how many *full* boxes can I fill?".

### Rounding vs formatting

Formatting a cell to show 2 decimals does **not** change the value. Example: three items of 0.333 formatted to 2 decimals show 0.33 each, but their SUM shows 1.00 — not 0.99. In financial reports, round each calculated line with `ROUND(...,2)` so totals match what readers see.

## INT

```excel
INT(number)
```

Rounds **down** to the nearest integer. `INT(8.9)` = 8, but `INT(-8.9)` = **-9** (down = more negative). For positive numbers INT = ROUNDDOWN(x,0). Classic use — age in whole years:

```excel
=INT((DATE(2025,12,31)-H2)/365.25)
```

(Level 5 shows the more precise [DATEDIF](../date-functions/02_date_calculations.md).)

## MOD

```excel
MOD(number, divisor)
```

Returns the **remainder** after division.

| Formula | Result | Why |
|---|---|---|
| `=MOD(19,6)` | 1 | 19 = 3×6 + **1** |
| `=MOD(12,2)` | 0 | even number |
| `=MOD(7,2)` | 1 | odd number |
| `=MOD(ROW(),2)` | 0/1 alternating | used to shade every other row |
| `=MOD(26,8)` | 2 | 26 overtime hours = 3 days of 8 h + **2** h |

### Step-by-step: packing an order (Sales sheet)

Office supplies ship in boxes of 6. For an order with Quantity 19:

| Question | Formula | Result |
|---|---|---|
| Boxes needed | `=ROUNDUP(I2/6,0)` | 4 |
| Full boxes | `=ROUNDDOWN(I2/6,0)` or `=INT(I2/6)` | 3 |
| Units left over | `=MOD(I2,6)` | 1 |

## Related functions

`MROUND(number, multiple)` (round to the nearest 5, 0.25…), `CEILING.MATH` / `FLOOR.MATH` (round up/down to a multiple), `TRUNC` (cut decimals), `ABS` (remove the sign), `SQRT`, `POWER`.

## Common mistakes

- **`ROUND(A1)` without num_digits** — the second argument is required.
- **Using INT on negative numbers** when you meant "drop the decimals" — use TRUNC.
- **Rounding too early** in a chain of calculations — round the final result, not every intermediate step (unless the business rule says so, e.g. tax per line).

## Practice

<!-- EXERCISES:k3 -->
Exercises for this topic — [PRODUCT, ROUND, ROUNDUP, ROUNDDOWN, INT, MOD](../../exercises/basic/03_rounding_math.md) (9 exercises):

- [EX056 · Revenue with PRODUCT](../../exercises/basic/03_rounding_math.md#ex056) ⭐ — [solution](../../solutions/basic/EX056_revenue_with_product.md)
- [EX057 · Round the average order value](../../exercises/basic/03_rounding_math.md#ex057) ⭐ — [solution](../../solutions/basic/EX057_round_the_average_order_value.md)
- [EX058 · Boxes needed (ROUNDUP)](../../exercises/basic/03_rounding_math.md#ex058) ⭐ — [solution](../../solutions/basic/EX058_boxes_needed_roundup.md)
- [EX059 · Full boxes only (ROUNDDOWN) and leftovers (MOD)](../../exercises/basic/03_rounding_math.md#ex059) ⭐⭐ — [solution](../../solutions/basic/EX059_full_boxes_only_rounddown_and_leftovers_mod.md)
- [EX060 · Employee age in whole years (INT)](../../exercises/basic/03_rounding_math.md#ex060) ⭐⭐ — [solution](../../solutions/basic/EX060_employee_age_in_whole_years_int.md)
- [EX061 · Even or odd quantities (MOD)](../../exercises/basic/03_rounding_math.md#ex061) ⭐⭐ — [solution](../../solutions/basic/EX061_even_or_odd_quantities_mod.md)
- [EX062 · Round prices to .99 endings](../../exercises/basic/03_rounding_math.md#ex062) ⭐⭐ — [solution](../../solutions/basic/EX062_round_prices_to_99_endings.md)
- [EX063 · Average salary to the nearest thousand](../../exercises/basic/03_rounding_math.md#ex063) ⭐ — [solution](../../solutions/basic/EX063_average_salary_to_the_nearest_thousand.md)
- [EX064 · Overtime hours to days and hours](../../exercises/basic/03_rounding_math.md#ex064) ⭐⭐⭐ — [solution](../../solutions/basic/EX064_overtime_hours_to_days_and_hours.md)
<!-- /EXERCISES -->

[Next: SUBTOTAL & errors ➡](04_subtotal_and_errors.md)
