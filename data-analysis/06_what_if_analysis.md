# What-If Analysis — Goal Seek, Scenario Manager and Data Tables

[⬅ Previous: Named ranges & grouping](05_named_ranges_grouping.md) · [Level 7 overview](README.md) · [Next level: Visualization ➡](../visualization/README.md)

What-if analysis answers questions like *"What price gives a 35 % margin?"*, *"How large a loan can I afford?"*, *"What happens to revenue in a pessimistic scenario?"*. All three tools are under **Data → Forecast → What-If Analysis**.

They need a model built properly: **inputs in their own cells, outputs as formulas that reference the inputs.**

```text
B1 Cost            140         ← input
B2 Price           180         ← input (changing cell)
B3 Margin %        =(B2-B1)/B2 ← output (formula)
```

## Goal Seek — work backwards from a target

Goal Seek changes **one input** until a formula reaches a **target value**.

### Step-by-step: price for a 35 % margin

1. Build the model above.
2. What-If Analysis → **Goal Seek**.
3. *Set cell* `B3` · *To value* `0.35` · *By changing cell* `B2` → OK.
4. Excel finds **215.38** (= 140 ÷ (1 − 0.35)). Accept with OK.

### Example: maximum loan

B1 loan amount, B2 annual rate 7 %, B3 months 60, B4 `=PMT(B2/12,B3,-B1)`. Goal Seek B4 → 450 by changing B1 → **22,725.90**. (Exact formula: `=PV(7%/12,60,-450)`.)

Limitations: one changing cell, one target; results are pasted as values; it may fail to converge for non-smooth models (try a different starting value). For several inputs and constraints use **Solver** (Data → Solver add-in).

## Scenario Manager — compare named sets of inputs

1. Inputs: B2 growth rate, B3 returns rate; output B4 `=B1*(1+B2)*(1-B3)` with B1 `=SUM(Sales!L2:L1001)`.
2. What-If Analysis → **Scenario Manager → Add**:

   | Scenario | Growth | Returns |
   |---|---|---|
   | Pessimistic | 2 % | 8 % |
   | Base | 6 % | 5 % |
   | Optimistic | 12 % | 3 % |

3. **Show** switches the model to a scenario.
4. **Summary** → Result cells `B4` → a new *Scenario Summary* sheet compares all scenarios side by side.

Expected forecasts: Pessimistic ≈ 852,543 · Base ≈ 914,867 · Optimistic ≈ 987,002.

Tip: name the input and result cells (Growth, Returns, Forecast) — the summary then shows names instead of addresses. Scenario Manager is not available in Excel for the web.

## Data Tables — many results at once

A **Data Table** recalculates a formula for a list of input values.

### One-variable data table: monthly payment by interest rate

1. B1 loan 25,000, B2 rate 5 %, B3 months 60.
2. E1: `=PMT(B2/12,B3,-B1)` (the formula to repeat).
3. D2:D8: 4 %, 5 %, … 10 %.
4. Select **D1:E8** → What-If Analysis → **Data Table** → *Column input cell* `B2` → OK.

Excel fills E2:E8 with `{=TABLE(,B2)}`: 460.41 at 4 % … 531.18 at 10 %.

### Two-variable data table: rate × term

1. Put the formula in the **corner** cell D10.
2. Rates down D11:D17, terms (36, 48, 60, 72) across E10:H10.
3. Select D10:H17 → Data Table → *Row input cell* `B3`, *Column input cell* `B2`.

A finished, formula-based version of this grid is on sheet **EX-WhatIf** of [`advanced_solutions_workbook.xlsx`](../solutions/advanced/advanced_solutions_workbook.xlsx).

Notes: Data Tables recalculate constantly — on big models set *Formulas → Calculation Options → Automatic except for Data Tables*. You cannot edit a single cell of a data table; select the whole result range to delete it.

## Choosing the tool

| Question | Tool |
|---|---|
| "What input gives this result?" | Goal Seek (1 input) / Solver (many) |
| "What happens under these 3–5 named situations?" | Scenario Manager |
| "Show results for a range of inputs" | Data Table |

## Practice

<!-- EXERCISES:a2 -->
Exercises for this topic — [What-If Analysis: Goal Seek, Scenarios, Data Tables](../exercises/advanced/02_what_if_analysis.md) (5 exercises):

- [EX195 · Goal Seek a sales price](../exercises/advanced/02_what_if_analysis.md#ex195) ⭐⭐ — [solution](../solutions/advanced/EX195_goal_seek_a_sales_price.md)
- [EX196 · Goal Seek a loan payment](../exercises/advanced/02_what_if_analysis.md#ex196) ⭐⭐⭐ — [solution](../solutions/advanced/EX196_goal_seek_a_loan_payment.md)
- [EX197 · One-variable data table](../exercises/advanced/02_what_if_analysis.md#ex197) ⭐⭐⭐ — [solution](../solutions/advanced/EX197_one_variable_data_table.md)
- [EX198 · Two-variable data table](../exercises/advanced/02_what_if_analysis.md#ex198) ⭐⭐⭐ — [solution](../solutions/advanced/EX198_two_variable_data_table.md)
- [EX199 · Scenario Manager for a sales forecast](../exercises/advanced/02_what_if_analysis.md#ex199) ⭐⭐⭐ — [solution](../solutions/advanced/EX199_scenario_manager_for_a_sales_forecast.md)
<!-- /EXERCISES -->

🎉 **Level 7 complete!** Continue with [Level 8 – Data visualization](../visualization/README.md).
