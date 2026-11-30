# Data Cleaning — Duplicates, Text to Columns, Missing Values and More

[⬅ Previous: Excel Tables](03_excel_tables.md) · [Level 7 overview](README.md) · [Next: Named ranges & grouping ➡](05_named_ranges_grouping.md)

Analysts often say that 80 % of the work is cleaning. Dirty data gives wrong totals, failed lookups and misleading charts. Practise on [`messy_customer_contacts.csv`](../datasets/messy_customer_contacts.csv) (sheet `MessyContacts`).

## A cleaning checklist

| # | Problem | How to detect | How to fix |
|---|---|---|---|
| 1 | Extra spaces | `=LEN(A2)<>LEN(TRIM(A2))` | `TRIM` / Power Query *Trim* |
| 2 | Inconsistent case | sort and eyeball, `EXACT` | `PROPER`, `UPPER`, `LOWER` |
| 3 | Duplicates | Conditional Formatting → Duplicate Values, `COUNTIF(range,A2)>1` | **Remove Duplicates** |
| 4 | Several values in one cell | look for delimiters (`,` `-` space) | **Text to Columns**, Flash Fill, TEXTSPLIT |
| 5 | Numbers stored as text | left-aligned, green triangle, `ISTEXT` | Convert to Number, `VALUE`, Paste Special × 1 |
| 6 | Dates stored as text | left-aligned, `ISNUMBER` = FALSE | `DATEVALUE`, Text to Columns (Date: MDY), Power Query *Using Locale* |
| 7 | Inconsistent codes/spellings (`basic`, `BASIC`) | Filter drop-down list | `PROPER(TRIM())`, Find & Replace, mapping table + lookup |
| 8 | Missing values | `COUNTBLANK`, Go To Special → Blanks | fill, flag, or exclude (see below) |
| 9 | Non-printing characters | `LEN` larger than visible | `CLEAN`, `SUBSTITUTE(…,CHAR(160)," ")` |
| 10 | Outliers / impossible values | sort, MIN/MAX, conditional formatting | investigate, correct or flag |

## Remove Duplicates

1. **Work on a copy.** Select the data → **Data → Remove Duplicates**.
2. Tick the columns that define a duplicate (all columns = identical rows; just Email = same customer).
3. OK → *5 duplicate values found and removed; 60 unique values remain* (for MessyContacts with all columns).

Remove Duplicates ignores letter case but treats `" ann@x.com"` and `"ann@x.com"` as different — TRIM first. To *see* duplicates before deleting, use COUNTIF or conditional formatting; to *list* unique values without deleting, use [Advanced Filter](02_advanced_filter.md#unique-records-only) or `UNIQUE`.

## Text to Columns

Data → **Text to Columns**:

1. **Delimited** (comma, tab, space, other) or **Fixed width**.
2. Choose delimiters; tick *Treat consecutive delimiters as one* for double spaces.
3. Step 3: set each column's data type — **Date (MDY/DMY/YMD)** converts text dates; *Do not import* skips a column; **Destination** chooses where results go.

It overwrites cells to the right — insert empty columns first.

## Flash Fill

Type the desired result once or twice and press `Ctrl+E`. See [AutoFill & Flash Fill](../fundamentals/08_autofill_flash_fill.md).

## Handling missing values

| Strategy | When | How |
|---|---|---|
| **Flag** | you must not invent data | `=IF(N2="","Missing","")`, conditional formatting |
| **Fill with a constant** | a sensible default exists ("Unknown") | Go To Special → Blanks → type → `Ctrl+Enter` |
| **Fill from above** | data exported with grouped labels | Blanks → type `=` + ↑ (cell above) → `Ctrl+Enter` → Paste Values |
| **Fill with average/median** | numeric data, statistical analysis | `=IF(J2="",AVERAGE(J:J),J2)` — document it! |
| **Exclude** | records unusable | filter and delete, or AVERAGEIFS with `"<>"` |

Remember that AVERAGE ignores blanks but includes zeros — never replace missing numbers with 0 unless they really are 0.

## Converting text dates

```excel
=DATEVALUE(E2)                                      text Excel recognises
=DATE(LEFT(E2,4),MID(E2,6,2),RIGHT(E2,2))           ISO "2025-09-30" built safely in any locale
=DATE(RIGHT(E2,4),LEFT(E2,2),MID(E2,4,2))           "01/24/2024" (MM/DD/YYYY) built safely
```

Mixed formats in one column (like MessyContacts) are best handled with IF tests for each pattern or with Power Query.

## A repeatable workflow

1. Keep the **raw data untouched** on its own sheet.
2. Build a **clean** sheet with helper formulas (TRIM, PROPER, SUBSTITUTE, DATE…).
3. **Paste Values**, then Remove Duplicates.
4. Validate: counts, blanks, min/max, distinct values.
5. If you'll repeat this monthly → rebuild it once in [Power Query](../advanced-excel/04_power_query.md).

## Practice

<!-- EXERCISES:a1 -->
Exercises for this topic — [Sorting, Filtering, Tables, Cleaning & Named Ranges](../exercises/advanced/01_data_management.md) (14 exercises):

- [EX181 · Multi-level sort](../exercises/advanced/01_data_management.md#ex181) ⭐ — [solution](../solutions/advanced/EX181_multi_level_sort.md)
- [EX182 · Custom list sort](../exercises/advanced/01_data_management.md#ex182) ⭐⭐ — [solution](../solutions/advanced/EX182_custom_list_sort.md)
- [EX183 · AutoFilter with multiple conditions](../exercises/advanced/01_data_management.md#ex183) ⭐⭐ — [solution](../solutions/advanced/EX183_autofilter_with_multiple_conditions.md)
- [EX184 · Date and top-10 filters](../exercises/advanced/01_data_management.md#ex184) ⭐⭐ — [solution](../solutions/advanced/EX184_date_and_top_10_filters.md)
- [EX185 · Advanced Filter to another location](../exercises/advanced/01_data_management.md#ex185) ⭐⭐⭐ — [solution](../solutions/advanced/EX185_advanced_filter_to_another_location.md)
- [EX186 · Convert data to an Excel Table](../exercises/advanced/01_data_management.md#ex186) ⭐⭐ — [solution](../solutions/advanced/EX186_convert_data_to_an_excel_table.md)
- [EX187 · Remove duplicate records](../exercises/advanced/01_data_management.md#ex187) ⭐⭐ — [solution](../solutions/advanced/EX187_remove_duplicate_records.md)
- [EX188 · Text to Columns](../exercises/advanced/01_data_management.md#ex188) ⭐ — [solution](../solutions/advanced/EX188_text_to_columns.md)
- [EX189 · Clean the messy contacts list](../exercises/advanced/01_data_management.md#ex189) ⭐⭐⭐ — [solution](../solutions/advanced/EX189_clean_the_messy_contacts_list.md)
- [EX190 · Handle missing values](../exercises/advanced/01_data_management.md#ex190) ⭐⭐ — [solution](../solutions/advanced/EX190_handle_missing_values.md)
- [EX191 · Convert text dates to real dates](../exercises/advanced/01_data_management.md#ex191) ⭐⭐⭐ — [solution](../solutions/advanced/EX191_convert_text_dates_to_real_dates.md)
- [EX192 · Create and use named ranges](../exercises/advanced/01_data_management.md#ex192) ⭐⭐ — [solution](../solutions/advanced/EX192_create_and_use_named_ranges.md)
- [EX193 · Group rows into an outline](../exercises/advanced/01_data_management.md#ex193) ⭐⭐ — [solution](../solutions/advanced/EX193_group_rows_into_an_outline.md)
- [EX194 · Unique list of sales reps (no formulas)](../exercises/advanced/01_data_management.md#ex194) ⭐ — [solution](../solutions/advanced/EX194_unique_list_of_sales_reps_no_formulas.md)
<!-- /EXERCISES -->

[Next: Named ranges & grouping ➡](05_named_ranges_grouping.md)
