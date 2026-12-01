# EX209 · Dynamic chart with a drop-down — Solution

[⬅ Problem statement](../../exercises/advanced/03_visualization.md#ex209) · [Solutions index](README.md) · [📘 Topic guide](../../visualization/README.md)

**Concept:** Dynamic chart (INDEX + validation) · **Difficulty:** ⭐⭐⭐ Challenging

## Formula

```excel
=INDEX(Targets!C$2:C$9,MATCH($B$1,Targets!$A$2:$A$9,0))
```

## Step-by-step

1. B1: Data Validation list from Targets!A2:A9.
2. Row 3: months; row 4: `=INDEX(Targets!C$2:C$9,MATCH($B$1,Targets!$A$2:$A$9,0))` copied across.
3. Chart row 3:4. Change B1 → chart redraws.

## How it works & expected result

**January value when Farhan Ali is selected:**

| | Verified result |
|---|---|
| Result | `7,000` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **30** (EX209).
The checking formula used there:

```excel
=INDEX(Targets!C2:C9,MATCH("Farhan Ali",Targets!A2:A9,0))
```
