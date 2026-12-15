# 02 - Univariate Analysis

## Table of Contents

1. [What is Univariate Analysis?](#1-what-is-univariate-analysis)
2. [Nature of Data](#2-nature-of-data)
3. [Setup](#3-setup)
4. [Countplot (Categorical Data)](#4-countplot-categorical-data)
5. [Pie Chart (Categorical Data)](#5-pie-chart-categorical-data)
6. [Histogram (Numerical Data)](#6-histogram-numerical-data)
7. [Distplot (Numerical Data)](#7-distplot-numerical-data)
8. [Boxplot (Numerical Data)](#8-boxplot-numerical-data)
9. [Statistics: Mean, Skewness and More](#9-statistics-mean-skewness-and-more)
10. [Summary](#summary)
11. [Further Reading](#further-reading)

---

## 1. What is Univariate Analysis?

**Univariate analysis** means studying **one column (variable) at a time**. "Uni" means one. It is the first step of EDA (Exploratory Data Analysis), done before looking at relationships between columns.

What we want to learn about each column:

- **Distribution:** how the values are spread (shape).
- **Central tendency:** the typical value (mean, median, mode).
- **Spread:** how far values vary (standard deviation, range).
- **Outliers:** values far away from the rest.
- **Counts:** for categories, how often each one appears.

---

## 2. Nature of Data

The kind of analysis depends on the type of the column.

| Data type                 | Meaning                        | Subtypes                                                                    | Example columns                                         |
| ------------------------- | ------------------------------ | --------------------------------------------------------------------------- | ------------------------------------------------------- |
| Numerical (quantitative)  | Numbers you can calculate with | **Discrete:** countable whole numbers. **Continuous:** any value in a range | `sibsp`, `parch` (discrete), `age`, `fare` (continuous) |
| Categorical (qualitative) | Labels or groups               | **Nominal:** no order. **Ordinal:** has an order                            | `sex`, `embarked` (nominal), `class` (ordinal)          |

Notes:

- Decide the type by meaning, not by how the column is stored. For example, ticket class stored as `1`, `2`, `3` is still categorical.
- A column with only two values (for example `yes` or `no`) is called binary.
- `object` columns in pandas are usually categorical, and `int64` or `float64` columns are usually numerical.

```mermaid
flowchart TD
    A{"What is the column type?"} -->|"Categorical"| B["countplot, pie chart, value_counts()"]
    A -->|"Numerical"| C["histogram, distplot, boxplot"]
    C --> D["Statistics: mean, median, std, skew"]
    B --> E(["Counts and shares of each category"])
    D --> F(["Shape, centre, spread and outliers"])
```

---

## 3. Setup

```python
import pandas as pd
import numpy as np
import matplotlib.pyplot as plt     # basic plotting
import seaborn as sns               # nicer statistical plots

df = pd.read_csv('titanic_sample_200.csv')
```

Every plot below needs `plt.show()` at the end in a script. In Jupyter Notebook the plot usually appears without it.

---

## 4. Countplot (Categorical Data)

**Concept:** a countplot draws one bar for each category. The bar height is the number of rows (count) in that category. Seaborn does the counting for you.

```python
sns.countplot(x='class', data=df)                      # vertical bars
sns.countplot(y='class', data=df)                      # horizontal bars
sns.countplot(x='class', data=df, color='steelblue')   # one colour for all bars

plt.title('Passengers in each class')
plt.xlabel('Class')
plt.ylabel('Count')
plt.show()
```

Without seaborn:

```python
df['class'].value_counts().plot(kind='bar')    # same idea with pandas
```

Numbers behind the plot:

```python
df['class'].value_counts()                      # counts
df['class'].value_counts(normalize=True) * 100  # percentages
```

Example with a small list (not the dataset):

| Data: `A, B, A, C, A, B` | Count | Percentage |
| ------------------------ | ----- | ---------- |
| A                        | 3     | 50.0       |
| B                        | 2     | 33.3       |
| C                        | 1     | 16.7       |

Notes:

- Use `x=` for vertical bars and `y=` for horizontal bars. Horizontal bars are better when category names are long.
- `order=` controls the order of the bars.
- Missing values (`NaN`) are not shown as a bar.
- `countplot` counts rows by itself. `barplot` is different: you must give it the heights.
- Adding `hue=` splits bars by a second column. That is bivariate analysis, which comes later.
- Do not use it for a numerical column with many different values, because that gives hundreds of bars.

---

## 5. Pie Chart (Categorical Data)

**Concept:** a pie chart shows each category as a slice of a circle. The slice size is the share of that category in the whole.

```python
counts = df['class'].value_counts()      # pie chart needs counts first

# Without percentage
counts.plot(kind='pie')
plt.show()

# With percentage
counts.plot(kind='pie', autopct='%0.1f%%')
plt.show()
```

The same with matplotlib:

```python
plt.pie(counts.values, labels=counts.index)                         # without percentage
plt.pie(counts.values, labels=counts.index, autopct='%0.1f%%')      # with percentage
plt.show()
```

Useful options:

```python
counts.plot(kind='pie', autopct='%0.1f%%', startangle=90)              # first slice starts at the top
plt.pie(counts.values, labels=counts.index, autopct='%d%%')            # whole-number percent
plt.pie(counts.values, labels=counts.index, explode=[0.1, 0, 0])       # pull out the first slice
plt.ylabel('')                                                         # remove the extra label pandas adds
```

| `autopct` value | Shows                       |
| --------------- | --------------------------- |
| `'%0.1f%%'`     | One decimal, like `50.5%`   |
| `'%0.2f%%'`     | Two decimals, like `50.50%` |
| `'%d%%'`        | Whole number, like `50%`    |

Notes:

- The `%%` in `autopct` prints a real `%` sign.
- `explode` needs one value for each slice.
- Use a pie chart only for a few categories (about 5 or fewer) when you want to show the share of a whole.
- With many categories, or slices of similar size, the countplot is easier to read.
- The slices always add up to 100 percent.

---

## 6. Histogram (Numerical Data)

**Concept:** a histogram splits the range of a numerical column into equal-width intervals called **bins**, and counts how many values fall in each bin. The bar height is that count. The bars touch each other because the values are continuous.

```python
plt.hist(df['age'].dropna())                                  # default: 10 bins
plt.hist(df['age'].dropna(), bins=20)                         # 20 bins
plt.hist(df['age'].dropna(), bins=[0, 10, 20, 30, 40, 50, 60, 70, 80])   # your own bin edges
plt.hist(df['age'].dropna(), bins=20, edgecolor='black')      # outline the bars

plt.xlabel('Age')
plt.ylabel('Number of passengers')
plt.title('Age distribution')
plt.show()
```

pandas shortcut:

```python
df['age'].hist(bins=20)
```

Notes about bins:

- Bin width = (max - min) / number of bins. Example: values from `0` to `80` with `bins=8` gives a width of `10`.
- Too few bins hide the shape, and too many bins show only noise. Try a few values like `10`, `20`, `30`.
- `bins` can also be a list of edges, which is useful for fixed groups such as age groups.
- `density=True` shows density instead of counts, and `bins='auto'` lets numpy pick the number.
- `plt.hist` fails on `NaN`, so use `.dropna()`. The pandas `.hist()` and seaborn's `histplot` skip `NaN` by themselves.

What to look for :

| Shape                  | Meaning                                                       |
| ---------------------- | ------------------------------------------------------------- |
| Bell-shaped, symmetric | Values cluster around the centre (like a normal distribution) |
| Long tail on the right | Right (positive) skew: a few very large values                |
| Long tail on the left  | Left (negative) skew: a few very small values                 |
| Two peaks              | Bimodal: probably two different groups mixed together         |
| Flat                   | Uniform: all ranges are about equally common                  |

---

## 7. Distplot (Numerical Data)

**Concept:** `distplot` draws a histogram together with a smooth curve called the **KDE** (Kernel Density Estimation). The KDE is a smooth estimate of the shape of the distribution, so you can see the shape without depending on the bin choice.

```python
sns.distplot(df['age'].dropna())                 # histogram + KDE curve
sns.distplot(df['age'].dropna(), kde=False)      # histogram only
sns.distplot(df['age'].dropna(), hist=False)     # KDE curve only
sns.distplot(df['age'].dropna(), bins=20)        # choose the number of bins
plt.show()
```

`distplot` is deprecated (since seaborn 0.11) and may be removed in future versions, so you will see a warning. Use these modern functions instead:

```python
sns.histplot(df['age'], kde=True)      # histogram + KDE curve (replaces distplot)
sns.histplot(df['age'], bins=20)       # histogram only
sns.kdeplot(df['age'])                 # KDE curve only
sns.displot(df['age'], kde=True)       # figure-level version, same idea
plt.show()
```

| Old code                      | Modern replacement          |
| ----------------------------- | --------------------------- |
| `sns.distplot(x)`             | `sns.histplot(x, kde=True)` |
| `sns.distplot(x, kde=False)`  | `sns.histplot(x)`           |
| `sns.distplot(x, hist=False)` | `sns.kdeplot(x)`            |

Notes:

- The KDE curve is smooth, and the total area under it is `1`. Its y-axis is density, not a count.
- `histplot` shows counts by default, and `distplot` showed density by default.
- A narrow, wiggly curve means the estimate follows the data very closely. A wide, smooth curve means it is more general (control it in `kdeplot` with `bw_adjust`).
- The KDE can extend a little beyond the real minimum and maximum of the data, so do not read values from the tails.
- The shape reading is the same as for the histogram: symmetric, skewed, or bimodal.

---

## 8. Boxplot (Numerical Data)

**Concept:** a boxplot summarizes a numerical column with five numbers: minimum, Q1, median, Q3, and maximum. The box covers the middle 50 percent of the data. Points far outside are drawn as dots and are the outliers.

```python
sns.boxplot(x=df['age'])             # horizontal
sns.boxplot(y=df['age'])             # vertical
df['age'].plot(kind='box')           # pandas
plt.boxplot(df['age'].dropna())      # matplotlib (remove NaN first)
plt.show()
```

The numbers behind the box:

```python
q1 = df['age'].quantile(0.25)
q3 = df['age'].quantile(0.75)
iqr = q3 - q1                        # box height
lower = q1 - 1.5 * iqr               # lower fence
upper = q3 + 1.5 * iqr               # upper fence

df[(df['age'] < lower) | (df['age'] > upper)]    # rows that are outliers
```

| Part of the boxplot      | Meaning                                      |
| ------------------------ | -------------------------------------------- |
| Line inside the box      | Median (`50%`)                               |
| Box edges                | Q1 (`25%`) and Q3 (`75%`)                    |
| Box height               | IQR = Q3 - Q1                                |
| Whiskers                 | Furthest values still inside the fences      |
| Fences                   | Lower: Q1 - 1.5 x IQR. Upper: Q3 + 1.5 x IQR |
| Dots beyond the whiskers | Outliers                                     |

```mermaid
flowchart TD
    A["Calculate Q1, Q3 and IQR = Q3 - Q1"] --> B["Lower fence = Q1 - 1.5 x IQR"]
    A --> C["Upper fence = Q3 + 1.5 x IQR"]
    B --> D{"Is the value outside the fences?"}
    C --> D
    D -->|"Yes"| E(["Outlier: drawn as a dot"])
    D -->|"No"| F(["Normal value: inside the whiskers"])
```

Example with a small list (not the dataset): `2, 4, 4, 5, 6, 7, 8, 9, 100`

| Step           | Value                           |
| -------------- | ------------------------------- |
| Q1, median, Q3 | `4`, `6`, `8`                   |
| IQR            | `8 - 4 = 4`                     |
| Lower fence    | `4 - 1.5 x 4 = -2`              |
| Upper fence    | `8 + 1.5 x 4 = 14`              |
| Outliers       | `100`, because it is above `14` |

Notes:

- The quartiles here use the default pandas method (linear interpolation), and other tools may give slightly different values.
- If the median line is closer to Q1 and the upper whisker is long, the data is right-skewed.
- A boxplot does not show the shape in detail (for example, two peaks). Use it together with a histogram.
- An outlier is not always an error. It can be a real extreme value, so check before removing it.

---

## 9. Statistics: Mean, Skewness and More

**Concept:** numbers describe a numerical column just like plots do.

```python
df['age'].mean()                            # average
df['age'].median()                          # middle value
df['age'].mode()[0]                         # most frequent value (mode() returns a Series)
df['age'].std()                             # standard deviation
df['age'].var()                             # variance
df['age'].min()                             # smallest value
df['age'].max()                             # largest value
df['age'].max() - df['age'].min()           # range
df['age'].quantile([0.25, 0.5, 0.75])       # quartiles
df['age'].skew()                            # skewness
df['age'].kurt()                            # kurtosis
df['age'].describe()                        # many statistics at once
```

| Statistic          | Meaning                                                | Note                                                              |
| ------------------ | ------------------------------------------------------ | ----------------------------------------------------------------- |
| Mean               | Sum of values divided by their count                   | Pulled strongly by outliers                                       |
| Median             | Middle value when sorted                               | Not affected by outliers                                          |
| Mode               | Most frequent value                                    | Also works for categorical columns                                |
| Standard deviation | Typical distance of values from the mean               | `0` means all values are equal                                    |
| Variance           | Square of the standard deviation                       | Units are squared                                                 |
| Skewness           | How lopsided the distribution is                       | See the table below                                               |
| Kurtosis           | How heavy the tails are (pandas gives excess kurtosis) | `0` is like a normal distribution, high means more extreme values |

**Skewness:**

| Skewness value   | Shape                                  | Mean and median               |
| ---------------- | -------------------------------------- | ----------------------------- |
| Close to `0`     | Symmetric                              | Mean is about equal to median |
| Greater than `0` | Right (positive) skew, long right tail | Mean is greater than median   |
| Less than `0`    | Left (negative) skew, long left tail   | Mean is less than median      |

Rule of thumb: between `-0.5` and `+0.5` is roughly symmetric, and beyond `-1` or `+1` is strongly skewed.

Example with a small list (not the dataset): `x = pd.Series([2, 4, 4, 5, 6, 7, 8, 9, 100])`

| Statistic | Value             | Reading                                                        |
| --------- | ----------------- | -------------------------------------------------------------- |
| Mean      | `145 / 9 = 16.11` | Pulled up by the value `100`                                   |
| Median    | `6`               | A better "typical" value here                                  |
| Mode      | `4`               | Appears twice                                                  |
| Std       | `31.53`           | Very large because of the outlier                              |
| Skew      | `2.97`            | Strongly right-skewed, and the mean is greater than the median |

Notes:

- pandas skips `NaN` automatically in these functions, so `dropna()` is not needed.
- pandas `std()` divides by `n - 1` (sample standard deviation), while `np.std()` divides by `n` by default.
- If the data is skewed, prefer the median to describe the typical value.
- For a categorical column the useful statistics are `value_counts()`, `mode()`, and `nunique()`.
- Skew and kurtosis help you decide later whether a transformation (like log) is needed.

---

## Summary

| Column type | Tool                        | What to look for                               |
| ----------- | --------------------------- | ---------------------------------------------- |
| Categorical | `countplot`                 | Which categories are common or rare, imbalance |
| Categorical | Pie chart                   | Share of each category (few categories only)   |
| Numerical   | Histogram                   | Shape, peaks, skew, gaps                       |
| Numerical   | `distplot` (use `histplot`) | Smooth shape with the KDE curve                |
| Numerical   | Boxplot                     | Median, spread, outliers                       |
| Numerical   | Statistics                  | Mean, median, std, skew                        |

Key points:

- Choose the tool by the type of the column.
- Remove or ignore `NaN` where the function needs it (`plt.hist`, `plt.boxplot`).
- Mean far from the median usually means skew or outliers.
- `distplot` is deprecated, so use `histplot` or `kdeplot`.

---

## Further Reading

GeeksforGeeks page

- [Univariate, Bivariate and Multivariate Analysis in Data Visualisation](https://www.geeksforgeeks.org/data-visualization/what-is-univariate-bivariate-multivariate-analysis-in-data-visualisation/)

Documentation

- [seaborn: Visualizing distributions of data](https://seaborn.pydata.org/tutorial/distributions.html): histograms and KDE with `histplot`, `kdeplot`, and `displot`.
- [seaborn API reference](https://seaborn.pydata.org/api): all plot functions, including `countplot`, `boxplot`, and the deprecated `distplot`.