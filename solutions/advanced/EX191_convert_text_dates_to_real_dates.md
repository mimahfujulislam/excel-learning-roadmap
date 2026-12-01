# EX191 · Convert text dates to real dates — Solution

[⬅ Problem statement](../../exercises/advanced/01_data_management.md#ex191) · [Solutions index](README.md) · [📘 Topic guide](../../data-analysis/README.md)

**Concept:** DATEVALUE / Text to Columns / Power Query · **Difficulty:** ⭐⭐⭐ Challenging

## Formula

```excel
=IF(ISNUMBER(--E2),--E2,DATEVALUE(E2))
```

## Step-by-step

1. `--E2` (double minus) converts text that Excel recognises as a date; DATEVALUE does the same for text dates.
2. Format the column as `dd-mmm-yyyy` to confirm the conversion — failures show #VALUE!.

## How it works & expected result

**Expected result:** Mixed text dates such as `2024-09-30`, `01/24/2024` and `17-Mar-2025` are converted. Results depend on your system date order (US m/d/y assumed). The most reliable way is **Power Query → Change Type → Using Locale**, covered in the Power Query exercises.

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **12** (EX191).
