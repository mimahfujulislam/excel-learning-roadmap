# EX032 · Set a print area and page break — Solution

[⬅ Problem statement](../../exercises/beginner/06_page_layout_printing.md#ex032) · [Solutions index](README.md) · [📘 Topic guide](../../fundamentals/12_page_layout_printing.md)

**Concept:** Print area & page breaks · **Difficulty:** ⭐⭐ Medium

## Step-by-step

1. Data is sorted by date, so January orders are in the first rows. Find the last January row (it is the checking value below).
2. Select A1:N<last row> → **Page Layout → Print Area → Set Print Area**.
3. Click cell A41 → **Page Layout → Breaks → Insert Page Break**.
4. **View → Page Break Preview** shows blue lines for the print area and breaks.

## How it works & expected result

**The last January row number (header row + number of January orders):**

| | Verified result |
|---|---|
| Result | `61` |

## Check it yourself

Open [`beginner_solutions_workbook.xlsx`](beginner_solutions_workbook.xlsx) → sheet **Answers** → row **33** (EX032).
The checking formula used there:

```excel
=COUNTIFS(Sales!B2:B1001,">="&DATE(2025,1,1),Sales!B2:B1001,"<"&DATE(2025,2,1))+1
```
