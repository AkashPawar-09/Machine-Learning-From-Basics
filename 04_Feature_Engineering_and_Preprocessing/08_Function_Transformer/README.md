# 05 - Function Transformer

## Table of Contents

1. [What is Feature Transformation?](#1-what-is-feature-transformation)
2. [What is FunctionTransformer?](#2-what-is-functiontransformer)
3. [Why Do We Transform Features?](#3-why-do-we-transform-features)
4. [Common Mathematical Transformations](#4-common-mathematical-transformations)
5. [Important Concepts](#5-important-concepts)
6. [Transforming Selected Columns with ColumnTransformer](#6-transforming-selected-columns-with-columntransformer)
7. [When to Use FunctionTransformer](#7-when-to-use-functiontransformer)
8. [Important Points](#8-important-points)
9. [Summary](#summary)
10. [Further Reading](#further-reading)

---

## 1. What is Feature Transformation?

**Feature transformation** is the process of applying a mathematical function to the values of an existing feature to change its distribution or the way its values are represented. The original feature is not removed; its values are converted into a new form.

For example, a salary column may contain many typical salaries and a few extremely high salaries. Applying a logarithmic transformation can reduce the gap between small and very large values.

**Why it matters:** some machine learning algorithms work better when numerical features have a more suitable distribution or when the relationship between a feature and the target is easier to model.

```mermaid
flowchart TD
    A["Original feature"] --> B["Inspect its values and distribution"]
    B --> C["Choose a suitable mathematical function"]
    C --> D["Transform the feature values"]
    D --> E["Train and evaluate the model"]
```

Important points:

- Transformation changes the **values** of an existing feature.
- It can reduce skewness, compress large values, or represent a relationship differently.
- It does not automatically remove outliers or guarantee better model performance.
- It is different from feature scaling, which mainly changes the range or scale of values.

---

## 2. What is FunctionTransformer?

**`FunctionTransformer`** is a Scikit-learn class that converts a normal Python or NumPy function into a Scikit-learn-compatible transformer. It allows us to apply our chosen function to input data using the usual `fit()`, `transform()`, and `fit_transform()` interface.

For example, `np.log1p()` is a NumPy function. `FunctionTransformer` lets us use it as a preprocessing step in a Scikit-learn workflow.

```python
import numpy as np
from sklearn.preprocessing import FunctionTransformer

log_transformer = FunctionTransformer(func=np.log1p)

X_transformed = log_transformer.fit_transform(X)
```

Here:

| Term | Meaning |
| ---- | ------- |
| `FunctionTransformer` | Scikit-learn class that wraps a Python function |
| `func` | The function that should be applied to the input |
| `fit_transform()` | Applies the transformation to the supplied data |
| `transform()` | Applies the same transformation to new data |
| `inverse_func` | Optional function used to reverse the transformation |

**Main idea:** `FunctionTransformer` does not decide which mathematical function is best. We choose the function, and the transformer applies it consistently.

---

## 3. Why Do We Transform Features?

Real-world numerical data is not always evenly distributed. For example, most people may have an average income, while a small number of people have extremely high incomes. Such data can be **right-skewed**.

Transformations can make the feature easier for certain algorithms to work with.

| Problem | How transformation can help |
| ------- | --------------------------- |
| Very large values compared with most values | Compresses the gap between small and large values |
| Strongly skewed distribution | Can make the distribution more balanced |
| Non-linear relationship between a feature and target | Can represent the relationship in a form a model can learn more easily |
| A feature needs a specific mathematical operation | Applies the same custom operation to every relevant value |

### Example: Log Transformation

Suppose a feature contains values `1`, `10`, `100`, and `1000`. The gaps between these values are large. A logarithmic transformation compresses the values:

| Original value (`x`) | `np.log1p(x)` |
| -------------------- | ------------- |
| `1` | `0.693` |
| `10` | `2.398` |
| `100` | `4.615` |
| `1000` | `6.909` |

The large values are compressed more than the small values. This can reduce the influence of an extremely large range, but it does **not** guarantee a normal distribution.

---

## 4. Common Mathematical Transformations

Different mathematical functions change feature values in different ways. The function must be selected according to the feature's distribution and valid value range.

| Transformation | Formula | Main purpose | Important condition |
| -------------- | ------- | ------------ | ------------------ |
| Log | `log(x)` | Compresses large positive values | `x` must be greater than `0` |
| Log one plus | `log(1 + x)` | Compresses large values and supports zero | `x` must be greater than `-1` |
| Square root | `sqrt(x)` | Reduces right skewness more gently than log in many cases | `x` must be non-negative |
| Square | `x ** 2` | Gives larger values more influence and can represent curvature | Can magnify outliers |
| Cube | `x ** 3` | Changes the scale while preserving the sign of negative values | Can magnify extreme values |
| Reciprocal | `1 / x` | Reverses the scale: large values become small | `x` cannot be `0` |

### `log()` vs `log1p()`

- `np.log(x)` calculates the natural logarithm of `x`. It cannot be applied to zero.
- `np.log1p(x)` calculates `log(1 + x)`. It can be applied to zero because `log1p(0) = 0`.
- Use `log1p()` when the feature contains zero values and its values are within the valid range.

```python
import numpy as np

x = np.array([0, 1, 9, 99])

print(np.log1p(x))
```

**Remember:** do not apply a function only because it is available. First understand the data and check whether the function is mathematically valid for all values.

---

## 5. Important Concepts

### 5.1 Skewness

**Skewness** describes how much a data distribution is not symmetrical around its centre.

- **Right-skewed (positive skew):** most values are smaller, with a long tail towards larger values. Examples include income, house prices, and some transaction amounts.
- **Left-skewed (negative skew):** most values are larger, with a long tail towards smaller values.
- **Approximately symmetrical:** values are distributed more evenly around the centre.

Log and square-root transformations are commonly considered for right-skewed, non-negative features.

### 5.2 Normal Distribution

A **normal distribution** is a symmetrical, bell-shaped distribution in which most values are near the mean and fewer values appear farther away from it.

Some statistical methods and models work well when data or model errors satisfy particular distribution assumptions. However, **not every machine learning feature must follow a normal distribution**. Transformation should be based on the model and problem, not just on making every histogram bell-shaped.

### 5.3 Histogram

A **histogram** groups numerical values into intervals called bins and displays how many observations fall into each interval. It helps us understand the shape of a feature's distribution and notice skewness or unusual values.

### 5.4 QQ Plot

A **Quantile-Quantile (QQ) plot** compares the quantiles of observed data with the quantiles of a theoretical distribution, commonly the normal distribution.

- Points close to the diagonal line suggest that the data is approximately following the selected theoretical distribution.
- A clear curve or large deviations from the line suggest that the distributions differ.
- A QQ plot is a diagnostic tool; it does not decide which transformation should be used automatically.

---

## 6. Transforming Selected Columns with ColumnTransformer

Sometimes a dataset contains multiple features, but only one or a few need transformation. Applying the same function to every column may not be appropriate.

**`ColumnTransformer`** is a Scikit-learn class that applies different preprocessing operations to selected columns and combines their outputs into one transformed dataset.

For example, we may want to apply `log1p()` to `Income` but keep `Experience` unchanged.

```python
import numpy as np
from sklearn.compose import ColumnTransformer
from sklearn.preprocessing import FunctionTransformer

preprocessor = ColumnTransformer(
    transformers=[
        ("log_income", FunctionTransformer(np.log1p), ["Income"])
    ],
    remainder="passthrough"
)

X_transformed = preprocessor.fit_transform(X)
```

| Part | Meaning |
| ---- | ------- |
| `"log_income"` | Name given to this transformation step |
| `FunctionTransformer(np.log1p)` | Applies the log-one-plus function |
| `["Income"]` | Selects the column to transform |
| `remainder="passthrough"` | Keeps all other columns without changing them |

```mermaid
flowchart TD
    A["Input dataset"] --> B["ColumnTransformer"]
    B --> C["Selected column: Income"]
    B --> D["Other columns"]
    C --> E["FunctionTransformer: log1p"]
    D --> F["Passthrough unchanged"]
    E --> G["Combined transformed dataset"]
    F --> G
```

**When useful:** use `ColumnTransformer` when different columns need different preprocessing steps, such as transforming one column, scaling another, and keeping the remaining columns unchanged.

---

## 7. When to Use FunctionTransformer

| Situation | Possible choice |
| --------- | --------------- |
| A numerical feature is strongly right-skewed | `np.log1p` or `np.sqrt`, when the values are valid |
| You need to apply a custom formula | A custom Python function |
| Only selected columns need a transformation | `ColumnTransformer` with `FunctionTransformer` |
| The transformation must be part of a complete ML workflow | Use it inside a Scikit-learn `Pipeline` |

It may not be useful when:

- The feature already has a suitable distribution and the transformation does not improve validation results.
- The chosen function is not valid for the feature's values.
- The model is not sensitive to the pattern being changed. For example, tree-based models often need less feature transformation than linear models.

---

## 8. Important Points

- **Inspect before transforming:** use basic statistics, a histogram, or a QQ plot to understand the feature.
- **Check the function's input range:** `log(x)` requires positive values, `log1p(x)` requires values greater than `-1`, and `sqrt(x)` requires non-negative values.
- **Watch out for outliers:** square and cube transformations can make extreme values even larger.
- **Transform only relevant columns:** use `ColumnTransformer` when each feature needs different treatment.
- **Use a `Pipeline`:** keep preprocessing and model training together, especially during cross-validation, to reduce the risk of data leakage.
- **Apply the same preprocessing to new data:** training and test data must go through the same transformation.
- **Compare model performance:** a transformation is useful only when it helps the task. It is not guaranteed to improve accuracy.
- **Know the difference:** `FunctionTransformer` applies a function that we provide; it does not automatically search for the best transformation.

---

## Summary

| Concept | Remember |
| ------- | -------- |
| Feature transformation | Changes existing feature values using a mathematical function |
| `FunctionTransformer` | Wraps a Python function so it can be used in Scikit-learn preprocessing |
| Log transformation | Compresses large values and can reduce right skewness |
| `np.log1p(x)` | Calculates `log(1 + x)` and supports zero values |
| Skewness | Describes the asymmetry of a data distribution |
| Histogram | Shows the frequency distribution of numerical values |
| QQ plot | Compares observed quantiles with a theoretical distribution |
| `ColumnTransformer` | Applies different transformations to selected columns |
| `Pipeline` | Keeps preprocessing and model steps together |
| Main rule | Choose a transformation based on the data, valid input range, and model evaluation |

---

## Further Reading

Research paper (PDF)

- [An Analysis of Transformations](https://nd.psychstat.org/_media/lab/papers/box_cox_1964.pdf) (G. E. P. Box and D. R. Cox, 1964): a foundational paper explaining how mathematical transformations can make data more suitable for statistical modelling.

GeeksforGeeks pages

- [Log Transformation](https://www.geeksforgeeks.org/data-science/log-transformation/): explains how logarithmic transformation compresses large values and can reduce skewness.
- [Using ColumnTransformer in Scikit-Learn for Data Preprocessing](https://www.geeksforgeeks.org/machine-learning/using-columntransformer-in-scikit-learn-for-data-preprocessing/): explains how to apply preprocessing to selected columns.

Scikit-learn documentation

- [FunctionTransformer](https://scikit-learn.org/stable/modules/generated/sklearn.preprocessing.FunctionTransformer.html): official documentation for applying a custom function as a transformer.
- [ColumnTransformer](https://scikit-learn.org/stable/modules/generated/sklearn.compose.ColumnTransformer.html): official documentation for transforming selected columns.
