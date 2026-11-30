# Conditional Formatting

[⬅ Previous: SUMIF, COUNTIF…](03_conditional_aggregation.md) · [Level 3 overview](README.md) · [Next: Data Validation ➡](05_data_validation_dropdowns.md)

## Concept

**Conditional formatting (CF)** changes a cell's appearance automatically based on its value — like an IF that returns a colour instead of a value. When the data changes, the formatting updates.

Find it at **Home → Styles → Conditional Formatting**.

## Built-in rule types

| Type | Examples | Good for |
|---|---|---|
| **Highlight Cells Rules** | Greater Than, Less Than, Between, Equal To, Text that Contains, A Date Occurring, **Duplicate Values** | Flagging exceptions |
| **Top/Bottom Rules** | Top 10 items, Top 10 %, Above Average | Spotting best/worst performers |
| **Data Bars** | Bars inside cells | Comparing magnitudes |
| **Color Scales** | Green-Yellow-Red heat map | Patterns across many values |
| **Icon Sets** | Arrows, traffic lights, stars | Status at a glance |
| **New Rule → Use a formula** | Anything you can write as a TRUE/FALSE formula | Whole-row highlighting, comparisons between columns |

## Step-by-step: highlight big orders

1. Select `Sales!L2:L1001`.
2. Conditional Formatting → Highlight Cells Rules → **Greater Than…** → `1000` → *Light Red Fill with Dark Red Text* → OK.
3. 304 cells are highlighted.

## Formula-based rules — the most powerful kind

The formula is written **for the top-left cell of the selection** and must return TRUE/FALSE. Excel adjusts it for every other cell exactly as if you copied it.

### Highlight the entire row of cancelled orders

1. Select `A2:N1001` (A2 is the active cell).
2. New Rule → **Use a formula to determine which cells to format**.
3. Formula: `=$N2="Cancelled"`
4. Format… → Fill grey → OK.

Why `$N2`? The `$` locks **column** N so every cell in the row looks at the status column; the row number stays relative so each row checks its own status.

### More formula rules

| Goal | Selection | Formula |
|---|---|---|
| Low stock product IDs | `Inventory!A2:A40` | `=$C2+$D2-$E2<=$F2` |
| Students who failed any subject | `Students!A2:A121` | `=MIN($F2:$J2)<50` |
| Weekend orders | `Sales!B2:B1001` | `=WEEKDAY($B2,2)>5` |
| Every other row (banding) | any range | `=MOD(ROW(),2)=0` |
| Overdue (as of today) | due-date column | `=AND($D2<TODAY(),$E2<>"Paid")` |
| Above the region's average | `Sales!L2:L1001` | `=$L2>AVERAGEIF($G$2:$G$1001,$G2,$L$2:$L$1001)` |

## Managing rules

**Conditional Formatting → Manage Rules** lists every rule for the selection or sheet: edit, delete, change the *Applies to* range, reorder, and tick **Stop If True**. Rules higher in the list win when two rules format the same property.

To edit thresholds for colour scales, data bars or icon sets, edit the rule and switch *Type* from *Percent* to **Number** (e.g. icons: green ≥ 4, yellow ≥ 3).

## Clearing

Conditional Formatting → **Clear Rules** → from Selected Cells / Entire Sheet.

## A finished example

Open sheets **EX-CondFormat** and **EX-CancelledRows** in [`intermediate_solutions_workbook.xlsx`](../../solutions/intermediate/intermediate_solutions_workbook.xlsx) and look at *Manage Rules*.

## Common mistakes

- **`=$N$2="Cancelled"`** — fully absolute: every row checks row 2 → all or nothing gets coloured.
- **Starting the selection at row 1** but writing the formula for row 2 — the formatting is shifted by one row. Write the formula for the **active cell**.
- **Too many overlapping rules** slow down big workbooks; apply rules to exact ranges, not whole columns.
- **Duplicate Values ignores case but not spaces** — clean data first.

## Practice

<!-- EXERCISES:i3 -->
Exercises for this topic — [Conditional Formatting, Data Validation & Drop-downs](../../exercises/intermediate/03_conditional_formatting_validation.md) (10 exercises):

- [EX108 · Highlight big orders](../../exercises/intermediate/03_conditional_formatting_validation.md#ex108) ⭐ — [solution](../../solutions/intermediate/EX108_highlight_big_orders.md)
- [EX109 · Highlight whole rows of cancelled orders](../../exercises/intermediate/03_conditional_formatting_validation.md#ex109) ⭐⭐ — [solution](../../solutions/intermediate/EX109_highlight_whole_rows_of_cancelled_orders.md)
- [EX110 · Colour scale for test scores](../../exercises/intermediate/03_conditional_formatting_validation.md#ex110) ⭐ — [solution](../../solutions/intermediate/EX110_colour_scale_for_test_scores.md)
- [EX111 · Data bars for stock levels](../../exercises/intermediate/03_conditional_formatting_validation.md#ex111) ⭐ — [solution](../../solutions/intermediate/EX111_data_bars_for_stock_levels.md)
- [EX112 · Icon set for performance ratings](../../exercises/intermediate/03_conditional_formatting_validation.md#ex112) ⭐⭐ — [solution](../../solutions/intermediate/EX112_icon_set_for_performance_ratings.md)
- [EX113 · Highlight low stock with a formula](../../exercises/intermediate/03_conditional_formatting_validation.md#ex113) ⭐⭐ — [solution](../../solutions/intermediate/EX113_highlight_low_stock_with_a_formula.md)
- [EX114 · Find duplicate emails in messy data](../../exercises/intermediate/03_conditional_formatting_validation.md#ex114) ⭐⭐ — [solution](../../solutions/intermediate/EX114_find_duplicate_emails_in_messy_data.md)
- [EX115 · Drop-down list for Region](../../exercises/intermediate/03_conditional_formatting_validation.md#ex115) ⭐ — [solution](../../solutions/intermediate/EX115_drop_down_list_for_region.md)
- [EX116 · Restrict scores to 0–100](../../exercises/intermediate/03_conditional_formatting_validation.md#ex116) ⭐ — [solution](../../solutions/intermediate/EX116_restrict_scores_to_0_100.md)
- [EX117 · Dependent drop-down lists](../../exercises/intermediate/03_conditional_formatting_validation.md#ex117) ⭐⭐⭐ — [solution](../../solutions/intermediate/EX117_dependent_drop_down_lists.md)
<!-- /EXERCISES -->

[Next: Data Validation ➡](05_data_validation_dropdowns.md)
