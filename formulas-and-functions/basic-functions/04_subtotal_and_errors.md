# SUBTOTAL, Basic Error Handling and Formula Auditing

[⬅ Previous: Rounding & math](03_rounding_and_math.md) · [Level 2 overview](README.md) · [Next level: Logical functions ➡](../logical-functions/README.md)

## SUBTOTAL — totals that respect filters

```excel
SUBTOTAL(function_num, ref1, [ref2], …)
```

| Function | Includes manually hidden rows | Ignores manually hidden rows |
|---|---|---|
| AVERAGE | 1 | 101 |
| COUNT | 2 | 102 |
| COUNTA | 3 | 103 |
| MAX | 4 | 104 |
| MIN | 5 | 105 |
| PRODUCT | 6 | 106 |
| STDEV.S | 7 | 107 |
| SUM | 9 | 109 |

Rows hidden by a **filter** are always ignored. SUBTOTAL also ignores other SUBTOTAL formulas inside its range, so subtotals are never double-counted.

### Example

Place this **above** the Sales table (or below the last row) and then filter by Region = East:

```excel
=SUBTOTAL(109,Sales!L2:L1001)
```

Unfiltered it shows **908,507.15**; filtered to East it shows **255,927.21**. A normal `SUM` would keep showing the grand total. The **Total Row** of an Excel Table uses SUBTOTAL automatically.

> `AGGREGATE` (Level 10) is a more powerful cousin that can also ignore **error values**.

## Error values — what they mean and how to fix them

| Error | Meaning | Typical cause | Fix |
|---|---|---|---|
| `#DIV/0!` | Division by zero | `=E2/C2` with C2 empty or 0 | Check the divisor: `=IF(C2=0,"",E2/C2)` |
| `#VALUE!` | Wrong type of value | Text in a calculation: `="abc"*2`, number stored as text with spaces | Clean the data; use VALUE/TRIM |
| `#NAME?` | Excel doesn't recognise a name | Typo (`=SUMM(…)`), missing quotes around text, function not in your version | Correct the spelling; check version |
| `#REF!` | Invalid reference | Deleted row/column/sheet used by a formula | Undo, or rebuild the reference |
| `#N/A` | Value not available | Lookup didn't find a match | Check spelling/spaces; use IFNA/IFERROR ([Level 3](../logical-functions/02_iferror_ifna.md)) |
| `#NUM!` | Invalid number | `=SQRT(-1)`, a result too large | Check inputs |
| `#NULL!` | Ranges don't intersect | Space instead of comma: `=SUM(A1:A5 B1:B5)` | Use a comma |
| `#SPILL!` | Dynamic array blocked | Cells below a FILTER/UNIQUE formula aren't empty | Clear the cells ([Level 10](../../advanced-excel/01_dynamic_arrays.md)) |
| `#CALC!` | Calculation problem in an array | e.g. FILTER returns nothing and no if_empty was given | Add the `if_empty` argument |
| `#####` | Not an error — column too narrow | Long number or date | Widen the column |

**Errors spread**: if any cell in `SUM(L2:L1001)` contains `#N/A`, the SUM also returns `#N/A`. Always fix errors at the source.

### Preventing errors with IF (preview of Level 3)

```excel
=IF(C2=0,"",E2/C2)          avoid #DIV/0!
=IF(ISNUMBER(B2),B2*2,"")   avoid #VALUE! when B2 may be text
```

## Formula auditing tools (Formulas tab)

| Tool | What it shows |
|---|---|
| **Trace Precedents** | Arrows from the cells this formula uses |
| **Trace Dependents** | Arrows to the cells that use this cell |
| **Remove Arrows** | Clears the arrows |
| **Show Formulas** (`` Ctrl+` ``) | Formulas instead of results everywhere |
| **Error Checking** | Walks through each error with explanations |
| **Evaluate Formula** | Calculates a formula one step at a time — the best way to understand a complex formula |
| **Watch Window** | Keep an eye on important cells while working elsewhere |

The small **green triangle** in a cell's corner is an Excel warning (e.g. *number stored as text*, *formula omits adjacent cells*). Click the ⚠ icon for options.

## Common mistakes

- Hiding errors without understanding them (wrapping everything in IFERROR).
- Using `SUM` on a filtered list and reporting the wrong total — use SUBTOTAL(109,…).
- Deleting a "helper" sheet that other formulas depend on → `#REF!` everywhere. Trace Dependents first.

## Practice

<!-- EXERCISES:k4 -->
Exercises for this topic — [SUBTOTAL & Basic Error Handling](../../exercises/basic/04_subtotal_errors.md) (5 exercises):

- [EX065 · SUBTOTAL that respects filters](../../exercises/basic/04_subtotal_errors.md#ex065) ⭐⭐ — [solution](../../solutions/basic/EX065_subtotal_that_respects_filters.md)
- [EX066 · Count and average of visible rows](../../exercises/basic/04_subtotal_errors.md#ex066) ⭐⭐ — [solution](../../solutions/basic/EX066_count_and_average_of_visible_rows.md)
- [EX067 · Recognise common error values](../../exercises/basic/04_subtotal_errors.md#ex067) ⭐ — [solution](../../solutions/basic/EX067_recognise_common_error_values.md)
- [EX068 · Avoid division-by-zero errors with IF](../../exercises/basic/04_subtotal_errors.md#ex068) ⭐⭐ — [solution](../../solutions/basic/EX068_avoid_division_by_zero_errors_with_if.md)
- [EX069 · Trace precedents of a formula](../../exercises/basic/04_subtotal_errors.md#ex069) ⭐⭐ — [solution](../../solutions/basic/EX069_trace_precedents_of_a_formula.md)
<!-- /EXERCISES -->

🎉 **Level 2 complete!** Continue with [Level 3 – Logical and conditional functions](../logical-functions/README.md).
