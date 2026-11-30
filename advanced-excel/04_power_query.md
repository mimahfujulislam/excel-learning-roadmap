# Power Query — Data Import and Transformation

[⬅ Previous: Array formulas](03_array_formulas_and_combinations.md) · [Level 10 overview](README.md) · [Next: Data modeling & Power Pivot ➡](05_data_modeling_power_pivot.md)

## What is Power Query?

**Power Query** (Data → **Get & Transform Data**) is Excel's built-in ETL tool: it **E**xtracts data from files, folders, databases and the web, **T**ransforms it (clean, reshape, combine) and **L**oads it into a sheet or the Data Model.

The key idea: every step is **recorded**. Next month, drop in a new file and click **Refresh** — all the cleaning happens again automatically. It replaces hours of repetitive manual work.

Availability: Excel 2016+ on Windows (2010/2013 as a free add-in), Microsoft 365 for Mac (most features), limited in Excel for the web.

## The Power Query Editor

```text
┌ Ribbon: Home · Transform · Add Column · View ─────────────────────────────┐
│ Queries │  Data preview (first 1,000 rows)            │ Query Settings     │
│ pane    │  column headers with type icons ABC 123 1.2 │  Properties        │
│         │                                             │  APPLIED STEPS     │
│         │                                             │   Source           │
│         │                                             │   Promoted Headers │
│         │                                             │   Changed Type …   │
└─────────┴─────────────────────────────────────────────┴────────────────────┘
          Formula bar shows the M code of the selected step
```

Click any **applied step** to see the data at that moment; the ✕ deletes a step; the ⚙ edits it.

## Step-by-step 1: import a CSV

1. **Data → From Text/CSV** → `datasets/sales_data.csv` → **Transform Data**.
2. Check the type icon on each column: OrderDate/ShipDate → *Date*; Quantity → *Whole Number*; UnitPrice, Discount, Revenue → *Decimal Number*.
3. Rename the query `Sales` (Query Settings → Name).
4. **Home → Close & Load** → a green Table with 1,000 rows appears. **Close & Load To…** lets you choose *Only Create Connection* or *Add to the Data Model*.

## Common transformations

| Task | Where |
|---|---|
| Remove columns / choose columns | Home → Remove Columns / Choose Columns |
| Filter rows | column ▾ (like AutoFilter) |
| Remove duplicates, blank rows, errors | Home → Remove Rows |
| Trim, Clean, UPPERCASE, lowercase, Capitalize Each Word | Transform → Format |
| Split column (by delimiter / position) | Home/Transform → Split Column |
| Merge columns | Transform → Merge Columns |
| Replace values | Transform → Replace Values |
| Change type (incl. **Using Locale** for dates) | right-click header → Change Type |
| Fill down / up | Transform → Fill |
| Group By (sum, count, average) | Home → Group By |
| **Unpivot** (wide → long) | select ID columns → Unpivot Other Columns |
| Pivot (long → wide) | Transform → Pivot Column |
| Custom column (formula) | Add Column → Custom Column |
| Column from examples (like Flash Fill) | Add Column → Column From Examples |
| Conditional column (IF) | Add Column → Conditional Column |
| Date parts (year, month name, quarter) | Add Column → Date |

## Step-by-step 2: clean the messy contacts

1. Import `messy_customer_contacts.csv` → Transform Data.
2. Select **RawName, RawCity** → Transform → Format → **Trim**, then **Capitalize Each Word**.
3. **RawEmail** → Format → **lowercase** → **Trim**.
4. **RawPhone** → Add Column → Custom Column: `Text.End(Text.Select([RawPhone], {"0".."9"}), 10)`.
5. **Plan** → Trim → Capitalize Each Word → Replace Values: empty → `Unknown`.
6. **SignupDate** → mixed formats; one robust approach: Add Column → Custom Column
   `try Date.FromText([SignupDate], [Format="yyyy-MM-dd"]) otherwise try Date.FromText([SignupDate], [Format="MM/dd/yyyy"]) otherwise Date.FromText([SignupDate], [Format="dd-MMM-yyyy", Culture="en-US"])`
7. Home → Remove Rows → **Remove Duplicates** → 60 rows remain.
8. Close & Load.

## Step-by-step 3: merge queries (a lookup without VLOOKUP)

1. Load `Sales` and `Products` as **connection only**.
2. Select Sales → **Home → Merge Queries (as New)** → second table Products → click `ProductID` in both → Join Kind **Left Outer** → OK.
3. Expand the new column (↔) → tick ProductName, UnitCost.
4. Add Column → Custom Column `Profit` = `[Revenue] - [Quantity] * [UnitCost]` → type Decimal.
5. Total Profit = 292,634.47.

| Join kind | Keeps |
|---|---|
| Left Outer | all rows of the first table (VLOOKUP-like) |
| Inner | only matching rows |
| Left Anti | rows of the first table **without** a match (e.g. customers with no transactions) |
| Full Outer | everything |

## Append and folder imports

- **Append Queries** stacks tables with the same columns (Jan + Feb + Mar).
- **Get Data → From Folder** → *Combine & Transform* imports **every file in a folder** with the same steps — drop next month's file in the folder and refresh.

## Unpivot the Targets table

Targets has months across columns. Select `SalesRep` and `Region` → right-click → **Unpivot Other Columns** → rename *Attribute* → `Month`, *Value* → `Target`. 8 reps × 12 months = **96 rows** — the "long" shape pivot tables and the Data Model need.

## The M language (a glimpse)

Each step is a line of **M** code (Home → Advanced Editor):

```m
let
    Source = Csv.Document(File.Contents("C:\data\sales_data.csv"),[Delimiter=",", Encoding=65001]),
    Promoted = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    Typed = Table.TransformColumnTypes(Promoted,{{"OrderDate", type date}, {"Revenue", type number}}),
    East = Table.SelectRows(Typed, each [Region] = "East")
in
    East
```

You rarely need to write M by hand, but reading it helps with troubleshooting.

## Refresh

Data → **Refresh All** (`Ctrl+Alt+F5`). Query Properties: refresh every n minutes, refresh on open. If a file path changes: Data → Queries & Connections → right-click → Edit → Source step ⚙.

## Common mistakes

- *Changed Type* step added automatically with wrong types (e.g. a code like `00123` → number). Check and edit it.
- Hard-coded file paths when sharing → use a parameter or a relative folder.
- Renaming columns in the source file → steps that reference the old name fail. Fix the step.
- Loading millions of rows to a sheet (limit 1,048,576) → load to the Data Model instead.

## Practice

<!-- EXERCISES:a6 -->
Exercises for this topic — [Power Query, Data Model, Power Pivot & DAX](../exercises/advanced/06_power_query_power_pivot_dax.md) (7 exercises):

- [EX235 · Import a CSV with Power Query](../exercises/advanced/06_power_query_power_pivot_dax.md#ex235) ⭐ — [solution](../solutions/advanced/EX235_import_a_csv_with_power_query.md)
- [EX236 · Clean messy contacts in Power Query](../exercises/advanced/06_power_query_power_pivot_dax.md#ex236) ⭐⭐⭐ — [solution](../solutions/advanced/EX236_clean_messy_contacts_in_power_query.md)
- [EX237 · Merge queries (lookup in Power Query)](../exercises/advanced/06_power_query_power_pivot_dax.md#ex237) ⭐⭐⭐ — [solution](../solutions/advanced/EX237_merge_queries_lookup_in_power_query.md)
- [EX238 · Append and unpivot](../exercises/advanced/06_power_query_power_pivot_dax.md#ex238) ⭐⭐ — [solution](../solutions/advanced/EX238_append_and_unpivot.md)
- [EX239 · Build a data model with relationships](../exercises/advanced/06_power_query_power_pivot_dax.md#ex239) ⭐⭐⭐ — [solution](../solutions/advanced/EX239_build_a_data_model_with_relationships.md)
- [EX240 · DAX measures](../exercises/advanced/06_power_query_power_pivot_dax.md#ex240) ⭐⭐⭐ — [solution](../solutions/advanced/EX240_dax_measures.md)
- [EX241 · Time intelligence in DAX](../exercises/advanced/06_power_query_power_pivot_dax.md#ex241) ⭐⭐⭐ — [solution](../solutions/advanced/EX241_time_intelligence_in_dax.md)
<!-- /EXERCISES -->

[Next: Data modeling & Power Pivot ➡](05_data_modeling_power_pivot.md)
