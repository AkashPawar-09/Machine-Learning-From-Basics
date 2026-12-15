# 01 - Understanding Your Data

## Table of Contents

1. [Questions We Ask About Data](#1-questions-we-ask-about-data)
2. [About the Dataset](#2-about-the-dataset)
3. [How Big is the Data? (shape)](#3-how-big-is-the-data-shape)
4. [What Does the Data Look Like? (head, tail, sample)](#4-what-does-the-data-look-like-head-tail-sample)
5. [What Are the Columns and Types? (columns, dtypes, info)](#5-what-are-the-columns-and-types-columns-dtypes-info)
6. [Are There Missing Values? (isnull and sum)](#6-are-there-missing-values-isnull-and-sum)
7. [What Do the Numbers Look Like? (describe)](#7-what-do-the-numbers-look-like-describe)
8. [What Is in the Text Columns? (nunique, unique, value_counts)](#8-what-is-in-the-text-columns-nunique-unique-value_counts)
9. [Are There Duplicate Rows? (duplicated and sum)](#9-are-there-duplicate-rows-duplicated-and-sum)
10. [How Are Columns Related? (corr)](#10-how-are-columns-related-corr)
11. [Other Useful Functions](#11-other-useful-functions)
12. [Practice Questions](#12-practice-questions)
13. [Summary](#summary)
14. [Further Reading](#further-reading)

---

## 1. Questions We Ask About Data

When you get a new dataset, do not start modelling right away. First ask simple questions about it. Each question has one or more pandas functions.

| Question                              | Function                                  | What it tells you                               |
| ------------------------------------- | ----------------------------------------- | ----------------------------------------------- |
| How big is the data?                  | `df.shape`                                | Number of rows and columns                      |
| What does it look like?               | `df.head()`, `df.tail()`, `df.sample()`   | First rows, last rows, or random rows           |
| What are the columns and their types? | `df.columns`, `df.dtypes`, `df.info()`    | Column names, data types, non-null counts       |
| Are there missing values?             | `df.isnull().sum()`                       | Missing count in each column                    |
| What do the numbers look like?        | `df.describe()`                           | Mean, spread, minimum, maximum, quartiles       |
| What is in the text columns?          | `nunique()`, `unique()`, `value_counts()` | Number of categories and how often each appears |
| Are there duplicate rows?             | `df.duplicated().sum()`                   | Number of repeated rows                         |
| How are the columns related?          | `df.corr()`                               | Correlation between numeric columns             |


After checking the types, the next functions depend on the type of column:

```mermaid
flowchart TD
    A{"What is the column type?"} -->|"Numeric: int64, float64"| B["describe, corr, skew"]
    A -->|"Text: object"| C["nunique, unique, value_counts"]
    B --> D(["Understand spread and relationships"])
    C --> E(["Understand categories and counts"])
```

---

## 2. About the Dataset

The file `titanic_sample_200.csv` is used for practice. It has **200 rows** and **9 columns**, with 4 numeric and 5 text columns. It is real passenger data from the Titanic dataset (from the `seaborn-data` repository on GitHub): 200 randomly chosen passengers and 9 of the original 15 columns. It has missing values and duplicate rows, as real data does.

| Column     | Type    | Meaning                                                          |
| ---------- | ------- | ---------------------------------------------------------------- |
| `sex`      | text    | Passenger sex: male or female                                    |
| `age`      | numeric | Age in years (some values are missing)                           |
| `sibsp`    | numeric | Number of siblings and spouses on board                          |
| `parch`    | numeric | Number of parents and children on board                          |
| `fare`     | numeric | Ticket fare paid                                                 |
| `embarked` | text    | Port of boarding: C (Cherbourg), Q (Queenstown), S (Southampton) |
| `class`    | text    | Ticket class: First, Second, or Third                            |
| `deck`     | text    | Deck letter of the cabin (many values are missing)               |
| `alive`    | text    | Survived or not: yes or no                                       |

---

## 3. How Big is the Data? (shape)

**Concept:** `shape` tells you how many rows (samples) and columns (features) the data has. You need to know the size before you plan anything else.

```python
df.shape            # (rows, columns)
df.shape[0]         # number of rows
df.shape[1]         # number of columns
len(df)             # number of rows
df.size             # total number of cells
```

Notes:

- `shape` is an attribute, so there are no brackets: `df.shape`, not `df.shape()`.
- It returns a tuple in the form `(rows, columns)`.
- `size` is rows times columns.
- Large row counts need more memory and time, and very few rows can be too little for a model.

---

## 4. What Does the Data Look Like? (head, tail, sample)

**Concept:** look at a few real rows to understand what each column holds, and spot odd values or wrong formats early.

```python
df.head()                        # first 5 rows (default)
df.head(10)                      # first 10 rows
df.tail()                        # last 5 rows
df.sample(5)                     # 5 random rows
df.sample(5, random_state=1)     # same random rows every time
df.sample(frac=0.1)              # a random 10 percent of the rows
```

Notes:

- `head()` shows the top, `tail()` shows the bottom, and `sample()` picks random rows.
- Prefer `sample()` when the data is sorted (for example by date or by class), because `head()` would then show only one kind of row.
- `random_state` fixes the random choice so that results can be repeated.
- Look for: strange values, text in number columns, blank cells, and inconsistent spelling.

---

## 5. What Are the Columns and Types? (columns, dtypes, info)

**Concept:** know the column names and the data type of each, because the type decides what you can do with a column.

```python
df.columns        # column names
df.dtypes         # data type of each column
df.info()         # full summary of the table
```

How to read `info()`:

| Part             | Meaning                                                               |
| ---------------- | --------------------------------------------------------------------- |
| `entries`        | Number of rows                                                        |
| `Non-Null Count` | Values that are present. Less than the row count means missing values |
| `Dtype`          | Data type of the column                                               |
| `memory usage`   | Memory used by the table                                              |

Common data types:

| Dtype        | Meaning                                             |
| ------------ | --------------------------------------------------- |
| `int64`      | Whole numbers                                       |
| `float64`    | Decimal numbers (columns with `NaN` are also float) |
| `object`     | Text (strings)                                      |
| `bool`       | `True` or `False`                                   |
| `datetime64` | Dates and times                                     |

Notes:

- `columns` and `dtypes` are attributes (no brackets), while `info()` is a method (with brackets).
- A column with missing values cannot be plain integer, so pandas stores it as `float64`.
- Check that each type makes sense. Numbers stored as `object`, or dates stored as `object`, need conversion later (with `astype()` or `pd.to_datetime()`).
- In newer pandas versions (3.0 and above), text columns may show `str` instead of `object`.

---

## 6. Are There Missing Values? (isnull and sum)

**Concept:** `isnull()` turns the table into `True` (missing) and `False` (present). `sum()` then counts the `True` values in each column, because `True` counts as `1`.

```python
df.isnull()                              # True or False for every cell
df.isnull().sum()                        # missing count per column
(df.isnull().mean() * 100).round(1)      # missing percentage per column
df.isnull().sum().sum()                  # total missing values
df.isnull().sum().sort_values(ascending=False)   # most missing first
df[df.isnull().any(axis=1)]              # rows that have any missing value
```

Notes:

- `isna()` does the same thing as `isnull()`, and `notnull()` is the opposite.
- The percentage is often more useful than the count. A column with a very high missing percentage may not be useful at all.
- Missing values can also hide as text like `'?'`, `'NA'`, `'-'`, or as `0`. Check the unique values of suspicious columns.
- How to fix missing values is covered later in feature engineering.

---

## 7. What Do the Numbers Look Like? (describe)

**Concept:** `describe()` gives the main statistics of every numeric column in one table, so you can see the centre, spread, and range of the data.

```python
df.describe()                     # numeric columns
df.describe().round(2)            # rounded to 2 decimals
df.describe(include='object')     # text columns
df.describe(include='all')        # all columns
df['fare'].describe()             # one column only
```

| Row          | Meaning                                           |
| ------------ | ------------------------------------------------- |
| `count`      | Number of non-missing values                      |
| `mean`       | Average                                           |
| `std`        | Standard deviation, how spread out the values are |
| `min`, `max` | Smallest and largest value                        |
| `25%`, `75%` | First and third quartile                          |
| `50%`        | Median, the middle value                          |

For text columns, the rows are different:

| Row      | Meaning                         |
| -------- | ------------------------------- |
| `count`  | Number of non-missing values    |
| `unique` | Number of different values      |
| `top`    | Most common value               |
| `freq`   | How often the top value appears |

What to look for:

- `count` lower than the number of rows means missing values in that column.
- Compare `mean` and `50%` (median). If the mean is much higher or lower than the median, the data is skewed or has outliers.
- Check `min` and `max` for impossible values (for example, a negative age).
- A large `std` compared to the mean means the values vary a lot.

---

## 8. What Is in the Text Columns? (nunique, unique, value_counts)

**Concept:** `describe()` is for numbers. For text (categorical) columns, ask how many different categories exist and how often each one appears.

```python
df['class'].nunique()                    # number of different values
df['class'].unique()                     # the different values
df['class'].value_counts()               # count of each value
df['class'].value_counts(normalize=True) # share of each value (0 to 1)
df['deck'].value_counts(dropna=False)    # also count the missing values
df.nunique()                             # unique count for every column
```

| Function                       | Returns                                             |
| ------------------------------ | --------------------------------------------------- |
| `nunique()`                    | A number: how many different values (ignores `NaN`) |
| `unique()`                     | An array of the different values (includes `NaN`)   |
| `value_counts()`               | Each value with its count, highest first            |
| `value_counts(normalize=True)` | Each value with its proportion                      |

Notes:

- `value_counts()` skips missing values by default. Use `dropna=False` to see them.
- A column with only 2 unique values is a binary column. A column where every row is unique (like an ID) is rarely useful for modelling.
- Look for spelling variations of the same category (for example `male`, `Male`, `M`).
- The balance of categories matters, especially for the target column. Strongly unequal counts mean an imbalanced dataset.

---

## 9. Are There Duplicate Rows? (duplicated and sum)

**Concept:** `duplicated()` marks a row `True` if all its column values are the same as an earlier row. `sum()` counts them. Duplicates can bias a model because the same example is counted more than once.

```python
df.duplicated()                       # True or False for every row
df.duplicated().sum()                 # number of duplicate rows
df[df.duplicated()]                   # show the duplicate rows
df[df.duplicated(keep=False)]         # show all copies, including the first
df.duplicated(subset=['sex', 'age', 'fare']).sum()   # check selected columns only
```

Notes:

- By default `keep='first'`: the first copy is treated as the original (`False`) and the later copies are marked `True`.
- The whole row must match. Two rows with the same value in one column are not duplicates.
- In some datasets, rows that look the same are real different cases (for example, two passengers with the same details). Think about the data before removing them.
- Removing duplicates is done with `df.drop_duplicates()`, which belongs to the cleaning step.

---

## 10. How Are Columns Related? (corr)

**Concept:** `corr()` measures how strongly two numeric columns move together. The value is between `-1` and `+1` (Pearson correlation by default).

```python
df.corr(numeric_only=True)                  # all numeric columns
df.corr(numeric_only=True).round(2)         # rounded
df.corr(numeric_only=True)['fare']          # every column compared with fare
df.corr(numeric_only=True, method='spearman')   # rank-based correlation
```

```mermaid
flowchart TD
    A{"Correlation value?"} -->|"Close to +1"| B(["Strong positive: both increase together"])
    A -->|"Close to -1"| C(["Strong negative: one increases, the other decreases"])
    A -->|"Close to 0"| D(["No linear relationship"])
```

| Value            | Meaning                       |
| ---------------- | ----------------------------- |
| `+1`             | Perfect positive relationship |
| `0.7` to `0.9`   | Strong positive               |
| `0`              | No linear relationship        |
| `-0.7` to `-0.9` | Strong negative               |
| `-1`             | Perfect negative relationship |

Notes:

- The diagonal is always `1`, because a column is perfectly related to itself. The table is also symmetric.
- Use `numeric_only=True` when the data has text columns, otherwise newer pandas versions raise an error.
- Correlation finds only linear relationships and does not prove cause and effect.
- Missing values are ignored pair by pair.
- A feature that is highly correlated with the target may be useful. Two features highly correlated with each other carry similar information.
- A heatmap makes the table easy to read: `sns.heatmap(df.corr(numeric_only=True), annot=True)` (needs `import seaborn as sns`).

---

## 11. Other Useful Functions

| Function                                            | Purpose                                                                                  |
| --------------------------------------------------- | ---------------------------------------------------------------------------------------- |
| `df.select_dtypes(include='number')`                | Keep only numeric columns (use `include='object'` for text)                              |
| `df.skew(numeric_only=True)`                        | Skewness of each numeric column. Near `0` is symmetric, positive means a long right tail |
| `df.count()`                                        | Non-missing values per column                                                            |
| `df.groupby('class')['fare'].mean()`                | Average of a column for each category                                                    |
| `df['age'].min()`, `.max()`, `.mean()`, `.median()` | Single statistics for one column                                                         |
| `df.memory_usage(deep=True)`                        | Memory used by each column                                                               |
| `df.T`                                              | Transpose: swap rows and columns (handy for wide tables)                                 |

---

## Summary

| Function                      | Question it answers        | Remember                                        |
| ----------------------------- | -------------------------- | ----------------------------------------------- |
| `df.shape`                    | How big?                   | Tuple of rows and columns, no brackets          |
| `df.head()`, `df.sample()`    | What does it look like?    | Use `sample()` for random rows                  |
| `df.columns`, `df.dtypes`     | Names and types?           | Attributes, no brackets                         |
| `df.info()`                   | Types and non-null counts? | Spot wrong types and missing values             |
| `df.isnull().sum()`           | Missing values?            | Count per column, and use `.mean()` for percent |
| `df.describe()`               | Basic statistics?          | Compare mean and median, check min and max      |
| `nunique()`, `value_counts()` | What is in text columns?   | Categories and their counts                     |
| `df.duplicated().sum()`       | Duplicate rows?            | Whole row must match                            |
| `df.corr(numeric_only=True)`  | Relationships?             | From `-1` to `+1`, not cause and effect         |

Quick first look at any new dataset:

```python
df = pd.read_csv('data.csv')
print(df.shape)
print(df.head())
df.info()
print(df.isnull().sum())
print(df.describe())
print(df.describe(include='object'))
print(df.duplicated().sum())
print(df.corr(numeric_only=True))
```

---

## Further Reading

GeeksforGeeks page

- [Pandas Cheat Sheet](https://www.geeksforgeeks.org/pandas/pandas-cheat-sheet/): covers `info()`, `describe()`, and other common commands.

Documentation

- [pandas User Guide](https://pandas.pydata.org/docs/user_guide/index.html): start with "10 minutes to pandas".