# 9 - Power Transformer (Box-Cox and Yeo-Johnson)

## Table of Contents

1. [What is a Power Transform?](#1-what-is-a-power-transform)
2. [Why Use It?](#2-why-use-it)
3. [Box-Cox Transformation](#3-box-cox-transformation)
4. [Yeo-Johnson Transformation](#4-yeo-johnson-transformation)
5. [Box-Cox vs Yeo-Johnson](#5-box-cox-vs-yeo-johnson)
6. [PowerTransformer in scikit-learn](#6-powertransformer-in-scikit-learn)
7. [Reading the Lambda Values](#7-reading-the-lambda-values)
8. [FunctionTransformer vs PowerTransformer](#8-functiontransformer-vs-powertransformer)
9. [Example Result](#9-example-result)
10. [When to Use and When Not](#10-when-to-use-and-when-not)
11. [Summary](#summary)
12. [Further Reading](#further-reading)

---

## 1. What is a Power Transform?

A **power transform** is a family of transformations that raise values to a power `lambda` (written `λ`) to make a skewed column look more like a **bell-shaped (normal) distribution**. Instead of you choosing log or square root by trial, the method **finds the best power automatically** for each column.

The two popular power transforms are:

- **Box-Cox**
- **Yeo-Johnson**

They are used on numerical, skewed features, and they are available in scikit-learn as `PowerTransformer`.

```mermaid
flowchart TD
    A[("Skewed numeric column")] --> B["PowerTransformer learns the best lambda"]
    B --> C["Apply the power formula with that lambda"]
    C --> D["Optional: standardize to mean 0 and std 1"]
    D --> E(["More normal-like column"])
```

---

## 2. Why Use It?

- Many models (linear regression, logistic regression, and others) work better when features are roughly normal and have steady variance.
- A skewed feature can hide patterns and give a few large values too much influence.
- Choosing log, square root, or reciprocal by hand needs trial and error. A power transform tries a whole range of powers and picks the best one for each column using **maximum likelihood**.
- It is a **monotonic** transformation, so the order of the values is kept.

---

## 3. Box-Cox Transformation

**Formula:**

```text
x_new = (x ^ λ - 1) / λ       when λ is not 0
x_new = ln(x)                 when λ is 0
```

| Term    | Meaning                                                                 |
| ------- | ----------------------------------------------------------------------- |
| `x`     | The original value. It must be **strictly positive** (`x > 0`)          |
| `λ`     | Lambda, the power. It is learned from the training data for each column |
| `x_new` | The transformed value                                                   |

How `λ` changes the shape:

| `λ` value | Resulting transformation               | Use                            |
| --------- | -------------------------------------- | ------------------------------ |
| `2`       | Square-like                            | Left-skewed data               |
| `1`       | `x - 1` (only a shift, no real change) | Data that is already symmetric |
| `0.5`     | Square-root-like                       | Moderate right skew            |
| `0`       | Natural log                            | Strong right skew              |
| `-1`      | Reciprocal-like (`1 - 1/x`)            | Very strong right skew         |

Worked example with `λ = 0.5` on the values `1, 4, 9, 16`:

| `x`  | `sqrt(x)` | `(sqrt(x) - 1) / 0.5` |
| ---- | --------- | --------------------- |
| `1`  | `1`       | `0`                   |
| `4`  | `2`       | `2`                   |
| `9`  | `3`       | `4`                   |
| `16` | `4`       | `6`                   |

The gaps in the original values (`3`, `5`, `7`) become equal steps (`2`, `2`, `2`), so the right tail is pulled in.

Important: Box-Cox **fails on zero and negative values**. A common workaround is to add a tiny constant (such as `0.000001`) before transforming. This works, but it is a hack, and columns with many zeros can be affected by the choice of that constant.

---

## 4. Yeo-Johnson Transformation

Yeo-Johnson is an extension of Box-Cox that **also works with zero and negative values**.

**Formula:**

| Condition                | Formula                               |
| ------------------------ | ------------------------------------- |
| `x >= 0` and `λ` not `0` | `((x + 1) ^ λ - 1) / λ`               |
| `x >= 0` and `λ = 0`     | `ln(x + 1)`                           |
| `x < 0` and `λ` not `2`  | `-((-x + 1) ^ (2 - λ) - 1) / (2 - λ)` |
| `x < 0` and `λ = 2`      | `-ln(-x + 1)`                         |

| Term    | Meaning                                                      |
| ------- | ------------------------------------------------------------ |
| `x`     | The original value, which can be positive, zero, or negative |
| `λ`     | Lambda, learned from the training data for each column       |
| `x_new` | The transformed value                                        |

Intuition:

- For `x >= 0` it behaves like Box-Cox applied to `x + 1`. Adding `1` is what makes `0` safe.
- For negative values it uses a mirrored formula with the power `2 - λ`.
- With `λ = 1` the transformation changes nothing (it is the identity).
- For purely positive data, Yeo-Johnson and Box-Cox give very similar lambdas and results.

---

## 5. Box-Cox vs Yeo-Johnson

| Aspect            | Box-Cox                   | Yeo-Johnson                                                      |
| ----------------- | ------------------------- | ---------------------------------------------------------------- |
| Allowed values    | Strictly positive only    | Positive, zero, and negative                                     |
| Zeros in the data | Need a small offset first | Handled directly                                                 |
| Negative values   | Not possible              | Handled directly                                                 |
| Formula based on  | `x`                       | `x + 1` for positive values, a mirrored form for negative values |
| sklearn setting   | `method='box-cox'`        | `method='yeo-johnson'` (the default)                             |
| Typical choice    | Strictly positive data    | General purpose, the safer default                               |

---

## 6. PowerTransformer in scikit-learn

```python
from sklearn.preprocessing import PowerTransformer

pt = PowerTransformer(method='yeo-johnson')      # or method='box-cox'
X_train_new = pt.fit_transform(X_train)          # learn lambda from training data, then transform
X_test_new = pt.transform(X_test)                # use the same lambdas for test data

pt.lambdas_                                      # the learned lambda of each column
```

| Item                | Meaning                                                                                                  |
| ------------------- | -------------------------------------------------------------------------------------------------------- |
| `method`            | `'yeo-johnson'` (default) or `'box-cox'`                                                                 |
| `standardize`       | `True` by default: after the power transform the output is scaled to mean `0` and standard deviation `1` |
| `lambdas_`          | After `fit`, one lambda for each column                                                                  |
| `inverse_transform` | Converts transformed values back to the original scale                                                   |

Notes:

- `PowerTransformer` is **stateful**: it learns `λ` from the training data, so `fit` on training data only and `transform` on test data.
- Each column gets its own `λ`, estimated independently.
- Missing values (`NaN`) are ignored while learning and kept as `NaN` in the output.
- With `standardize=True` a separate `StandardScaler` step is not needed.
- Box-Cox on data with zeros or negatives raises an error, unless you add an offset.

---

## 7. Reading the Lambda Values

After fitting, `lambdas_` tells how each column was reshaped.

| `λ` value           | Equivalent to    | Meaning                                 |
| ------------------- | ---------------- | --------------------------------------- |
| About `1`           | No change        | The column was already fairly symmetric |
| Between `0` and `1` | Square-root-like | Mild right skew was corrected           |
| About `0`           | Log-like         | Strong right skew was corrected         |
| Negative            | Reciprocal-like  | Very strong right skew was corrected    |
| Greater than `1`    | Square-like      | Left skew was corrected                 |

---

## 8. FunctionTransformer vs PowerTransformer

| Aspect                 | `FunctionTransformer`                      | `PowerTransformer`                            |
| ---------------------- | ------------------------------------------ | --------------------------------------------- |
| Who picks the function | You (log, square, and so on)               | The method finds the best `λ` from the data   |
| Learns from data?      | No, it is stateless                        | Yes, it learns `λ` for every column           |
| Flexibility            | Any custom function                        | Only Box-Cox or Yeo-Johnson                   |
| Output scaling         | None                                       | Optional standardization (`standardize=True`) |
| Effort                 | Needs trial and error                      | Automatic                                     |
| Best for               | Domain-specific or simple fixed transforms | General skew correction across many columns   |

---

## 9. Example Result

On a regression problem with skewed ingredient columns (concrete strength data, linear regression, R2 score), power transforming the inputs gave a clear improvement:

| Input features          | R2 on the test set | R2 with cross-validation |
| ----------------------- | ------------------ | ------------------------ |
| Original (no transform) | `0.591`            | `0.461`                  |
| Box-Cox                 | `0.802`            | `0.666`                  |
| Yeo-Johnson             | `0.800`            | `0.683`                  |

Observations:

- Both methods improved a plain linear regression by a large margin, because skewed inputs were made more symmetric.
- Box-Cox and Yeo-Johnson learned nearly the same lambdas. The data were non-negative, which is the case where the two methods behave alike.
- The data had zeros in some columns, so Box-Cox needed a tiny offset while Yeo-Johnson did not.

---

## 10. When to Use and When Not

| Use it when                                                      | Avoid it or be careful when                                          |
| ---------------------------------------------------------------- | -------------------------------------------------------------------- |
| Columns are skewed and the model prefers normal-like features    | You use only tree-based models, which do not need it                 |
| You do not know which function (log or sqrt) suits each column   | A column is already symmetric                                        |
| You want one tool to fix many columns at once                    | The data is categorical or binary (0 and 1 columns)                  |
| The data has zeros or negatives (use Yeo-Johnson)                | You need to keep the original, easy-to-read units for interpretation |
| Models like linear regression, logistic regression, SVM, and KNN | The column has a few extreme outliers (handle those first)           |

Choosing the method:

```mermaid
flowchart TD
    A{"Are all values strictly positive?"} -->|"Yes"| B(["Box-Cox or Yeo-Johnson"])
    A -->|"No: zeros or negatives"| C(["Yeo-Johnson"])
    B --> D{"Do you want a simple default?"}
    D -->|"Yes"| C
    D -->|"No"| E(["Box-Cox"])
```

---

## Summary

| Point                               | Remember                                                                  |
| ----------------------------------- | ------------------------------------------------------------------------- |
| Goal                                | Make skewed features more normal                                          |
| Box-Cox                             | `(x^λ - 1) / λ`, or `ln(x)` when `λ = 0`, for positive values only        |
| Yeo-Johnson                         | Works for positive, zero, and negative values, and is the sklearn default |
| Lambda `λ`                          | The power, learned per column by maximum likelihood                       |
| `PowerTransformer`                  | Learns on training data, then transforms train and test with the same `λ` |
| `standardize=True`                  | Output also has mean `0` and std `1`                                      |
| Compared with `FunctionTransformer` | You choose the function there, here the data chooses the power            |
| Not needed for                      | Tree-based models                                                         |

---

## Further Reading

GeeksforGeeks page

- [Feature Transformation Techniques in Machine Learning](https://www.geeksforgeeks.org/machine-learning/feature-transformation-techniques-in-machine-learning/): explains power transformation with Box-Cox and Yeo-Johnson.

Documentation

- [scikit-learn: PowerTransformer](https://scikit-learn.org/stable/modules/generated/sklearn.preprocessing.PowerTransformer.html): parameters, the two methods, `lambdas_`, and the inverse formulas.