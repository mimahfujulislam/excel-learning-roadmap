# EX236 · Clean messy contacts in Power Query — Solution

[⬅ Problem statement](../../exercises/advanced/06_power_query_power_pivot_dax.md#ex236) · [Solutions index](README.md) · [📘 Topic guide](../../advanced-excel/04_power_query.md)

**Concept:** Power Query – transformations · **Difficulty:** ⭐⭐⭐ Challenging

## Step-by-step

1. Select RawName and RawCity → **Transform → Format → Trim**, then **Capitalize Each Word**.
2. RawEmail → Format → **lowercase** → Trim.
3. Plan → Trim → Capitalize Each Word; replace empty values with `Unknown` (Replace Values, value to find left blank → `null`).
4. SignupDate → right-click → **Change Type → Using Locale** → Date, English (United States). Rows in other formats can be split by format first or parsed with `Date.FromText`.
5. Select all columns → Home → **Remove Rows → Remove Duplicates** → Close & Load.
6. Every step is recorded in *Applied Steps* — refresh reruns them on new data.

## How it works & expected result

**Expected result:** After the steps the query returns **60 rows** (5 duplicates removed once text is trimmed and case-normalised).

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **57** (EX236).
