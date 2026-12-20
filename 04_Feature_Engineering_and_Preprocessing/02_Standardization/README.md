# 02 - Standardization

## Table of Contents

1. [What is Standardization?](#1-what-is-standardization)
2. [Why Do We Need Standardization?](#2-why-do-we-need-standardization)
3. [Types of Feature Scaling](#3-types-of-feature-scaling)
4. [Standardization: Intuition](#4-standardization-intuition)
5. [Impact of Outliers](#5-impact-of-outliers)
6. [When to Use Standardization](#6-when-to-use-standardization)
7. [X_train and y_train in sklearn](#7-x_train-and-y_train-in-sklearn)
8. [Summary](#summary)
9. [Further Reading](#further-reading)

---

## 1. What is Standardization?

**Standardization** is a feature scaling technique that rescales a column so that its **mean becomes 0** and its **standard deviation becomes 1**. It is also called **Z-score normalization** or Z-score scaling.

Formula, applied to every value in a column:

```text
z = (x - mean) / std
```

| Symbol | Meaning                                            |
| ------ | -------------------------------------------------- |
| `x`    | The original value                                 |
| `mean` | Average of the column                              |
| `std`  | Standard deviation (how spread out the values are) |
| `z`    | The standardized value (the Z-score)               |

Real-world example: two exams. A student scores `80` in both exams.

| Exam   | Class average | Class std | Z-score for 80       |
| ------ | ------------- | --------- | -------------------- |
| Exam A | `60`          | `10`      | `(80 - 60) / 10 = 2` |
| Exam B | `75`          | `5`       | `(80 - 75) / 5 = 1`  |

The same marks mean different things. In Exam A the student is 2 standard deviations above the average, and in Exam B only 1. The Z-score makes the two exams comparable.

Important points:

- Standardization is done **column by column** (feature by feature), not row by row.
- After standardization the column has mean `0` and standard deviation `1`.
- The **shape of the distribution does not change**. It is only shifted and rescaled, so a skewed column stays skewed.
- The result has **no fixed range**. Most values fall roughly between `-3` and `+3`, but a few can be outside.
- A Z-score is unit-free. It says "how many standard deviations from the average".
- It does **not remove outliers**. They stay as large Z-scores.
- The mean and standard deviation are learned from the training data and reused later (see section 7).
- In sklearn it is done with `StandardScaler`.

---

## 2. Why Do We Need Standardization?

Real data has columns with very different units and sizes: salary in thousands, age in tens, number of children in ones. Many algorithms treat a bigger number as more important, even when it is not.

Real-world example: a shopping app compares two customers to find similar ones.

| Customer | Age (years) | Salary (rupees per month) |
| -------- | ----------- | ------------------------- |
| A        | `25`        | `30000`                   |
| B        | `55`        | `31000`                   |

The distance between them is `sqrt(30^2 + 1000^2) = sqrt(1000900) = 1000.45`. The 30-year age gap barely changes it, because the salary difference of `1000` dominates. After standardization both columns are on a similar scale, so both count.

Reasons to scale:

| Problem without scaling                                     | Algorithms affected                                     |
| ----------------------------------------------------------- | ------------------------------------------------------- |
| Distances are dominated by the column with big numbers      | KNN, K-Means, SVM                                       |
| Gradient descent zigzags and converges slowly               | Linear regression, logistic regression, neural networks |
| Principal components point towards the biggest-scale column | PCA                                                     |
| Regularization punishes columns unfairly                    | Ridge, Lasso                                            |

Tree-based models (decision tree, random forest, XGBoost) are almost not affected by the scale of features.

---

## 3. Types of Feature Scaling

**Feature scaling** means bringing numerical columns to a similar scale. There are two main families: standardization and normalization (with several variants).

```mermaid
flowchart TD
    A["Feature scaling"] --> B["Standardization (Z-score)"]
    A --> C["Normalization"]
    C --> C1["Min-Max scaling"]
    C --> C2["Max-Abs scaling"]
    C --> C3["Robust scaling"]
    C --> C4["Unit vector (row) normalization"]
```

| Method                    | Formula                            | Output range                   | sklearn class    | Real-world use                                       |
| ------------------------- | ---------------------------------- | ------------------------------ | ---------------- | ---------------------------------------------------- |
| Standardization (Z-score) | `(x - mean) / std`                 | No fixed range, mostly -3 to 3 | `StandardScaler` | Salary, age, and height together in a model          |
| Min-Max scaling           | `(x - min) / (max - min)`          | `0` to `1`                     | `MinMaxScaler`   | Image pixel brightness, from 0 to 255 down to 0 to 1 |
| Max-Abs scaling           | `x / max(abs(x))`                  | `-1` to `1`                    | `MaxAbsScaler`   | Sparse data such as word counts, with many zeros     |
| Robust scaling            | `(x - median) / IQR`               | No fixed range                 | `RobustScaler`   | Incomes where a few people earn a huge amount        |
| Unit vector normalization | Each row divided by its own length | Row length becomes `1`         | `Normalizer`     | Comparing text documents by direction, not by size   |

Notes:

- The word "normalization" is used in two ways. In many courses it means min-max scaling. In some books it means any kind of scaling.
- The `Normalizer` works on rows, while all the others work on columns.

---

## 4. Standardization: Intuition

Think of it as measuring every column in the same ruler: **how many standard deviations away from the average is this value?** It takes two steps.

```mermaid
flowchart TD
    A["Original value x"] --> B["Step 1: Centering, subtract the mean"]
    B --> C["Mean of the column becomes 0"]
    C --> D["Step 2: Scaling, divide by the standard deviation"]
    D --> E(["Z-score: spread of the column becomes 1"])
```

| Step                   | What it does                                                            |
| ---------------------- | ----------------------------------------------------------------------- |
| Centering (`x - mean`) | Moves the data so the average sits at `0`                               |
| Scaling (`/ std`)      | Stretches or shrinks the data so one step equals one standard deviation |

Real-world example: a class where height is in centimetres and weight is in kilograms.

| Column | Class average | Std     | A student's value | Z-score                |
| ------ | ------------- | ------- | ----------------- | ---------------------- |
| Height | `160 cm`      | `10 cm` | `180 cm`          | `(180 - 160) / 10 = 2` |
| Weight | `55 kg`       | `5 kg`  | `65 kg`           | `(65 - 55) / 5 = 2`    |

Height and weight have different units and sizes, but both Z-scores are `2`. This student is equally far above average in both. A model can now compare the two columns fairly.

How to read a Z-score:

| Z-score | Meaning                               |
| ------- | ------------------------------------- |
| `0`     | Exactly average                       |
| `+1`    | One standard deviation above average  |
| `-2`    | Two standard deviations below average |

For roughly bell-shaped data, about 68 percent of values lie within `-1` to `+1`, about 95 percent within `-2` to `+2`, and about 99.7 percent within `-3` to `+3`.

---

## 5. Impact of Outliers

The mean and standard deviation are both **pulled strongly by outliers**. Since standardization uses both, an outlier changes how every other value is scaled.

Real-world example: monthly salaries (in thousands of rupees) in a small team, first without and then with the CEO.

| Salary (thousand rupees) | Z-score without the CEO | Z-score with the CEO (`500`) |
| ------------------------ | ----------------------- | ---------------------------- |
| `30`                     | `-1.36`                 | `-0.48`                      |
| `32`                     | `-0.81`                 | `-0.46`                      |
| `35`                     | `0.00`                  | `-0.45`                      |
| `38`                     | `0.81`                  | `-0.43`                      |
| `40`                     | `1.36`                  | `-0.42`                      |
| `500` (CEO)              | not present             | `2.24`                       |

| Case            | Mean    | Std      |
| --------------- | ------- | -------- |
| Without the CEO | `35`    | `3.69`   |
| With the CEO    | `112.5` | `173.33` |

What happens:

- With the outlier, the five normal employees are squeezed into a tiny range (`-0.48` to `-0.42`). The real differences between them almost disappear.
- The outlier is **not removed**. It simply gets a large Z-score.
- A model trained on these values can no longer tell the five employees apart.

How to deal with it:

| Option                | Idea                                                    |
| --------------------- | ------------------------------------------------------- |
| Handle outliers first | Remove them if they are errors, or cap them to a limit  |
| Use `RobustScaler`    | Uses the median and IQR, which outliers do not distort  |
| Transform the column  | A log transform reduces the effect of very large values |

---

## 6. When to Use Standardization

```mermaid
flowchart TD
    A{"Is the model sensitive to feature scale?"} -->|"No: tree-based models"| B(["Scaling is not needed"])
    A -->|"Yes"| C{"Does the data have many outliers?"}
    C -->|"Yes"| D(["Handle outliers first or use RobustScaler"])
    C -->|"No"| E{"Do you need a fixed range like 0 to 1?"}
    E -->|"Yes"| F(["Use Min-Max scaling"])
    E -->|"No"| G(["Use Standardization"])
```

Use standardization when:

- The algorithm uses distances or gradient descent: KNN, K-Means, SVM, linear and logistic regression, neural networks, PCA.
- The columns have different units or very different sizes.
- The data is roughly bell-shaped, or at least has no extreme outliers.
- You do not need the values inside a fixed range.

| Real-world situation                                                                   | Why standardize                    |
| -------------------------------------------------------------------------------------- | ---------------------------------- |
| Recommending similar customers by age and income (KNN)                                 | Income would dominate the distance |
| Reducing many house features such as area and rooms (PCA)                              | Area would dominate the components |
| Predicting a patient's risk from age, blood pressure, and cholesterol (neural network) | Training is faster and more stable |
| Grouping shoppers by yearly spend and visits per month (K-Means)                       | Spend would dominate the clusters  |

Standardization is usually not needed or not the best choice when:

| Situation                                                 | Better choice                                      |
| --------------------------------------------------------- | -------------------------------------------------- |
| Tree-based models (decision tree, random forest, XGBoost) | No scaling needed                                  |
| You need values between `0` and `1`, such as image pixels | Min-Max scaling                                    |
| Data has many outliers                                    | `RobustScaler`, or handle the outliers first       |
| Sparse data with many zeros                               | `MaxAbsScaler` (centering would destroy the zeros) |
| One-hot encoded columns                                   | Usually left as they are                           |

---

## 7. X_train and y_train in sklearn

Before scaling, you split the data. This is the standard sklearn naming that you will see everywhere.

| Name      | What it holds                                         | Shape (in words)                    |
| --------- | ----------------------------------------------------- | ----------------------------------- |
| `X`       | All input columns (features)                          | rows x number of features (a table) |
| `y`       | The column to predict (target, label)                 | one value per row (a single column) |
| `X_train` | Features of the rows used to **train** the model      | training rows x number of features  |
| `y_train` | Targets of those same training rows                   | one value per training row          |
| `X_test`  | Features of the rows kept aside to **test** the model | test rows x number of features      |
| `y_test`  | Targets of those test rows                            | one value per test row              |

- Capital `X` is a 2D table and lowercase `y` is a 1D column. This is a convention.
- Real-world analogy: practising with old question papers is training (`X_train`, `y_train`), and the real exam with unseen questions is testing (`X_test`, `y_test`).

```python
from sklearn.model_selection import train_test_split

X = df.drop('target', axis=1)        # features: every column except the one to predict
y = df['target']                     # target: the column to predict

X_train, X_test, y_train, y_test = train_test_split(
    X, y,
    test_size=0.2,       # 20 percent of the rows go to the test set
    random_state=42      # fixed shuffle, so the split is the same every run
)
```

| Parameter      | Meaning                                                                     |
| -------------- | --------------------------------------------------------------------------- |
| `test_size`    | Fraction of rows for testing, such as `0.2` or `0.3`                        |
| `random_state` | Any fixed number makes the random split repeatable                          |
| `stratify=y`   | Keeps the class proportions the same in train and test (for classification) |
| `shuffle`      | Rows are shuffled before splitting (default is `True`)                      |

Notes:

- The four outputs always come back in this order: `X_train, X_test, y_train, y_test`.
- If the data has 1000 rows and `test_size=0.2`, then `X_train` and `y_train` have 800 rows, and `X_test` and `y_test` have 200 rows.
- The test set is only for the final check. The model never learns from it.

### Using StandardScaler with X_train

```python
from sklearn.preprocessing import StandardScaler

scaler = StandardScaler()

X_train_scaled = scaler.fit_transform(X_train)    # learn mean and std from X_train, then apply them
X_test_scaled = scaler.transform(X_test)          # apply the SAME mean and std to X_test
```

```mermaid
flowchart TD
    A[("Full data: X and y")] --> B["train_test_split"]
    B --> C["X_train, y_train"]
    B --> D["X_test, y_test"]
    C --> E["scaler.fit_transform(X_train): learns mean and std"]
    E --> F(["X_train_scaled"])
    E -->|"same mean and std"| G["scaler.transform(X_test)"]
    D --> G
    G --> H(["X_test_scaled"])
```

| Method            | What it does                                               |
| ----------------- | ---------------------------------------------------------- |
| `fit()`           | Learns the mean and std of each column from the data given |
| `transform()`     | Applies the learned mean and std to the data given         |
| `fit_transform()` | Does both in one step (use on the training data only)      |

Notes:

- **Fit only on `X_train`.** If you fit on the whole data or on `X_test`, information from the test set leaks into training (data leakage), and your test score becomes too optimistic. Real-world analogy: setting your marking scale using the real exam paper before you take it.
- The learned values are stored in `scaler.mean_` (column means) and `scaler.scale_` (column standard deviations).
- sklearn's `StandardScaler` uses the population standard deviation (divides by `n`), while pandas `std()` divides by `n - 1`.
- Only the features (`X_train`, `X_test`) are scaled. In classification, `y_train` is never scaled because it holds class labels.
- The output is a NumPy array without column names. In recent sklearn versions, `StandardScaler().set_output(transform='pandas')` returns a DataFrame instead.

---

## Summary

| Point       | Remember                                                                     |
| ----------- | ---------------------------------------------------------------------------- |
| Definition  | `z = (x - mean) / std`, giving mean `0` and std `1`                          |
| Why         | Different units and sizes confuse distance-based and gradient-based models   |
| Types       | Standardization, Min-Max, Max-Abs, Robust, and unit vector normalization     |
| Intuition   | How many standard deviations from the average                                |
| Outliers    | They distort the mean and std, and squeeze the normal values together        |
| When to use | KNN, K-Means, SVM, linear models, neural networks, PCA, and bell-shaped data |
| Not needed  | Tree-based models                                                            |
| sklearn     | Split first, `fit_transform` on `X_train`, then `transform` on `X_test`      |

---

## Further Reading

GeeksforGeeks pages

- [What is Standardization in Machine Learning](https://www.geeksforgeeks.org/machine-learning/standardization-in-machine-learning/): basic idea and implementation.
- [Compare effect of different scalers on data with outliers in Scikit Learn](https://geeksforgeeks.org/compare-effect-of-different-scalers-on-data-with-outliers-in-scikit-learn): shows how `StandardScaler`, `MinMaxScaler`, `RobustScaler`, and `Normalizer` behave with outliers.

Documentation

- [scikit-learn: Importance of Feature Scaling](https://scikit-learn.org/stable/auto_examples/preprocessing/plot_scaling_importance.html): how scaling affects KNN, PCA, and logistic regression, with `train_test_split` and `StandardScaler` code.