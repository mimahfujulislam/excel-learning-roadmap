# EX019 · Custom date formats — Solution

[⬅ Problem statement](../../exercises/beginner/04_formatting.md#ex019) · [Solutions index](README.md) · [📘 Topic guide](../../fundamentals/09_formatting_cells.md)

**Concept:** Date and time formatting · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=TEXT(Sales!B2,"ddd, dd-mmm-yyyy")
```

## Step-by-step

1. Select B2:B1001 → `Ctrl+1` → **Number** tab → **Custom**.
2. In *Type* enter `ddd, dd-mmm-yyyy` → OK.
3. Select C2:C1001 → `Ctrl+1` → Custom → `mmmm yyyy` → OK.
4. Codes: `d`=day, `ddd`=short weekday, `mmm`=short month, `mmmm`=full month, `yyyy`=4-digit year.

## How it works & expected result

**`TEXT` shows how the first order date displays with that format code:**

| | Verified result |
|---|---|
| Result | `Wed, 01-Jan-2025` |

## Check it yourself

Open [`beginner_solutions_workbook.xlsx`](beginner_solutions_workbook.xlsx) → sheet **Answers** → row **20** (EX019).
