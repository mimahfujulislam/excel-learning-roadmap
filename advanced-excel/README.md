# Level 10 — Advanced Excel

[⬅ Main README](../README.md) · [⬅ Level 9](../pivot-tables/README.md) · [Next: Projects ➡](../projects/README.md)

This level turns you from an Excel user into an Excel **builder**: formulas that return whole tables, reusable custom functions, automated data preparation, multi-table data models, DAX measures and macros.

## Lessons

| # | Lesson | Covers | Version |
|---|---|---|---|
| 1 | [Dynamic array functions](01_dynamic_arrays.md) | Spilling, FILTER, SORT, SORTBY, UNIQUE, SEQUENCE, TAKE/DROP, CHOOSECOLS, VSTACK | 365 / 2021+ |
| 2 | [LET and LAMBDA](02_let_and_lambda.md) | Named variables, custom functions, MAP/BYROW | 365 (LET also 2021) |
| 3 | [Array formulas & advanced combinations](03_array_formulas_and_combinations.md) | Classic CSE arrays, real-world formula patterns | all |
| 4 | [Power Query](04_power_query.md) | Import, transform, merge, append, unpivot, refresh | 2016+ (Get & Transform) |
| 5 | [Data modeling & Power Pivot](05_data_modeling_power_pivot.md) | Data Model, relationships, star schema | Windows desktop (Power Pivot) |
| 6 | [Introduction to DAX](06_dax.md) | Measures, CALCULATE, time intelligence | Power Pivot |
| 7 | [Advanced dashboard design](07_advanced_dashboard_design.md) | Combining everything into a production dashboard | all |
| 8 | [Excel automation: macros & VBA](08_vba_macros.md) | Macro recorder, VBA editor, loops, UDFs, events | Desktop only |

Sample VBA code: [`vba/Module1.bas`](vba/Module1.bas).

Related: [SUMPRODUCT, RANK, AGGREGATE](../formulas-and-functions/advanced-functions/01_sumproduct_rank_aggregate.md).

## Exercises

- [Dynamic arrays, LET, LAMBDA & advanced formulas](../exercises/advanced/05_dynamic_arrays_advanced_formulas.md)
- [Power Query, Power Pivot & DAX](../exercises/advanced/06_power_query_power_pivot_dax.md)
- [Macros & VBA](../exercises/advanced/07_vba_macros.md)

## Platform availability

| Feature | Windows 365 | Mac 365 | Excel for the web |
|---|:---:|:---:|:---:|
| Dynamic arrays, LET, LAMBDA | ✅ | ✅ | ✅ |
| Power Query (import & transform) | ✅ | ✅ (most connectors) | ⚠️ refresh & limited editing |
| Data Model / Power Pivot window, DAX measures | ✅ | ❌ | ❌ (can view) |
| VBA macros | ✅ | ✅ | ❌ (use Office Scripts) |
| Office Scripts (TypeScript automation) | ✅ (business plans) | ✅ | ✅ |
