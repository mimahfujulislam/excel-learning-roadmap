# Contributing

[⬅ Main README](README.md)

Thank you for helping make this the best free Excel course on GitHub! Every kind of contribution helps: fixing a typo, clarifying an explanation, adding an exercise, translating a lesson or creating a new project.

## Ground rules

1. **Beginner-first language.** Explain every term before you use it. Short sentences. One idea per paragraph.
2. **Problems and answers stay separate.** Never put a solution, a formula answer or a result value inside an `exercises/` file. Answers go only into `solutions/`.
3. **Every exercise has exactly one solution file**, and the problem statement links to it with a relative link.
4. **Use the shared datasets.** Prefer the existing data in `datasets/` so learners stay in one familiar "company". If you add a dataset, document every column in `datasets/README.md`.
5. **Verify every number.** Results in solutions and project READMEs must come from recalculating a real workbook, not from mental arithmetic.
6. **Mark version requirements.** Anything that needs Microsoft 365 / Excel 2021+ must say so and give an alternative for older versions.
7. **Be respectful.** Follow a simple code of conduct: be kind, assume good intent, no harassment.

## File naming conventions

| Item | Pattern | Example |
|---|---|---|
| Lesson | `NN_topic_name.md` (lower case, underscores) | `03_conditional_aggregation.md` |
| Exercise topic file | `exercises/<level>/NN_topic.md` | `exercises/intermediate/06_lookup_functions.md` |
| Exercise ID | `EXnnn` — three digits, never reused | `EX247` |
| Solution file | `solutions/<level>/EXnnn_short_title.md` | `solutions/intermediate/EX247_lookup_supplier.md` |
| Project folder | `projects/NN-kebab-case-name/` | `projects/11-cash-flow-forecast/` |
| Workbook | `snake_case.xlsx` | `cash_flow_forecast.xlsx` |
| Levels | `beginner` (L1), `basic` (L2), `intermediate` (L3–6), `advanced` (L7–10) | |

New exercises get the **next free ID** (currently EX247), even if they belong to an earlier topic, so existing links never break.

## Exercise template (in the topic file)

```markdown
<a id="ex247"></a>
### EX247 · Short descriptive title

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in excel_practice_data.xlsx) |
| **Concept / function** | XLOOKUP |

**Problem**

Clear business-style question. Say where to put the result (sheet/cell/column).

**Expected output:** Describe the *form* of the answer (e.g. "one currency value", "a name per row") — not the answer itself.

➡️ **Solution:** [EX247 solution](../../solutions/intermediate/EX247_short_title.md)
```

Also add the exercise to the table at the top of the topic file and to the level `README.md`.

## Solution template

```markdown
# EX247 · Short descriptive title — Solution

[⬅ Problem statement](../../exercises/intermediate/06_lookup_functions.md#ex247) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/lookup-functions/02_xlookup.md)

## Formula
## Step-by-step (for UI tasks)
## How it works & expected result   ← verified value(s)
## Alternative / older Excel versions
## Common mistake
## Check it yourself
```

## Verifying formulas

- Build the formula in a copy of `datasets/excel_practice_data.xlsx` and copy the result into the solution.
- If you maintain the generated solution workbooks, add a checking formula to the level's *Answers* sheet and make sure the workbook recalculates with **zero errors** (in Excel: Formulas → Error Checking; or with LibreOffice headless recalculation).
- For Microsoft 365-only functions, also verify the classic alternative.

## Lessons

Each lesson should contain, in this order where it makes sense: concept, syntax, examples on the datasets, step-by-step demonstration, common mistakes, real-world uses, practice links, and previous/next navigation links.

## Pull request checklist

- [ ] Problems contain no answers; every new exercise has its own solution file
- [ ] All relative links work (a link checker is a good idea: e.g. `markdown-link-check`)
- [ ] Numbers verified in Excel; version requirements stated
- [ ] File names follow the conventions above
- [ ] `CHANGELOG.md` updated

## How to submit

1. Fork the repository and create a branch: `git checkout -b add-ex247-xlookup-supplier`.
2. Commit with a clear message: `Add EX247: supplier lookup with XLOOKUP`.
3. Open a pull request describing what you changed and how you verified it.

Found a mistake but don't want to edit? Open an **issue** with the file name, what is wrong and (if you know) the correct version.
