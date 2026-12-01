# Power Query, Data Model, Power Pivot & DAX — Exercises

Level: **Advanced (Levels 7–10 – Data Management, Visualization, Pivot Tables & Advanced Excel)** · 7 exercises · [⬅ Back to advanced exercises](README.md) · [📘 Learn this topic first](../../advanced-excel/04_power_query.md)

> Work in a **copy** of [`datasets/excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx) unless the exercise says otherwise. Try every exercise yourself before opening its solution.

| ID | Exercise | Difficulty | Concept |
|---|---|---|---|
| [EX235](#ex235) | Import a CSV with Power Query | ⭐ Easy | Power Query – import |
| [EX236](#ex236) | Clean messy contacts in Power Query | ⭐⭐⭐ Challenging | Power Query – transformations |
| [EX237](#ex237) | Merge queries (lookup in Power Query) | ⭐⭐⭐ Challenging | Merge Queries, Custom Column |
| [EX238](#ex238) | Append and unpivot | ⭐⭐ Medium | Unpivot |
| [EX239](#ex239) | Build a data model with relationships | ⭐⭐⭐ Challenging | Data Model & relationships |
| [EX240](#ex240) | DAX measures | ⭐⭐⭐ Challenging | DAX: SUM, COUNTROWS, DIVIDE, CALCULATE |
| [EX241](#ex241) | Time intelligence in DAX | ⭐⭐⭐ Challenging | DAX time intelligence |

---

<a id="ex235"></a>
### EX235 · Import a CSV with Power Query

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Power Query – import |

**Problem**

Import `datasets/sales_data.csv` with **Data → From Text/CSV**, check the data types, and load it as a table.

**Expected output:** A green query table with 1,000 rows.

➡️ **Solution:** [EX235 solution](../../solutions/advanced/EX235_import_a_csv_with_power_query.md)

---

<a id="ex236"></a>
### EX236 · Clean messy contacts in Power Query

| | |
|---|---|
| **Difficulty** | ⭐⭐⭐ Challenging |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Power Query – transformations |

**Problem**

Load `messy_customer_contacts.csv` and apply: Trim, Clean, Capitalize Each Word (name, city), lowercase (email), Replace Values for plan, change SignupDate type **using locale**, Remove Duplicates.

**Expected output:** A clean 60-row table.

➡️ **Solution:** [EX236 solution](../../solutions/advanced/EX236_clean_messy_contacts_in_power_query.md)

---

<a id="ex237"></a>
### EX237 · Merge queries (lookup in Power Query)

| | |
|---|---|
| **Difficulty** | ⭐⭐⭐ Challenging |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv), [`Products`](../../datasets/product_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Merge Queries, Custom Column |

**Problem**

Merge the Sales query with the Products query on ProductID to bring in ProductName and UnitCost, then add a custom column `Profit = [Revenue] - [Quantity]*[UnitCost]`.

**Expected output:** Sales with product details and profit.

➡️ **Solution:** [EX237 solution](../../solutions/advanced/EX237_merge_queries_lookup_in_power_query.md)

---

<a id="ex238"></a>
### EX238 · Append and unpivot

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Targets`](../../datasets/sales_targets.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Unpivot |

**Problem**

Unpivot the Targets table (months across) into a long table `SalesRep | Region | Month | Target`. How many rows result?

**Expected output:** 96 rows (8 reps × 12 months).

➡️ **Solution:** [EX238 solution](../../solutions/advanced/EX238_append_and_unpivot.md)

---

<a id="ex239"></a>
### EX239 · Build a data model with relationships

| | |
|---|---|
| **Difficulty** | ⭐⭐⭐ Challenging |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv), [`Customers`](../../datasets/customer_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Data Model & relationships |

**Problem**

Add Sales, Customers and Products to the **Data Model** and create relationships Sales[CustomerID] → Customers[CustomerID] and Sales[ProductID] → Products[ProductID]. Build a pivot of Revenue by Customers[Segment].

**Expected output:** A pivot using fields from two tables without any VLOOKUP.

➡️ **Solution:** [EX239 solution](../../solutions/advanced/EX239_build_a_data_model_with_relationships.md)

---

<a id="ex240"></a>
### EX240 · DAX measures

| | |
|---|---|
| **Difficulty** | ⭐⭐⭐ Challenging |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | DAX: SUM, COUNTROWS, DIVIDE, CALCULATE |

**Problem**

In Power Pivot create measures: `Total Revenue := SUM(Sales[Revenue])`, `Orders := COUNTROWS(Sales)`, `Avg Order := DIVIDE([Total Revenue],[Orders])`, `Delivered Revenue := CALCULATE([Total Revenue], Sales[OrderStatus]="Delivered")`.

**Expected output:** Four measures usable in any pivot.

➡️ **Solution:** [EX240 solution](../../solutions/advanced/EX240_dax_measures.md)

---

<a id="ex241"></a>
### EX241 · Time intelligence in DAX

| | |
|---|---|
| **Difficulty** | ⭐⭐⭐ Challenging |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | DAX time intelligence |

**Problem**

Add a Date table, mark it as a date table, relate it to Sales[OrderDate] and create `Revenue YTD := TOTALYTD([Total Revenue], 'Date'[Date])`. What is the YTD value at the end of June?

**Expected output:** Running YTD total.

➡️ **Solution:** [EX241 solution](../../solutions/advanced/EX241_time_intelligence_in_dax.md)
