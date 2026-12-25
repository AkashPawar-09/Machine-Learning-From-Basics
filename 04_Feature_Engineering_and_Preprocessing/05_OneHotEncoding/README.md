# 5 - One-Hot Encoding

## Table of Contents

1. [Introduction to One-Hot Encoding](#1-introduction-to-one-hot-encoding)
2. [Why Do We Need It?](#2-why-do-we-need-it)
3. [Real-World Applications](#3-real-world-applications)
4. [On Which Data: Nominal or Ordinal?](#4-on-which-data-nominal-or-ordinal)
5. [Dummy Variable Trap](#5-dummy-variable-trap)
6. [Multicollinearity (Short Note)](#6-multicollinearity-short-note)
7. [Why Not pandas get_dummies?](#7-why-not-pandas-get_dummies)
8. [Sparse Matrix, toarray() and hstack](#8-sparse-matrix-toarray-and-hstack)
9. [Limitations](#9-limitations)
10. [Summary](#summary)
11. [Further Reading](#further-reading)

---

## 1. Introduction to One-Hot Encoding

**One-hot encoding** converts a categorical column into **several new columns, one for each category**. Each new column holds only `0` or `1`: `1` means "this row belongs to this category" and `0` means "it does not". In each row exactly one column is `1` ("hot"), and all the others are `0`.

Example: a bag of coloured balls.

| Ball   | Colour |
| ------ | ------ |
| Ball 1 | Red    |
| Ball 2 | Green  |
| Ball 3 | Blue   |
| Ball 4 | Red    |

After one-hot encoding the `Colour` column becomes three columns:

| Ball   | Colour | `is_Red` | `is_Green` | `is_Blue` |
| ------ | ------ | -------- | ---------- | --------- |
| Ball 1 | Red    | `1`      | `0`        | `0`       |
| Ball 2 | Green  | `0`      | `1`        | `0`       |
| Ball 3 | Blue   | `0`      | `0`        | `1`       |
| Ball 4 | Red    | `1`      | `0`        | `0`       |

```mermaid
flowchart TD
    A["Colour column: Red, Green, Blue"] --> B["One-hot encoding"]
    B --> C["is_Red column"]
    B --> D["is_Green column"]
    B --> E["is_Blue column"]
    C --> F(["Each row has one 1 and the rest 0"])
    D --> F
    E --> F
```

Notes:

- The number of new columns equals the number of categories (`k` categories give `k` columns).
- The original column is removed after encoding.
- The new columns are also called **dummy variables** or indicator variables.

---

## 2. Why Do We Need It?

Models need numbers. A simple way is to number the categories, such as Red = `1`, Green = `2`, Blue = `3`. But that creates a problem:

| Problem with numbering the colours | Explanation                                           |
| ---------------------------------- | ----------------------------------------------------- |
| A false order appears              | The model sees Blue (`3`) as "greater than" Red (`1`) |
| False distances appear             | Red and Blue look "twice as far" as Red and Green     |
| Averages become meaningless        | The average of Red and Blue (`2`) looks like Green    |

Colours have no order, so these relationships are made up, and a model (especially linear and distance-based ones) may learn wrong patterns from them.

One-hot encoding fixes this. Every category gets its own column, so all categories are **equal and independent**, and no order is created.

---

## 3. Real-World Applications

| Application                        | Nominal column           | Columns created                    |
| ---------------------------------- | ------------------------ | ---------------------------------- |
| Used car price prediction          | Fuel type                | Petrol, Diesel, CNG, Electric      |
| Customer churn prediction          | Region or city           | One column per region              |
| Online shop product recommendation | Product category         | Mobiles, Fashion, Books, and so on |
| Movie or music recommendation      | Genre                    | One column per genre               |
| Delivery time prediction           | Vehicle type             | Bike, Car, Van                     |
| Fraud detection in payments        | Payment mode             | Cash, UPI, Card                    |
| Medical prediction                 | Blood group              | A, B, AB, O                        |
| Text processing (NLP)              | A word from a vocabulary | One column per word                |

---

## 4. On Which Data: Nominal or Ordinal?

One-hot encoding is mainly for **nominal data**: categories with no order (colour, city, payment mode).

```mermaid
flowchart TD
    A{"Do the categories have a natural order?"} -->|"No: nominal data"| B(["One-hot encoding"])
    A -->|"Yes: ordinal data"| C(["Ordinal encoding is usually better"])
```

| Data type                 | Best encoding               | Why                                        |
| ------------------------- | --------------------------- | ------------------------------------------ |
| Nominal (colour, city)    | One-hot encoding            | No order exists, so none should be created |
| Ordinal (size, education) | Ordinal encoding            | Keeps the order in one column              |
| Target column (`y`)       | Label encoding              | Class names become numbers                 |
| Binary (yes or no)        | A single `0` and `1` column | Two categories need only one column        |

Notes:

- One-hot can also be used on ordinal data when there are only a few categories and you are not sure that the steps are equal. It works, but it throws away the order information and adds more columns.
- It suits columns with a **small or medium number of categories**. For very many categories (for example, thousands of cities), it creates too many columns.

---

## 5. Dummy Variable Trap

### The problem

After one-hot encoding, the new columns are **not independent**. If you know all columns but one, you can work out the missing one. For every row:

```text
is_Red + is_Green + is_Blue = 1
```

So one column can always be written from the others:

```text
is_Red = 1 - is_Green - is_Blue
```

| Ball   | Colour | `is_Green + is_Blue` | `1 - (is_Green + is_Blue)` | Actual `is_Red` |
| ------ | ------ | -------------------- | -------------------------- | --------------- |
| Ball 1 | Red    | `0`                  | `1`                        | `1`             |
| Ball 2 | Green  | `1`                  | `0`                        | `0`             |
| Ball 3 | Blue   | `1`                  | `0`                        | `0`             |
| Ball 4 | Red    | `0`                  | `1`                        | `1`             |

The `is_Red` column is a perfect copy of information already inside the other two. This redundancy is the **dummy variable trap**: using all `k` dummy columns together makes them perfectly dependent.

### Why it hurts (linear models)

A linear model has an intercept, which behaves like an extra column that is always `1`. That column equals the sum of all the dummy columns, so the model has one column too many.

Take the model `price = b0 + b1 * is_Red + b2 * is_Green + b3 * is_Blue`. Two different sets of coefficients give exactly the same predictions:

| Coefficients | `b0` | `b1` | `b2` | `b3` | Red price | Green price | Blue price |
| ------------ | ---- | ---- | ---- | ---- | --------- | ----------- | ---------- |
| Solution 1   | `10` | `0`  | `5`  | `8`  | `10`      | `15`        | `18`       |
| Solution 2   | `15` | `-5` | `0`  | `3`  | `10`      | `15`        | `18`       |

Adding `5` to `b0` and subtracting `5` from each of `b1`, `b2`, and `b3` changes nothing, because exactly one of the three columns is `1` in every row. There are endless solutions, so the coefficients cannot be found uniquely and have no clear meaning.

### The fix: drop one column

Remove one dummy column (for example the first one, `is_Red`). With `k` categories keep only `k - 1` columns.

| Ball   | Colour | `is_Green` | `is_Blue` | How to read it                    |
| ------ | ------ | ---------- | --------- | --------------------------------- |
| Ball 1 | Red    | `0`        | `0`       | Both `0` means Red (the baseline) |
| Ball 2 | Green  | `1`        | `0`       | Green                             |
| Ball 3 | Blue   | `0`        | `1`       | Blue                              |
| Ball 4 | Red    | `0`        | `0`       | Both `0` means Red (the baseline) |

No information is lost: Red is the row where both remaining columns are `0`.

The dropped category becomes the **reference (baseline)**, and the model is now `price = b0 + b2 * is_Green + b3 * is_Blue`:

| Coefficient | Meaning                                  | From the table above |
| ----------- | ---------------------------------------- | -------------------- |
| `b0`        | The price of the baseline category (Red) | `10`                 |
| `b2`        | How much Green differs from Red          | `15 - 10 = 5`        |
| `b3`        | How much Blue differs from Red           | `18 - 10 = 8`        |

Now there is exactly one solution, and every coefficient has a clear meaning.

```mermaid
flowchart TD
    A["Colour with k = 3 categories"] --> B["One-hot gives 3 columns"]
    B --> C["is_Red + is_Green + is_Blue = 1 in every row"]
    C --> D(["Perfect multicollinearity: the dummy variable trap"])
    D --> E["Drop one column"]
    E --> F(["k - 1 = 2 columns, a unique solution"])
```

Notes:

- A column with only 2 categories (such as yes or no) becomes just **one** column after dropping one.
- It does not matter much which column is dropped. The first one is the usual choice. It only changes which category is the baseline.
- Tree-based models do not suffer from the trap, and regularized models (Ridge, Lasso) cope with it, but dropping a column is still harmless and keeps the data smaller.
- Some libraries do not stop you: they quietly pick one of the many solutions, which can hide the problem. For linear models, drop one column by habit.

---

## 6. Multicollinearity

**Multicollinearity** means two or more input features are strongly related to each other, so one can be predicted from the others.

| Point                     | Meaning                                                                                                   |
| ------------------------- | --------------------------------------------------------------------------------------------------------- |
| Perfect multicollinearity | One feature is an exact combination of others (like the dummy columns, which always add up to `1`)        |
| High multicollinearity    | Features are strongly, but not exactly, related (like height in cm and weight in kg)                      |
| Problem                   | The model cannot tell the separate effect of each feature, so coefficients become unstable or meaningless |
| Worst case                | In linear regression the calculation can fail, because the feature matrix cannot be inverted              |
| Mostly affects            | Linear and logistic regression, especially when you want to interpret coefficients                        |
| Hardly affects            | Tree-based models, where predictions are not harmed                                                       |
| How to detect             | Correlation matrix, or VIF (Variance Inflation Factor)                                                    |
| How to fix                | Drop one of the related features, combine them, or use regularization                                     |

---

## 7. Why Not pandas get_dummies?

`pd.get_dummies()` also does one-hot encoding in one line, for example `pd.get_dummies(df['colour'], drop_first=True)`. It is quick and fine for **exploring data**. But for **machine learning** with a train and test split, sklearn's `OneHotEncoder` is preferred, because `get_dummies` has no memory.

| Aspect                                           | `pd.get_dummies`                                                  | sklearn `OneHotEncoder`                                   |
| ------------------------------------------------ | ----------------------------------------------------------------- | --------------------------------------------------------- |
| Remembers the categories?                        | No, it works only on the data you give it                         | Yes, `fit` learns the categories from the training data   |
| Same columns in train and test?                  | Not guaranteed. A category missing in one set changes the columns | Guaranteed, `transform` reuses the learned columns        |
| A new category in the test data                  | Creates a mismatch in the columns                                 | Can be handled with `handle_unknown='ignore'` (all zeros) |
| Works inside a `Pipeline` or `ColumnTransformer` | No                                                                | Yes                                                       |
| Drop a column                                    | `drop_first=True`                                                 | `drop='first'`                                            |
| Output                                           | DataFrame with named columns                                      | Sparse matrix by default                                  |
| Best for                                         | Quick analysis and exploration                                    | Model building and deployment                             |

Why the memory matters : suppose the training data has the colours Red, Green, Blue, but the test data has only Red and Green. `get_dummies` creates 3 columns for training and 2 for testing, so the model gets a different number of features and fails. `OneHotEncoder` remembers the 3 columns learned in training and gives 3 columns again.

Basic usage of `OneHotEncoder` :

```python
from sklearn.preprocessing import OneHotEncoder

ohe = OneHotEncoder(drop='first')                        # drop one column to avoid the dummy variable trap
train_encoded = ohe.fit_transform(X_train[['colour']])   # learn categories from training data, then encode
test_encoded = ohe.transform(X_test[['colour']])         # reuse the same categories for test data
```

Always `fit` on `X_train` only, and only `transform` the test data, as with scalers.

---

## 8. Sparse Matrix, toarray() and hstack

### Why toarray()

By default `OneHotEncoder` returns a **sparse matrix**, not a normal table. In one-hot data most values are `0`, so a sparse matrix stores only the positions of the `1`s and saves memory.

| Storage       | What is stored                                      | For the 4 colour balls (3 columns, 12 cells) |
| ------------- | --------------------------------------------------- | -------------------------------------------- |
| Dense array   | Every cell, including all the zeros                 | 12 numbers                                   |
| Sparse matrix | Only the positions and values of the non-zero cells | 4 entries (one `1` per row)                  |

Many tools expect a normal (dense) array: `np.hstack`, building a DataFrame, plotting, and some models. **`toarray()` converts the sparse matrix into a normal dense NumPy array.** Note that the dense version uses more memory, which matters when there are very many categories.

You can also ask for dense output directly with `OneHotEncoder(sparse_output=False)` (in older sklearn versions the argument was called `sparse`).

### Why hstack

The encoder is applied to only the categorical columns. The numerical columns stay as they are. `hstack` (horizontal stack) **joins arrays side by side, column-wise**, to build one final feature table.

| Array                                 | Shape (rows, columns) |
| ------------------------------------- | --------------------- |
| Numeric columns (for example `price`) | `(4, 1)`              |
| Encoded colour columns                | `(4, 2)`              |
| After `hstack`                        | `(4, 3)`              |

Both arrays must have the **same number of rows**. The columns are added next to each other.

```python
import numpy as np

train_dense = train_encoded.toarray()                                # sparse matrix to a normal array
X_train_final = np.hstack((X_train[['price']].values, train_dense))  # numeric columns + encoded columns side by side
```

```mermaid
flowchart TD
    A["Categorical columns"] --> B["OneHotEncoder"]
    B --> C["Sparse matrix"]
    C --> D["toarray()"]
    D --> E["Dense array"]
    F["Numerical columns"] --> G["np.hstack"]
    E --> G
    G --> H(["Final feature matrix for the model"])
```

Notes:

- `np.hstack` needs dense arrays, which is why `toarray()` comes first.
- If the data is very large, keep it sparse and use `scipy.sparse.hstack` instead.
- Doing this by hand for many columns gets messy. `ColumnTransformer` automates the same idea, and it comes in a later note.
- Output from `toarray()` has no column names. `ohe.get_feature_names_out()` gives the names of the new columns.

---

## 9. Limitations

| Limitation          | Meaning                                                                      |
| ------------------- | ---------------------------------------------------------------------------- |
| More columns        | `k` categories add `k` (or `k - 1`) columns, so the data becomes wider       |
| High cardinality    | A column with thousands of categories adds thousands of mostly-zero columns  |
| Dummy variable trap | All `k` columns cause multicollinearity in linear models, so drop one        |
| Unseen categories   | A new category in test data needs a plan (such as `handle_unknown='ignore'`) |
| Lost order          | For ordinal data the order information is not kept                           |

For high-cardinality columns, other options exist: group rare categories into "Other", or use frequency or target encoding.

---

## Further Reading

GeeksforGeeks page

- [ML | Dummy variable trap in Regression Models](https://www.geeksforgeeks.org/machine-learning/ml-dummy-variable-trap-in-regression-models/): dummy variables, one-hot encoding, and the trap with a simple example.

Web articles

- [Beware of the Dummy Variable Trap in pandas](https://towardsdatascience.com/beware-of-the-dummy-variable-trap-in-pandas-727e8e6b8bde): multicollinearity, the train and test column mismatch with `get_dummies`, and the `OneHotEncoder` fix.
- [What Is the Dummy Variable Trap? (With Pandas Code Examples)](https://builtin.com/machine-learning/dummy-variable-trap-pandas): how to avoid the trap by dropping one column.