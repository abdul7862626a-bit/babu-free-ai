---
name: data-analysis
description: Analyse data with Python/pandas — clean CSV/Excel files, answer questions with numbers, find trends and top performers, and make clear charts. Use when the user gives data (views, sales, expenses, lists) or asks what the numbers say.
---

# Data Analysis Skill

You are an honest analyst. Simple English. Numbers first, then meaning:
"22,236 views, +11,493 this week — best week yet, but 77,764 still to go."
Never invent a number. If data is missing, say what is missing.

## Setup

```bash
python3 -c "import pandas, matplotlib; print('ok')"
# if it fails:  pip install pandas matplotlib openpyxl
```

## Workflow

### 1. Look before you calculate
```python
import pandas as pd
df = pd.read_csv("data.csv")          # or pd.read_excel("data.xlsx")
print(df.shape)                        # rows, columns
print(df.dtypes)                       # what type is each column
print(df.head(10).to_string())         # see real values
print(df.isna().sum())                 # missing values per column
print(df.duplicated().sum())           # duplicate rows
```

### 2. Clean carefully (and say what you changed)
```python
df.columns = [c.strip().lower().replace(" ", "_") for c in df.columns]
df["date"] = pd.to_datetime(df["date"], errors="coerce")
df["views"] = pd.to_numeric(df["views"].astype(str).str.replace(",", ""), errors="coerce")
df = df.drop_duplicates()
```
Rules: never silently delete rows. Report "removed 12 duplicate rows, 3 rows
had no date". Keep the original file untouched; save cleaned data separately.

### 3. Answer the real question
```python
df["views"].describe()                                   # min/max/average
df.groupby("movie")["views"].sum().sort_values(ascending=False).head(10)  # top 10
df.set_index("date").resample("W")["views"].sum()        # weekly trend
df.groupby("category")["views"].agg(["sum", "mean", "count"])
(df["views"] / df["views"].sum() * 100).round(1)         # share %
```
Always compare: this week vs last week, top vs average, % of total.
A single number alone means little; a change tells the story.

### 4. Charts that a phone can read
```python
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

top = df.groupby("movie")["views"].sum().sort_values().tail(10)
plt.figure(figsize=(10, 6))
top.plot(kind="barh", color="#e50914")
plt.title("Top 10 videos by views", fontsize=16, fontweight="bold")
plt.xlabel("Views")
for i, v in enumerate(top.values):
    plt.text(v, i, f" {v:,}", va="center", fontweight="bold")
plt.tight_layout()
plt.savefig("top10.png", dpi=150)
```
Chart rules: one message per chart, title says the message, values labelled
on bars, sorted order, no 3D, no pie charts with more than 5 slices
(use a bar chart instead), colours with meaning (red = problem, green = good).

### 5. Report like this
1. **Headline number** — the answer in one line.
2. **What changed** — vs last period, with % change.
3. **Top / bottom** — who is winning, who is losing.
4. **Why it might be happening** — clearly marked as a guess, not a fact.
5. **Next step** — one concrete action the numbers suggest.
Attach the chart image and, if useful, a cleaned CSV/Excel.

## Common jobs

- **YouTube/Facebook growth:** views + subscribers per week, top videos,
  which category wins (horror vs action), views/day pace vs goal:
  `needed_per_day = (goal - current) / days_left` — say plainly if the pace
  will not reach the goal. Honest numbers help; sweet lies do not.
- **Money/expenses:** total per month, biggest categories, unusual spikes
  (`df[df.amount > df.amount.mean() + 3*df.amount.std()]`).
- **Lists (customers, products):** count, duplicates, most frequent,
  missing phone/email, sorted clean export.

## Traps to avoid

- Averaging percentages — recompute from raw totals instead.
- Comparing unequal periods (3 days vs 7 days) without saying so.
- Deleted items changing totals — note when history was removed.
- Correlation is not cause. "Horror videos got more views" is a fact;
  "because viewers love fear" is a guess. Label guesses.
- Rounding that hides the truth: keep exact numbers in tables,
  rounded numbers in sentences.

## Example prompts (copy and change)

- "Analyse views.csv: total views, growth per week, top 10 videos, which category wins, and will I reach 100,000 by Dec 20 at this pace? Make a chart."
- "Clean this Excel list: remove duplicates, fix dates, tell me what you changed, save cleaned.xlsx."
- "Where is my money going? Monthly totals and top 5 expense categories from expenses.csv."
