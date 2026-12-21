# 3 - Feature Scaling: Normalization Techniques

## Table of Contents

1. [Overview: The Four Methods](#1-overview-the-four-methods)
2. [The Common Idea: Shift and Scale](#2-the-common-idea-shift-and-scale)
3. [Min-Max Scaling](#3-min-max-scaling)
4. [Mean Normalization](#4-mean-normalization)
5. [RobustScaler](#5-robustscaler)
6. [MaxAbsScaler](#6-maxabsscaler)
7. [Example Dataset and Results](#7-example-dataset-and-results)
8. [Comparison of the Four Methods](#8-comparison-of-the-four-methods)
9. [Which One to Choose](#9-which-one-to-choose)
10. [Summary](#summary)
11. [Further Reading](#further-reading)

---

## # Overview: The Four Methods

**Feature scaling** brings numerical columns to a similar scale, so that a column with big numbers (like salary) does not dominate a column with small numbers (like age). Many models that use distances or gradient descent need it. This note covers four **normalization** techniques. (Standardization, the Z-score method, has its own note.)

```mermaid
flowchart TD
    A["Normalization techniques"] --> B["Min-Max scaling"]
    A --> C["Mean Normalization"]
    A --> D["RobustScaler"]
    A --> E["MaxAbsScaler"]
    B --> B1["Range: 0 to 1"]
    C --> C1["Centered at 0, spread of 1"]
    D --> D1["Uses median and IQR"]
    E --> E1["Range: -1 to 1"]
```

| Method             | Main idea                                               | Output range      |
| ------------------ | ------------------------------------------------------- | ----------------- |
| Min-Max scaling    | Squeeze the column between its minimum and maximum      | `0` to `1`        |
| Mean Normalization | Center the column on its mean, then divide by the range | About `-1` to `1` |
| RobustScaler       | Center on the median, then divide by the IQR            | No fixed range    |
| MaxAbsScaler       | Divide by the largest absolute value, with no shifting  | `-1` to `1`       |

---

## # The Common Idea: Shift and Scale

All four methods are **linear transformations**. They do two things to every value `x` in a column:

```text
x_new = (x - shift) / scale
```

| Method                          | Shift (subtract) | Scale (divide by)      |
| ------------------------------- | ---------------- | ---------------------- |
| Min-Max scaling                 | minimum          | maximum - minimum      |
| Mean Normalization              | mean             | maximum - minimum      |
| RobustScaler                    | median           | IQR                    |
| MaxAbsScaler                    | nothing (`0`)    | largest absolute value |
| Standardization (for reference) | mean             | standard deviation     |

```mermaid
flowchart TD
    A["Original value x"] --> B["Shift: subtract a reference value"]
    B --> C["Scale: divide by a measure of spread"]
    C --> D(["Scaled value x_new"])
```

Important points:

- Because the transformation is linear, the **order** and the **shape** of the data do not change. The values are only moved and stretched or shrunk.
- The reference values (minimum, maximum, mean, median, IQR) are calculated from the **training data only**. The same numbers are then reused for test data and new data.
- The result has no unit. A scaled `income` and a scaled `age` can be compared directly.
- The methods differ only in **which shift and scale they use**. That choice decides how they react to outliers.

---

## 1. Min-Max Scaling

**Formula:**

```text
x_new = (x - x_min) / (x_max - x_min)
```

| Term            | Meaning                      |
| --------------- | ---------------------------- |
| `x`             | The original value           |
| `x_min`         | Smallest value in the column |
| `x_max`         | Largest value in the column  |
| `x_max - x_min` | The range of the column      |
| `x_new`         | The scaled value             |

To scale into another range `[a, b]` instead of `[0, 1]`:

```text
x_new = a + (x - x_min) * (b - a) / (x_max - x_min)
```

**Intuition:** the smallest value becomes `0`, the largest becomes `1`, and every other value is placed in between according to its position in the range. A value halfway between the minimum and maximum becomes `0.5`.

**Worked example (one value):** a column with minimum `25` and maximum `400`. The value `32` becomes `(32 - 25) / (400 - 25) = 7 / 375 = 0.019`.

**Why it is used:**

- It gives a fixed, known range, which many algorithms like.
- It keeps the original shape of the data.
- It is easy to understand and to reverse.

**When to use:**

- You need values inside a fixed range such as `0` to `1`.
- The data has no major outliers, and the minimum and maximum are meaningful.
- Algorithms that are sensitive to scale, such as KNN, neural networks, and K-Means.

**When not to use:** when the column has outliers. One extreme value becomes the maximum, and every normal value is squeezed into a tiny part of `0` to `1`.

**Use cases:**

| Use case                               | Why Min-Max fits                                       |
| -------------------------------------- | ------------------------------------------------------ |
| Image pixels (brightness `0` to `255`) | Known bounds, scaled to `0` to `1` for neural networks |
| Exam marks out of `100`                | Natural minimum and maximum                            |
| Sensor readings with known limits      | A temperature sensor that can only read `-40` to `125` |
| Inputs for neural networks             | Bounded inputs help training                           |

---

## 2. Mean Normalization

**Formula:**

```text
x_new = (x - mean) / (x_max - x_min)
```

| Term            | Meaning                 |
| --------------- | ----------------------- |
| `x`             | The original value      |
| `mean`          | Average of the column   |
| `x_max - x_min` | The range of the column |
| `x_new`         | The scaled value        |

**Intuition:** it is like Min-Max scaling, but the data is centered on the **mean** instead of being anchored at the minimum. The average value becomes `0`, values below average become negative, and values above average become positive. The scaled values always spread over a total width of `1` (the largest minus the smallest scaled value is exactly `1`).

**Worked example (one value):** mean `110.4`, minimum `25`, maximum `400`. The value `32` becomes `(32 - 110.4) / (400 - 25) = -78.4 / 375 = -0.209`.

**Why it is used:**

- It centers the data at `0` and keeps the values in a small range.
- Centered data helps gradient descent converge faster, because the features are balanced around zero.

**When to use:**

- Models trained with gradient descent, such as linear regression and neural networks.
- You want zero-centered data with a bounded spread, but not the exact `0` to `1` range.

**When not to use:** with strong outliers (the mean and the range are both pulled by them), or when you need a strictly bounded range like `0` to `1`.

**Use cases:**

| Use case                                         | Why it fits                                       |
| ------------------------------------------------ | ------------------------------------------------- |
| House price model with area and rooms            | Both features are centered and on a similar scale |
| Neural network on student marks and attendance   | Zero-centered inputs train more smoothly          |
| Teaching linear regression with gradient descent | A classic preparation step in many ML courses     |

Note: it is less common in practice than Min-Max scaling and Standardization, and there is no dedicated scaler for it in sklearn.

---

## 3. RobustScaler

**Formula:**

```text
x_new = (x - median) / IQR          where IQR = Q3 - Q1
```

| Term     | Meaning                                                                         |
| -------- | ------------------------------------------------------------------------------- |
| `x`      | The original value                                                              |
| `median` | The middle value of the sorted column (50th percentile)                         |
| `Q1`     | First quartile: 25 percent of the values are below it                           |
| `Q3`     | Third quartile: 75 percent of the values are below it                           |
| `IQR`    | Interquartile range, `Q3 - Q1`: the spread of the middle 50 percent of the data |
| `x_new`  | The scaled value                                                                |

**Intuition:** the median and the IQR ignore the extreme top and bottom of the data, so a few outliers cannot disturb them. After scaling, the median becomes `0` and the IQR becomes `1`. Normal values spread nicely around zero, and outliers stay far away, so they remain visible.

**Worked example (one value):** median `40`, `Q1 = 32`, `Q3 = 55`, so `IQR = 23`. The value `32` becomes `(32 - 40) / 23 = -0.348`.

**Why it is used:**

- Its shift and scale are based on percentiles, so it is not influenced by a few marginal outliers.
- Normal values keep their spread instead of being squeezed.

**When to use:**

- The column has outliers or a long tail, and you do not want to delete the outliers.
- Models sensitive to scale, such as KNN, SVM, and linear models.

**When not to use:** when you need a fixed output range (it has none), or when the data has no outliers and Min-Max or Standardization is simpler. The outliers themselves still get very large scaled values, so extremely large values may still need capping.

**Use cases:**

| Use case                       | Why RobustScaler fits                                    |
| ------------------------------ | -------------------------------------------------------- |
| Salaries or incomes            | A few very rich people would distort other scalers       |
| House prices                   | A few luxury properties have huge prices                 |
| Bank transactions              | Rare, very large transfers exist next to many small ones |
| Sensor data with sudden spikes | Spikes from faults should not control the scale          |

---

## 4. MaxAbsScaler

**Formula:**

```text
x_new = x / max(abs(x))
```

| Term          | Meaning                                         |
| ------------- | ----------------------------------------------- |
| `x`           | The original value                              |
| `abs(x)`      | The absolute value (the value without its sign) |
| `max(abs(x))` | The largest absolute value in the column        |
| `x_new`       | The scaled value, always between `-1` and `1`   |

**Intuition:** each value is divided by the biggest size found in the column, so the value with the largest size becomes `1` (or `-1`). Nothing is subtracted, so the data is **not shifted**: zeros stay zeros and negative values stay negative.

**Worked example (one value):** a column with the largest absolute value `400`. The value `32` becomes `32 / 400 = 0.08`.

**Small example with negative values:** temperatures `-10, 0, 5, 20`. The largest absolute value is `20`, so the scaled values are `-0.5, 0, 0.25, 1`. The sign and the zero are kept.

**Why it is used:**

- It keeps zeros as zeros, so **sparse data** stays sparse (important for memory and speed).
- It keeps the sign of each value.
- It is very simple and fast, and bounded between `-1` and `1`.

**When to use:**

- Sparse data with many zeros.
- Data that has both positive and negative values around zero.
- When you do not want to center the data.

**When not to use:** with outliers. A single very large value becomes the divisor and shrinks all other values. On data with only positive values it behaves much like Min-Max scaling, and it suffers from outliers in the same way.

**Use cases:**

| Use case                                        | Why MaxAbsScaler fits                              |
| ----------------------------------------------- | -------------------------------------------------- |
| Word counts of reviews or emails (bag of words) | Most counts are zero, and zeros must stay zero     |
| Movie ratings matrix with many missing ratings  | Mostly zeros, so sparsity should be kept           |
| Profit and loss of a shop                       | Negative and positive values, and the sign matters |
| Temperature or account balance changes          | Values go below and above zero                     |

---

## # Example Dataset and Results

Head of a small customer dataset (the first 5 rows). The last customer is a business owner, so `income` has an outlier.

| Customer | `age` (years) | `income` (thousand rupees per month) |
| -------- | ------------- | ------------------------------------ |
| C1       | `22`          | `25`                                 |
| C2       | `28`          | `32`                                 |
| C3       | `35`          | `40`                                 |
| C4       | `45`          | `55`                                 |
| C5       | `60`          | `400`                                |

**Statistics used by the methods:**

| Statistic              | `age` | `income` |
| ---------------------- | ----- | -------- |
| Minimum                | `22`  | `25`     |
| Maximum                | `60`  | `400`    |
| Range (max - min)      | `38`  | `375`    |
| Mean                   | `38`  | `110.4`  |
| Median                 | `35`  | `40`     |
| Q1 (25th percentile)   | `28`  | `32`     |
| Q3 (75th percentile)   | `45`  | `55`     |
| IQR (Q3 - Q1)          | `17`  | `23`     |
| Largest absolute value | `60`  | `400`    |

**Results for `age`:**

| Customer | `age` | Min-Max | Mean Normalization | RobustScaler | MaxAbsScaler |
| -------- | ----- | ------- | ------------------ | ------------ | ------------ |
| C1       | `22`  | `0.000` | `-0.421`           | `-0.765`     | `0.367`      |
| C2       | `28`  | `0.158` | `-0.263`           | `-0.412`     | `0.467`      |
| C3       | `35`  | `0.342` | `-0.079`           | `0.000`      | `0.583`      |
| C4       | `45`  | `0.605` | `0.184`            | `0.588`      | `0.750`      |
| C5       | `60`  | `1.000` | `0.579`            | `1.471`      | `1.000`      |

**Results for `income`:**

| Customer | `income` | Min-Max | Mean Normalization | RobustScaler | MaxAbsScaler |
| -------- | -------- | ------- | ------------------ | ------------ | ------------ |
| C1       | `25`     | `0.000` | `-0.228`           | `-0.652`     | `0.063`      |
| C2       | `32`     | `0.019` | `-0.209`           | `-0.348`     | `0.080`      |
| C3       | `40`     | `0.040` | `-0.188`           | `0.000`      | `0.100`      |
| C4       | `55`     | `0.080` | `-0.148`           | `0.652`      | `0.138`      |
| C5       | `400`    | `1.000` | `0.772`            | `15.652`     | `1.000`      |

**Comparison of the results for `income`** (the outlier column):

| Method             | Where C1 to C4 end up | Width of that spread | Where the outlier C5 ends up |
| ------------------ | --------------------- | -------------------- | ---------------------------- |
| Min-Max            | `0.000` to `0.080`    | `0.080`              | `1.000`                      |
| Mean Normalization | `-0.228` to `-0.148`  | `0.080`              | `0.772`                      |
| RobustScaler       | `-0.652` to `0.652`   | `1.304`              | `15.652`                     |
| MaxAbsScaler       | `0.063` to `0.138`    | `0.075`              | `1.000`                      |

What we learn from the example:

- **Min-Max, Mean Normalization, and MaxAbsScaler** squeeze the four normal customers into a tiny range (width about `0.08`), because the outlier `400` controls the maximum and the range. These three methods can hardly tell C1 to C4 apart.
- **RobustScaler** keeps the four normal customers well spread (width `1.304`). The outlier is still clearly visible as `15.652`, so it is not hidden.
- `age` has no outlier, so all four methods behave reasonably, only on different ranges.
- Properties can be checked in the tables: Min-Max has minimum `0` and maximum `1`. Mean Normalization has a total spread of `1` and a mean of `0`. RobustScaler has median `0` (C3) and an IQR of `1` (from `-0.348` to `0.652`). MaxAbsScaler has its maximum at `1`.
- The order of customers never changes, because each method is a linear transformation.

---

## # Comparison of the Four Methods

| Aspect                     | Min-Max scaling            | Mean Normalization         | RobustScaler         | MaxAbsScaler           |
| -------------------------- | -------------------------- | -------------------------- | -------------------- | ---------------------- |
| Formula                    | `(x - min) / (max - min)`  | `(x - mean) / (max - min)` | `(x - median) / IQR` | `x / max(abs(x))`      |
| Output range               | `0` to `1`                 | About `-1` to `1`          | No fixed range       | `-1` to `1`            |
| Centered at `0`?           | No                         | Yes (mean is `0`)          | Yes (median is `0`)  | No                     |
| Values it needs            | min, max                   | mean, min, max             | median, Q1, Q3       | largest absolute value |
| Sensitive to outliers?     | Very                       | Very                       | No                   | Very                   |
| Keeps zeros (sparse data)? | No                         | No                         | No                   | Yes                    |
| Keeps the sign?            | Not always                 | Not always                 | Not always           | Yes                    |
| sklearn name               | `MinMaxScaler`             | No dedicated class         | `RobustScaler`       | `MaxAbsScaler`         |
| Best for                   | Bounded range, no outliers | Zero-centered, small range | Data with outliers   | Sparse or signed data  |

---

## # Which One to Choose

```mermaid
flowchart TD
    A{"Does the column have many outliers?"} -->|"Yes"| B(["RobustScaler"])
    A -->|"No"| C{"Is the data sparse, or do you need to keep zeros and signs?"}
    C -->|"Yes"| D(["MaxAbsScaler"])
    C -->|"No"| E{"Do you need a fixed range of 0 to 1?"}
    E -->|"Yes"| F(["Min-Max scaling"])
    E -->|"No"| G{"Do you want data centered at 0 with a small range?"}
    G -->|"Yes"| H(["Mean Normalization or Standardization"])
    G -->|"No"| I(["Min-Max scaling is a safe default"])
```

Also remember:

- Tree-based models (decision tree, random forest, XGBoost) do not need any of these scalers.
- Calculate the statistics from training data only, then reuse them on test data.
- If you must keep a strict range and still have outliers, handle the outliers first (cap or remove them), then use Min-Max scaling.

---

## Further Reading

Documentation

- [scikit-learn: Compare the effect of different scalers on data with outliers](https://scikit-learn.org/stable/auto_examples/preprocessing/plot_all_scaling.html): explains how Min-Max, MaxAbs, and Robust scaling behave when the data has outliers.

GeeksforGeeks page

- [Compare effect of different scalers on data with outliers in Scikit Learn](https://geeksforgeeks.org/compare-effect-of-different-scalers-on-data-with-outliers-in-scikit-learn): the same comparison, explained step by step.