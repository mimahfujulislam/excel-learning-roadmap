# EX202 · Horizontal bar chart of sales reps — Solution

[⬅ Problem statement](../../exercises/advanced/03_visualization.md#ex202) · [Solutions index](README.md) · [📘 Topic guide](../../visualization/README.md)

**Concept:** Bar chart · **Difficulty:** ⭐ Easy

## Step-by-step

1. Bar charts plot the first category at the **bottom** — sort the source ascending to put the largest on top (or Format Axis → *Categories in reverse order*).
2. Insert → Bar → Clustered Bar.

## How it works & expected result

**Sample values (Alice Morgan, Emma Brooks, Grace Liu):**

| | Verified result |
|---|---|
| Value 1 | `117,263.16` |
| Value 2 | `123,743.68` |
| Value 3 | `120,991.78` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **23** (EX202).
The checking formula used there:

```excel
=SUMIF(Sales!H2:H1001,"Alice Morgan",Sales!L2:L1001)
```
