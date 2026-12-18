# 03 - Bivariate Analysis

## Table of Contents

1. [What is Bivariate Analysis?](#1-what-is-bivariate-analysis)
2. [About the Notebook](#2-about-the-notebook)
3. [Which Plot to Use](#3-which-plot-to-use)
4. [Scatterplot (Numerical vs Numerical)](#4-scatterplot-numerical-vs-numerical)
5. [Barplot (Numerical vs Categorical)](#5-barplot-numerical-vs-categorical)
6. [Boxplot (Numerical vs Categorical)](#6-boxplot-numerical-vs-categorical)
7. [Histplot (Numerical vs Categorical)](#7-histplot-numerical-vs-categorical)
8. [Heatmap (Categorical vs Categorical)](#8-heatmap-categorical-vs-categorical)
9. [Clustermap (Categorical vs Categorical)](#9-clustermap-categorical-vs-categorical)
10. [Pairplot (Many Numerical Columns)](#10-pairplot-many-numerical-columns)
11. [Lineplot (Numerical vs Numerical)](#11-lineplot-numerical-vs-numerical)
12. [Regression Plot (Numerical vs Numerical)](#12-regression-plot-numerical-vs-numerical)
13. [Summary](#summary)
14. [Further Reading](#further-reading)

---

## 1. What is Bivariate Analysis?

**Bivariate analysis** means studying **two columns together** to find out whether and how they are related. "Bi" means two. It comes after univariate analysis, where each column was studied alone.

---

## 2. About the Notebook

`Bivarent_Analysis.ipynb` practises bivariate plots with seaborn. It loads four built-in datasets with `sns.load_dataset()`, so no CSV file is needed (internet is needed the first time).

| Dataset   | Contents                                                   | Used for                                        |
| --------- | ---------------------------------------------------------- | ----------------------------------------------- |
| `tips`    | Restaurant bills, tips, sex, smoker, day, time, party size | Scatterplot, regression plot                    |
| `titanic` | Passenger class, sex, age, fare, survival, and more        | Barplot, boxplot, histplot, heatmap, clustermap |
| `flights` | Monthly airline passengers from 1949 to 1960               | Lineplot, heatmap, clustermap                   |
| `iris`    | Flower measurements for 3 species                          | Pairplot                                        |


```python
tips = sns.load_dataset('tips')
titanic = sns.load_dataset('titanic')
flights = sns.load_dataset('flights')
iris = sns.load_dataset('iris')
```

---

## 3. Which Plot to Use

The plot depends on the types of the two columns.

```mermaid
flowchart TD
    A{"What are the two column types?"} -->|"Numerical and Numerical"| B["scatterplot, lineplot, regplot or lmplot"]
    A -->|"Numerical and Categorical"| C["barplot, boxplot, histplot with hue"]
    A -->|"Categorical and Categorical"| D["crosstab, heatmap, clustermap"]
    A -->|"Many numerical columns"| E["pairplot"]
```

| Column types                | Plots                               | What to look for                                       |
| --------------------------- | ----------------------------------- | ------------------------------------------------------ |
| Numerical and numerical     | `scatterplot`, `lineplot`, `lmplot` | Trend, direction, strength, outliers                   |
| Numerical and categorical   | `barplot`, `boxplot`, `histplot`    | Difference in average, spread, or shape between groups |
| Categorical and categorical | `crosstab`, `heatmap`, `clustermap` | Which combinations are common                          |
| Several numerical columns   | `pairplot`                          | All pairwise relationships at once                     |

---

## 4. Scatterplot (Numerical vs Numerical)

**Concept:** each row is a dot. The x-axis is one numerical column and the y-axis is the other. The pattern of the dots shows the relationship.

| Parameter | Adds                                  | Column type it suits          |
| --------- | ------------------------------------- | ----------------------------- |
| `hue`     | Different colour for each group       | Categorical                   |
| `style`   | Different marker shape for each group | Categorical                   |
| `size`    | Different dot size for each value     | Numerical or a few categories |

Notes:

- Dots going up from left to right mean a positive relationship, going down means negative, and no pattern means no clear relationship.
- Each extra parameter brings in another column, so the plot is no longer strictly bivariate. Too many of them make the plot hard to read.
- The tightness of the dots shows how strong the relationship is.

---

## 5. Barplot (Numerical vs Categorical)

**Concept:** one bar per category. By default the bar height is the **mean** of the numerical column for that category, and the thin line on top is the uncertainty (confidence interval) of that mean.


Notes:

- This is different from `countplot`, which counts rows. `barplot` shows an average (or another statistic) of a numerical column.
- The statistic can be changed with `estimator`, for example `estimator='median'` in recent seaborn versions.
- `hue` splits each bar by a second category, which makes it easy to compare groups side by side.
- A bar shows only the average, so it hides the spread and outliers. Use a boxplot for that.
- Missing values (like in `age`) are ignored.

---

## 6. Boxplot (Numerical vs Categorical)

**Concept:** one box for each category. It shows the median, quartiles, spread, and outliers of the numerical column in each group, so groups can be compared fully.


Notes:

- Compare the median lines, the box heights (spread), and the outlier dots between groups.
- If the boxes barely overlap, the groups differ clearly. If they overlap a lot, the difference is small.
- `hue='survived'` splits each box into two (survived or not), which is a third column in the plot.
- See the univariate note for how to read a single boxplot.

---

## 7. Histplot (Numerical vs Categorical)

**Concept:** draw a histogram of the numerical column separately for each category (using `hue`), so the shapes can be compared on the same axes.


Notes:

- `sns.distplot` is deprecated, so use `histplot` (with `kde=True`) instead.
- With `hue`, the two histograms are drawn on top of each other, so you can see which values of age are more common in each group.
- `alpha=0` and `edgecolor=None` hide the bars and keep only the KDE curves, which makes overlapping groups easier to read.
- Groups with very different sizes are hard to compare by counts. Use `stat='density'` or `common_norm=False` to compare shapes.

---

## 8. Heatmap (Categorical vs Categorical)

**Concept:** first count how often each pair of categories occurs together, using a **crosstab** (contingency table). Then show the table as a heatmap, where colour shows the size of the count.

Percentages with `groupby`. Because `survived` is `0` or `1`, its mean is the share of survivors:

Notes:

- Rows of the crosstab are one category and columns are the other.
- Counts depend on group size. A big group has big counts, so percentages (`groupby` mean) are fairer for comparing groups.
- `pd.crosstab(a, b, normalize='index')` gives row-wise proportions directly.
- Add `annot=True` to `sns.heatmap` to print the numbers inside the cells.

---

## 9. Clustermap (Categorical vs Categorical)

**Concept:** a clustermap is a heatmap whose rows and columns are **reordered and grouped** by similarity, using hierarchical clustering. The tree lines (dendrograms) on the sides show which rows or columns are alike.

Notes:

- Use it when the table is big and you want similar rows to sit together.
- The order of rows and columns changes, so do not compare it with a normal heatmap position by position.
- With only two columns (like `survived`) the clustering shows little. It is more useful on larger tables.
- Colours are not scaled automatically for each row by default, so large counts dominate. Options like `standard_scale=0` change this.

---

## 10. Pairplot (Many Numerical Columns)

**Concept:** a grid of plots. Every pair of numerical columns gets a scatterplot, and the diagonal shows the distribution of each single column. It is a fast first look at all relationships.

Notes:

- With `n` numerical columns the grid has `n x n` plots (here 4 columns, so 16 plots, plus labels).
- `hue='species'` colours the points by category, which shows whether groups separate in some pair of columns.
- It works well for a few columns. With many columns it becomes slow and hard to read, so select the columns you need.
- The plots above and below the diagonal are mirror images, so one half is enough to read.

---

## 11. Lineplot (Numerical vs Numerical)

**Concept:** a line connects points in order. It is the right plot when the x-axis is ordered, usually **time**, to show a trend.

Month by year table, shown as a heatmap and a clustermap:

Notes:

- `groupby(...).sum()` combines many rows into one value per year. `reset_index()` turns the result back into a table, so seaborn can use `x` and `y` names.
- Always give `x=` and `y=` explicitly, so the code is clear.
- `marker='o'` marks each data point on the line.
- `pivot` reshapes long data into a table (rows = months, columns = years), which is the form a heatmap needs.
- If you give `lineplot` several rows for the same x value, it draws the mean with a shaded band.

---

## 12. Regression Plot (Numerical vs Numerical)

**Concept:** a scatterplot plus a fitted straight line (linear regression) and a shaded band for its confidence interval. It shows the trend and its direction at a glance.

| Function      | Type                                       | Use                                               |
| ------------- | ------------------------------------------ | ------------------------------------------------- |
| `sns.regplot` | Axes-level, draws on one plot              | Combine with other matplotlib plots               |
| `sns.lmplot`  | Figure-level, supports `hue`, `col`, `row` | One regression line per group, or separate panels |

Notes:

- The line is the best straight-line fit. A line is a good summary only when the dots roughly follow a straight pattern.
- Add `hue='sex'` to `lmplot` to get one line for each group.
- A trend line shows association, not cause and effect.
- Numbers for the relationship can be checked with `tips[['total_bill', 'tip']].corr()`.

---

## Summary

| Section | Plot                     | Column types                | Key idea                                       |
| ------- | ------------------------ | --------------------------- | ---------------------------------------------- |
| 4       | `scatterplot`            | Numerical and numerical     | One dot per row, add `hue`, `style`, `size`    |
| 5       | `barplot`                | Numerical and categorical   | Mean of a number for each category             |
| 6       | `boxplot`                | Numerical and categorical   | Median, spread, and outliers for each group    |
| 7       | `histplot` with `hue`    | Numerical and categorical   | Compare distribution shapes of groups          |
| 8       | `crosstab` and `heatmap` | Categorical and categorical | Counts of each pair, or percent with `groupby` |
| 9       | `clustermap`             | Categorical and categorical | Heatmap with similar rows and columns grouped  |
| 10      | `pairplot`               | Many numerical columns      | All pairwise plots in one grid                 |
| 11      | `lineplot`               | Numerical and numerical     | Trend over ordered values such as time         |
| 12      | `lmplot`                 | Numerical and numerical     | Scatterplot with a regression line             |

Key points:

- Pick the plot from the types of the two columns.
- `hue`, `style`, and `size` bring in extra columns, so use them in small amounts.
- Use percentages (`groupby` mean) instead of raw counts when group sizes differ.
- `distplot` is deprecated, so use `histplot`.

---

## Further Reading

GeeksforGeeks page

- [Univariate, Bivariate and Multivariate Analysis in Data Visualisation](https://www.geeksforgeeks.org/data-visualization/what-is-univariate-bivariate-multivariate-analysis-in-data-visualisation/)

Documentation

- [seaborn: Overview of plotting functions](https://seaborn.pydata.org/tutorial/function_overview.html): which seaborn function to use for which kind of plot.
- [seaborn: Visualizing distributions of data](https://seaborn.pydata.org/tutorial/distributions.html): `histplot`, `kdeplot`, and `displot`.
- [seaborn API reference](https://seaborn.pydata.org/api): every function used in this note.