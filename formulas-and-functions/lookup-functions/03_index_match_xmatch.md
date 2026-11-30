# INDEX, MATCH, INDEX + MATCH and XMATCH

[⬅ Previous: XLOOKUP](02_xlookup.md) · [Level 6 overview](README.md) · [Next: CHOOSE, OFFSET, INDIRECT ➡](04_choose_offset_indirect.md)

INDEX/MATCH is the most flexible lookup that works in **every** Excel version. It is two simple functions combined.

## INDEX — "give me the value at position n"

```excel
INDEX(array, row_num, [column_num])
```

```excel
=INDEX(Products!B2:B40,10)          10th product name → InkJet Color Printer
=INDEX(Products!A2:H40,5,5)         row 5, column 5 of the block → 354.99
=INDEX(Targets!C2:N9,7,10)          row 7 (Grace Liu), column 10 (Oct) → 12,500
```

## MATCH — "at which position is this value?"

```excel
MATCH(lookup_value, lookup_array, [match_type])
```

| match_type | Meaning | Data must be |
|---|---|---|
| **0** | exact match | any order |
| 1 (default!) | largest value ≤ lookup_value | sorted ascending |
| -1 | smallest value ≥ lookup_value | sorted descending |

```excel
=MATCH("Ergonomic Office Chair",Products!B2:B40,0)     → 21
=MATCH("Oct",Targets!C1:N1,0)                          → 10
```

> Always write the `0` for exact matches — the default is approximate.

## INDEX + MATCH together

MATCH finds the **row**, INDEX returns the value from that row of any column:

```excel
=INDEX(return_column, MATCH(lookup_value, lookup_column, 0))
```

### Examples

```excel
=INDEX(Products!$B$2:$B$40,MATCH(E2,Products!$A$2:$A$40,0))                product name for an order
=INDEX(Products!A2:A40,MATCH("Standing Desk Electric",Products!B2:B40,0))  look LEFT → P024
=L2-I2*INDEX(Products!$F$2:$F$40,MATCH(E2,Products!$A$2:$A$40,0))          order profit
```

### Step-by-step: unit cost into Sales

1. `Sales!P1` = `UnitCost`.
2. P2: `=INDEX(Products!$F$2:$F$40,MATCH(E2,Products!$A$2:$A$40,0))`
3. Read it as: *find E2 in the ID column → that's position 35 → return position 35 of the cost column.*
4. Copy down. Inserting columns into Products never breaks it, because both ranges are separate.

## Two-way lookup: INDEX + MATCH + MATCH

```excel
=INDEX(Targets!C2:N9, MATCH("Grace Liu",Targets!A2:A9,0), MATCH("Oct",Targets!C1:N1,0))   → 12,500
```

Replace the literals with cells (`$B$1` for the rep, `C$3` for the month) to build a dynamic report or [dynamic chart](../../visualization/02_advanced_charts.md#dynamic-charts).

## XMATCH (Microsoft 365 / 2021+)

```excel
XMATCH(lookup_value, lookup_array, [match_mode], [search_mode])
```

Like MATCH but **exact by default**, supports wildcards (`match_mode 2`) and searching from the end (`search_mode -1`):

```excel
=XMATCH("Sep",Targets!C1:N1)                        → 9
=XMATCH("Henry Walsh",Sales!H2:H1001,0,-1)          position of Henry's last order
```

## INDEX/MATCH vs VLOOKUP vs XLOOKUP

| | VLOOKUP | INDEX/MATCH | XLOOKUP |
|---|---|---|---|
| Works in Excel 2010–2019 | ✅ | ✅ | ❌ |
| Look left | ❌ | ✅ | ✅ |
| Safe when inserting columns | ❌ | ✅ | ✅ |
| Two-way lookup | awkward | ✅ | ✅ (nested) |
| Easy to read | ✅ | medium | ✅ |

## Common mistakes

- Forgetting `0` in MATCH.
- Return range and lookup range starting on different rows (`B2:B40` vs `A1:A40`) → results off by one.
- Swapping row and column numbers in a two-way INDEX.

## Practice

<!-- EXERCISES:i6 -->
Exercises for this topic — [Lookup & Reference Functions](../../exercises/intermediate/06_lookup_functions.md) (21 exercises):

- [EX160 · Product name for each order](../../exercises/intermediate/06_lookup_functions.md#ex160) ⭐ — [solution](../../solutions/intermediate/EX160_product_name_for_each_order.md)
- [EX161 · Customer name and segment](../../exercises/intermediate/06_lookup_functions.md#ex161) ⭐ — [solution](../../solutions/intermediate/EX161_customer_name_and_segment.md)
- [EX162 · Grade with approximate VLOOKUP](../../exercises/intermediate/06_lookup_functions.md#ex162) ⭐⭐ — [solution](../../solutions/intermediate/EX162_grade_with_approximate_vlookup.md)
- [EX163 · Commission rate by sales volume](../../exercises/intermediate/06_lookup_functions.md#ex163) ⭐⭐⭐ — [solution](../../solutions/intermediate/EX163_commission_rate_by_sales_volume.md)
- [EX164 · March target with HLOOKUP](../../exercises/intermediate/06_lookup_functions.md#ex164) ⭐⭐ — [solution](../../solutions/intermediate/EX164_march_target_with_hlookup.md)
- [EX165 · Product name with XLOOKUP](../../exercises/intermediate/06_lookup_functions.md#ex165) ⭐⭐ — [solution](../../solutions/intermediate/EX165_product_name_with_xlookup.md)
- [EX166 · XLOOKUP with a not-found message](../../exercises/intermediate/06_lookup_functions.md#ex166) ⭐⭐ — [solution](../../solutions/intermediate/EX166_xlookup_with_a_not_found_message.md)
- [EX167 · Look left: ID from product name](../../exercises/intermediate/06_lookup_functions.md#ex167) ⭐⭐ — [solution](../../solutions/intermediate/EX167_look_left_id_from_product_name.md)
- [EX168 · INDEX basics](../../exercises/intermediate/06_lookup_functions.md#ex168) ⭐ — [solution](../../solutions/intermediate/EX168_index_basics.md)
- [EX169 · MATCH basics](../../exercises/intermediate/06_lookup_functions.md#ex169) ⭐ — [solution](../../solutions/intermediate/EX169_match_basics.md)
- [EX170 · Unit cost and profit per order](../../exercises/intermediate/06_lookup_functions.md#ex170) ⭐⭐ — [solution](../../solutions/intermediate/EX170_unit_cost_and_profit_per_order.md)
- [EX171 · Two-way lookup](../../exercises/intermediate/06_lookup_functions.md#ex171) ⭐⭐ — [solution](../../solutions/intermediate/EX171_two_way_lookup.md)
- [EX172 · Position with XMATCH](../../exercises/intermediate/06_lookup_functions.md#ex172) ⭐⭐⭐ — [solution](../../solutions/intermediate/EX172_position_with_xmatch.md)
- [EX173 · Weekday names with CHOOSE](../../exercises/intermediate/06_lookup_functions.md#ex173) ⭐ — [solution](../../solutions/intermediate/EX173_weekday_names_with_choose.md)
- [EX174 · Revenue of the last 10 orders with OFFSET](../../exercises/intermediate/06_lookup_functions.md#ex174) ⭐⭐⭐ — [solution](../../solutions/intermediate/EX174_revenue_of_the_last_10_orders_with_offset.md)
- [EX175 · Sum a sheet chosen by name (INDIRECT)](../../exercises/intermediate/06_lookup_functions.md#ex175) ⭐⭐⭐ — [solution](../../solutions/intermediate/EX175_sum_a_sheet_chosen_by_name_indirect.md)
- [EX176 · Lookup with two criteria](../../exercises/intermediate/06_lookup_functions.md#ex176) ⭐⭐⭐ — [solution](../../solutions/intermediate/EX176_lookup_with_two_criteria.md)
- [EX177 · XLOOKUP with multiple criteria](../../exercises/intermediate/06_lookup_functions.md#ex177) ⭐⭐⭐ — [solution](../../solutions/intermediate/EX177_xlookup_with_multiple_criteria.md)
- [EX178 · Tax rate with approximate match](../../exercises/intermediate/06_lookup_functions.md#ex178) ⭐⭐ — [solution](../../solutions/intermediate/EX178_tax_rate_with_approximate_match.md)
- [EX179 · Customer's last transaction date](../../exercises/intermediate/06_lookup_functions.md#ex179) ⭐⭐ — [solution](../../solutions/intermediate/EX179_customer_s_last_transaction_date.md)
- [EX180 · Inventory stock value](../../exercises/intermediate/06_lookup_functions.md#ex180) ⭐⭐ — [solution](../../solutions/intermediate/EX180_inventory_stock_value.md)
<!-- /EXERCISES -->

[Next: CHOOSE, OFFSET, INDIRECT ➡](04_choose_offset_indirect.md)
