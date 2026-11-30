# Level 4 — Text Functions

[⬅ Formulas overview](../README.md) · [⬅ Level 3](../logical-functions/README.md) · [Next level: Date functions ➡](../date-functions/README.md)

Real data is messy: names in capitals, extra spaces, codes that need splitting, phone numbers in five formats. Text functions let you extract, clean, combine and convert text — and, unlike manual editing, they work on 10 or 10,000 rows in the same way.

## Lessons

| # | Lesson | Functions |
|---|---|---|
| 1 | [Extracting text](01_extracting_text.md) | LEFT, RIGHT, MID, LEN, FIND, SEARCH |
| 2 | [Cleaning and changing case](02_cleaning_and_case.md) | TRIM, CLEAN, UPPER, LOWER, PROPER, SUBSTITUTE, REPLACE |
| 3 | [Joining and splitting](03_joining_and_splitting.md) | `&`, CONCATENATE, CONCAT, TEXTJOIN, TEXTSPLIT, TEXTBEFORE/AFTER, Flash Fill |
| 4 | [Converting between text and numbers](04_text_value_conversion.md) | TEXT, VALUE, NUMBERVALUE |

## Key idea: text positions

Every character in a text has a position, starting at 1. Spaces count.

```text
 A v a   J a c k s o n
 1 2 3 4 5 6 7 8 9 10 11      LEN = 11, the space is at position 4
```

## Exercises

[Text-function exercises](../../exercises/intermediate/04_text_functions.md) use the `Customers`, `Employees`, `Products`, `Sales` and the deliberately dirty `MessyContacts` sheet.

## Quick reference

| Function | Syntax | Example | Result |
|---|---|---|---|
| LEFT | `LEFT(text,[n])` | `=LEFT("Chicago",3)` | Chi |
| RIGHT | `RIGHT(text,[n])` | `=RIGHT("SO-10001",5)` | 10001 |
| MID | `MID(text,start,n)` | `=MID("(312) 555-0199",2,3)` | 312 |
| LEN | `LEN(text)` | `=LEN("Ava Jackson")` | 11 |
| FIND | `FIND(find,within,[start])` | `=FIND(" ","Ava Jackson")` | 4 |
| SEARCH | `SEARCH(find,within,[start])` | `=SEARCH("jack","Ava Jackson")` | 5 |
| TRIM | `TRIM(text)` | `=TRIM("  ava   jackson ")` | ava jackson |
| PROPER | `PROPER(text)` | `=PROPER("ava jackson")` | Ava Jackson |
| UPPER / LOWER | `UPPER(text)` | `=UPPER("chi")` | CHI |
| SUBSTITUTE | `SUBSTITUTE(text,old,new,[n])` | `=SUBSTITUTE("978.725.1719",".","")` | 9787251719 |
| REPLACE | `REPLACE(text,start,n,new)` | `=REPLACE("(312) 555-0199",7,3,"***")` | (312) ***-0199 |
| CONCAT | `CONCAT(text1,…)` | `=CONCAT("Kevin"," ","Patel")` | Kevin Patel |
| TEXTJOIN | `TEXTJOIN(delim,ignore_empty,text1,…)` | `=TEXTJOIN(", ",TRUE,"a","","b")` | a, b |
| TEXT | `TEXT(value,format)` | `=TEXT(45658,"dd-mmm-yyyy")` | 01-Jan-2025 |
| VALUE | `VALUE(text)` | `=VALUE("10001")` | 10001 (number) |
| TEXTSPLIT ⓜ | `TEXTSPLIT(text,col_delim,[row_delim])` | `=TEXTSPLIT("Ava Jackson"," ")` | Ava │ Jackson |

ⓜ = Microsoft 365 only.
