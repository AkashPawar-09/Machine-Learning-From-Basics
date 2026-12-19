# 4 - Pandas Profiling (Automated EDA)

## Table of Contents

1. [What is Automated EDA?](#1-what-is-automated-eda)
2. [Pandas Profiling and ydata-profiling](#2-pandas-profiling-and-ydata-profiling)
3. [Installation and Setup](#3-installation-and-setup)
4. [Generating the Report](#4-generating-the-report)
5. [What We See in the HTML Report](#5-what-we-see-in-the-html-report)
6. [Alerts](#6-alerts)
7. [Useful Options](#7-useful-options)
8. [Manual EDA vs Profiling Report](#8-manual-eda-vs-profiling-report)
9. [Limitations and Good Practice](#9-limitations-and-good-practice)
10. [Summary](#summary)
11. [Further Reading](#further-reading)

---

## 1. What is Automated EDA?

In the earlier notes we explored data **manually**: `shape`, `info()`, `isnull().sum()`, `describe()`, `duplicated()`, `corr()`, and many plots. That takes many lines of code.

**Automated EDA** means one line of code builds a full exploration report for the whole dataset. Pandas Profiling is the most popular tool for this. It gives a fast first look, and you then decide what needs a deeper manual check.

```mermaid
flowchart TD
    A[("Dataset (CSV file)")] --> B["pd.read_csv()"]
    B --> C["ProfileReport(df)"]
    C --> D["Report built in one line"]
    D --> E["Open HTML report in browser"]
    E --> F{"Alerts or problems found?"}
    F -->|"Yes"| G["Check them manually and clean the data"]
    F -->|"No"| H(["Move to feature engineering"])
    G --> H
```

---

## 2. Pandas Profiling and ydata-profiling

| Term               | Meaning                                                                         |
| ------------------ | ------------------------------------------------------------------------------- |
| `pandas-profiling` | The original name of the library, used in most older videos and tutorials       |
| `ydata-profiling`  | The new name of the same library (renamed so it is not limited to pandas)       |
| `ProfileReport`    | The main class that builds the report                                           |
| Profile report     | An HTML page (or widget) with statistics, charts, and warnings for every column |

Notes:

- Old code uses `from pandas_profiling import ProfileReport`. 
 New code uses `from ydata_profiling import ProfileReport`.
- The report is written in HTML and CSS 

---

## 3. Installation and Setup

Install it once, in a terminal or in a notebook cell:

```text
pip install ydata-profiling
!pip install ydata-profiling        (use this form inside a notebook cell)
```

```python
import pandas as pd
from ydata_profiling import ProfileReport    # new name (old: pandas_profiling)

df = pd.read_csv('titanic.csv')
```

---

## 4. Generating the Report

Create the report object, then show it or save it.

```python
profile = ProfileReport(df, title='Titanic Sample Report')
profile.to_file('titanic_report.html')    
```

| Method                   | Output                                        |
| ------------------------ | --------------------------------------------- |
| `to_file('report.html')` | HTML file you can open, share, and keep       

---

## 5. What We See in the HTML Report

The HTML report opens with a menu at the top. Each menu item is a section.

```mermaid
flowchart LR
    A["HTML Profile Report"] --> B["Overview: size, types, alerts"]
    A --> C["Variables: each column"]
    A --> D["Interactions: two columns"]
    A --> E["Correlations: heatmaps"]
    A --> F["Missing values: gaps"]
    A --> G["Sample: first and last rows"]
    A --> H["Duplicate rows: repeats"]
```

| Section        | What you see                                                   | Same as manual step                                       |
|----------------|----------------------------------------------------------------|-----------------------------------------------------------|
| Overview       | Rows, columns, missing cells, duplicates, data types, alerts   | `shape`, `info()`, `isnull().sum()`, `duplicated().sum()` |
| Variables      | Details and a chart for each column                            | `describe()`, `value_counts()`, histogram                 |
| Interactions   | Scatter plot of two numeric columns                            | Scatterplot                                               |
| Correlations   | Heatmap showing how columns are related                        | `df.corr()`                                               |
| Missing values | Where and how many values are missing                          | `isnull().sum()`                                          |
| Sample         | First and last rows of the data                                | `head()`, `tail()`                                        |
| Duplicate rows | Rows that are repeated                                         | `duplicated()`                                            |

---

## 6. Alerts

The **Alerts** tab is the most useful part for a beginner. It warns you about possible problems in each column, so you know where to look first.

| Alert            | Meaning                                          | What to think about                    |
| ---------------- | ------------------------------------------------ | -------------------------------------- |
| High correlation | Two columns move almost together                 | One of them may be redundant           |
| Missing          | A column has empty cells                         | Decide how to fill or drop them        |
| Zeros            | Many values are `0`                              | Real zeros, or a stand-in for missing? |
| Skewed           | The distribution has a long tail on one side     | A transformation may help              |
| Constant         | Every value is the same                          | Useless for a model, so drop it        |
| Unique           | Every value is different (like an ID)            | Usually not useful for modelling       |
| High cardinality | A text column has very many different categories | Hard to one-hot encode                 |
| Uniform          | Values are spread almost evenly                  | May be an ID or a random column        |

Notes:

- Alerts are hints, not orders. Check each one and use your judgement about the real meaning of the column.
- The exact list of alerts depends on the version of the library.

---

## 7. Useful Options

```python
ProfileReport(df, title='My Report')            # set the report title
ProfileReport(df, minimal=True)                 # faster, skips the heavy parts
ProfileReport(df, explorative=True)             # a richer report with more analysis
```

| Option             | Use                                 |
| ------------------ | ----------------------------------- |
| `title`            | Name shown at the top of the report |
| `minimal=True`     | Quicker report for big data         |
| `explorative=True` | More detailed analysis              |

---

## 8. Manual EDA vs Profiling Report

| Aspect             | Manual EDA                               | Profiling report                               |
| ------------------ | ---------------------------------------- | ---------------------------------------------- |
| Effort             | Many lines of code                       | One line of code                               |
| Time to first look | Slow                                     | Fast                                           |
| Control            | Full control over each plot and question | Limited, follows a fixed layout                |
| Depth              | As deep as you want                      | General overview only                          |
| Learning value     | Teaches you what every function does     | Easy to use without understanding the details  |
| Best use           | Detailed analysis and custom questions   | First look at a new dataset, and quick sharing |

A good habit: build the report first for an overview, then go deeper manually on the columns that the alerts point to.

---

## 9. Limitations and Good Practice

- On large datasets the report can be slow and heavy. Use `minimal=True` or profile a sample of rows.
- It does not clean the data or decide what to do. You still have to think about each finding.
- The report shows sample rows, so do not share it if the data is private or sensitive.
- Learn the manual functions first. Then you can understand what the report shows.

---

## Further Reading

Web pages

- [ydata-profiling on GitHub](https://www.github.com/ydataai/ydata-profiling): installation, usage, and features of the library.
- [Pandas Profiling (ydata-profiling) in Python: A Guide for Beginners](https://www.datacamp.com/tutorial/pandas-profiling-ydata-profiling-in-python-guide) (DataCamp): a walk through the sections of the report.