# Understanding Excel Formulas and Cell References

[⬅ Level 2 overview](README.md) · [Next: SUM, AVERAGE, COUNT… ➡](02_sum_average_min_max_count.md)

## What is a formula?

A **formula** is an instruction that calculates a value. Every formula **starts with an equals sign `=`**. Without it, Excel treats your entry as plain text.

```excel
=5+3            → 8          (constants only — rarely useful)
=I2*J2          → Quantity × UnitPrice of the order in row 2
=SUM(L2:L1001)  → a function adding a whole range
```

The cell shows the **result**; the formula bar shows the **formula**. Press `` Ctrl+` `` (backtick) to toggle *Show Formulas* for the whole sheet.

### Parts of a formula

```text
=ROUND( I2 * J2 * (1 - K2) , 2 )
 │      │   │         │      └── constant (argument)
 │      │   │         └── parentheses control the order
 │      │   └── operator
 │      └── cell reference
 └── function
```

## Arithmetic operators

| Operator | Meaning | Example | Result |
|---|---|---|---|
| `+` | Add | `=10+5` | 15 |
| `-` | Subtract / negate | `=10-5` | 5 |
| `*` | Multiply | `=10*5` | 50 |
| `/` | Divide | `=10/4` | 2.5 |
| `^` | Power | `=2^3` | 8 |
| `%` | Percent | `=200*15%` | 30 |
| `&` | Join text | `="Q"&1` | Q1 |
| `= <> > < >= <=` | Compare (returns TRUE/FALSE) | `=L2>1000` | TRUE/FALSE |

### Order of operations (precedence)

Excel calculates in this order: **( ) → negation → % → ^ → * and / → + and - → & → comparisons**. When in doubt, add parentheses.

```excel
=2+3*4      → 14   (multiplication first)
=(2+3)*4    → 20
=10-2^2     → 6
```

## Step-by-step: your first formulas on real data

On the **Sales** sheet:

1. Click **O1** and type the header `GrossValue`.
2. Click **O2**, type `=` then *click* I2, type `*`, *click* J2 → `=I2*J2` → **Enter**. Result: `402.61` (19 × 21.19).
3. Click O2 again and **double-click the fill handle** — the formula is copied to all 1,000 rows.
4. Click O3: its formula is `=I3*J3`. Excel adjusted the references automatically.

## Relative, absolute and mixed references

<a id="relative-absolute-and-mixed-references"></a>

When a formula is copied, Excel shifts its references by the same distance it was moved. That behaviour is controlled with **`$` signs**.

| Type | Written | When copied down | When copied right | Use for |
|---|---|---|---|---|
| **Relative** | `L2` | L3, L4… | M2, N2… | Row-by-row calculations |
| **Absolute** | `$L$2` | stays `$L$2` | stays `$L$2` | A fixed input: total, tax rate, exchange rate |
| **Mixed (column locked)** | `$L2` | $L3, $L4… | stays `$L2` | Grid formulas reading a fixed column |
| **Mixed (row locked)** | `L$2` | stays `L$2` | M$2, N$2… | Grid formulas reading a fixed row |

Press **F4** with the cursor on a reference to cycle through `L2 → $L$2 → L$2 → $L2 → L2`.

### Example 1 — absolute: share of total revenue

```excel
Q2: =L2/SUM($L$2:$L$1001)
```

`L2` moves down with each row; the total range is locked. Copying without `$` would give `=L3/SUM(L3:L1002)` in the next row — a wrong (shrinking) total.

### Example 2 — mixed: discount price matrix

Prices in B2:B6, discount rates in C1:F1. One formula in C2, copied across and down:

```excel
C2: =$B2*(1-C$1)
```

| | C (0%) | D (5%) | E (10%) | F (15%) |
|---|---|---|---|---|
| Price in B2 | `=$B2*(1-C$1)` | `=$B2*(1-D$1)` | `=$B2*(1-E$1)` | `=$B2*(1-F$1)` |
| Price in B3 | `=$B3*(1-C$1)` | … | … | … |

## Referencing other sheets and workbooks

```excel
=Products!E2                     another sheet
='Sales 2025'!L2                 sheet name with spaces → single quotes
=SUM(January:March!B5)           3-D reference: B5 on every sheet from January to March
=[Budget.xlsx]Summary!$B$4       another workbook (external link)
```

Easiest method: type `=`, then click the other sheet and the cell, then press Enter.

## Formula-building tips

- **Point, don't type**: click cells while building formulas to avoid typos.
- **Use the Insert Function button `fx`** next to the formula bar for a guided dialog.
- **Formula AutoComplete**: type `=SU` and pick from the list with `Tab`.
- **Function ScreenTip**: shows the arguments as you type; click an argument name to select it.
- **Calculation mode**: Formulas → Calculation Options should be **Automatic**. If results don't update, someone switched it to Manual (press `F9` to recalculate).

## Common mistakes

| Mistake | Symptom | Fix |
|---|---|---|
| Forgetting `=` | Formula shows as text | Add `=` at the start |
| Missing `$` on a fixed input | Wrong results further down | Lock with `F4` |
| Circular reference (formula refers to itself) | Warning, 0 result | Formulas → Error Checking → Circular References |
| Number stored as text | Formula returns #VALUE! or ignores it | Convert with `VALUE` or *Convert to Number* |
| Hard-coding values (`=L2*1.08`) | Hard to update | Put 1.08 in a labelled cell and reference it |

## Real-world uses

Line totals on invoices, margin calculations, currency conversion with one fixed rate cell, percentages of total, price grids, commission tables.

## Practice

<!-- EXERCISES:k1 -->
Exercises for this topic — [Formulas, Operators & Cell References](../../exercises/basic/01_formulas_references.md) (10 exercises):

- [EX033 · Operator precedence](../../exercises/basic/01_formulas_references.md#ex033) ⭐ — [solution](../../solutions/basic/EX033_operator_precedence.md)
- [EX034 · Calculate gross order value](../../exercises/basic/01_formulas_references.md#ex034) ⭐ — [solution](../../solutions/basic/EX034_calculate_gross_order_value.md)
- [EX035 · Recalculate revenue after discount](../../exercises/basic/01_formulas_references.md#ex035) ⭐ — [solution](../../solutions/basic/EX035_recalculate_revenue_after_discount.md)
- [EX036 · Profit per unit and margin %](../../exercises/basic/01_formulas_references.md#ex036) ⭐ — [solution](../../solutions/basic/EX036_profit_per_unit_and_margin.md)
- [EX037 · Closing stock in inventory](../../exercises/basic/01_formulas_references.md#ex037) ⭐ — [solution](../../solutions/basic/EX037_closing_stock_in_inventory.md)
- [EX038 · Share of total revenue (absolute reference)](../../exercises/basic/01_formulas_references.md#ex038) ⭐⭐ — [solution](../../solutions/basic/EX038_share_of_total_revenue_absolute_reference.md)
- [EX039 · Discount price matrix (mixed references)](../../exercises/basic/01_formulas_references.md#ex039) ⭐⭐⭐ — [solution](../../solutions/basic/EX039_discount_price_matrix_mixed_references.md)
- [EX040 · Monthly gross pay](../../exercises/basic/01_formulas_references.md#ex040) ⭐⭐ — [solution](../../solutions/basic/EX040_monthly_gross_pay.md)
- [EX041 · Monthly net pay](../../exercises/basic/01_formulas_references.md#ex041) ⭐⭐ — [solution](../../solutions/basic/EX041_monthly_net_pay.md)
- [EX042 · Reference another worksheet](../../exercises/basic/01_formulas_references.md#ex042) ⭐ — [solution](../../solutions/basic/EX042_reference_another_worksheet.md)
<!-- /EXERCISES -->

[Next: SUM, AVERAGE, COUNT… ➡](02_sum_average_min_max_count.md)
