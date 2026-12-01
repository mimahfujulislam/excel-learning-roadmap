# EX189 · Clean the messy contacts list — Solution

[⬅ Problem statement](../../exercises/advanced/01_data_management.md#ex189) · [Solutions index](README.md) · [📘 Topic guide](../../data-analysis/README.md)

**Concept:** Data-cleaning workflow · **Difficulty:** ⭐⭐⭐ Challenging

## Formula

```excel
Name: =PROPER(TRIM(A2))   Email: =LOWER(TRIM(B2))   City: =PROPER(TRIM(D2))   Plan: =PROPER(TRIM(F2))
```

## Step-by-step

1. Build the helper columns with the formulas shown (phone: see the text-functions exercise *Digits-only phone numbers*).
2. Copy → **Paste Values** to freeze the clean results, then delete the raw columns.
3. Names written as `Last, First` need extra handling: `=IF(ISNUMBER(FIND(",",A2)),TRIM(MID(A2,FIND(",",A2)+1,99))&" "&LEFT(A2,FIND(",",A2)-1),A2)`.
4. Finish with Remove Duplicates on the clean columns.

## How it works & expected result

**Checked values (clean city of row 2, blank Plan count):**

| | Verified result |
|---|---|
| Value 1 | `Milwaukee` |
| Value 2 | `8` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **10** (EX189).
The checking formula used there:

```excel
=PROPER(TRIM(MessyContacts!D2))
```
