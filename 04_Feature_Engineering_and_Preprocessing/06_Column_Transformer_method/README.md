# 6 - ColumnTransformer in scikit-learn

## Table of Contents

1. [What is ColumnTransformer?](#1-what-is-columntransformer)
2. [About the Notebook](#2-about-the-notebook)
3. [Preprocessing Plan for Each Column](#3-preprocessing-plan-for-each-column)
4. [Approach Without ColumnTransformer](#4-approach-without-columntransformer)
5. [Approach With ColumnTransformer](#5-approach-with-columntransformer)
6. [Comparison of the Two Approaches](#6-comparison-of-the-two-approaches)
7. [Points to Fix in the Notebook](#7-points-to-fix-in-the-notebook)
8. [Useful Extras](#8-useful-extras)
9. [Summary](#summary)
10. [Further Reading](#further-reading)

---

## 1. What is ColumnTransformer?

Real datasets have different kinds of columns, and each kind needs different preparation : numbers with missing values need imputing, ordered categories need ordinal encoding, unordered categories need one-hot encoding, and some columns need nothing.

**`ColumnTransformer`** (from `sklearn.compose`) applies a **different transformer to each group of columns** in one step, and then joins all the results side by side into a single feature matrix.

Real-world idea: a school admission form. Each field is checked in its own way (date of birth, marks, city), but at the end you get one complete, cleaned form. `ColumnTransformer` is that one-step checker for a dataset.

```mermaid
flowchart TD
    A["Input DataFrame"] --> B["ColumnTransformer"]
    B --> C["Transformer 1 on its columns"]
    B --> D["Transformer 2 on its columns"]
    B --> E["Transformer 3 on its columns"]
    B --> F["Remaining columns: drop or passthrough"]
    C --> G(["Joined side by side into one array"])
    D --> G
    E --> G
    F --> G
```

---

## 2. About the Notebook

`Column_Transformer_in_sk-learn.ipynb` prepares a small COVID dataset in two ways: manually, step by step, and then with `ColumnTransformer`, to show that both give the same `7`-column result. The data file `covid_toy.csv` (100 rows and 6 columns) is read by the notebook but was not uploaded, so keep it in the same folder as the notebook.

| Step                                  | What the notebook does                                                                           |
| ------------------------------------- | ------------------------------------------------------------------------------------------------ |
| 1. Load data                          | Reads `covid_toy.csv`, checks the shape and the missing values                                   |
| 2. Train-test split                   | `test_size=0.2`, giving `X_train` `(80, 5)` and `X_test` `(20, 5)`                               |
| 3. Approach without ColumnTransformer | Imputer, ordinal encoder, and one-hot encoder used one by one, then joined with `np.concatenate` |
| 4. Approach with ColumnTransformer    | One `ColumnTransformer` doing all the steps together                                             |
| 5. Check                              | Both approaches give shape `(80, 7)` for train and `(20, 7)` for test                            |
| 6. Inspect                            | `named_transformers_` gives access to one fitted transformer                                     |

Columns of the dataset:

| Column      | Meaning                                    |
| ----------- | ------------------------------------------ |
| `age`       | Age of the person                          |
| `gender`    | Male or Female                             |
| `fever`     | Body temperature (`10` values are missing) |
| `cough`     | Cough type: Mild or Strong                 |
| `city`      | One of 4 cities                            |
| `has_covid` | Target: yes or no                          |

---

## 3. Preprocessing Plan for Each Column

| Column      | Type                    | Problem or need              | Tool used                                                 | Columns after   |
| ----------- | ----------------------- | ---------------------------- | --------------------------------------------------------- | --------------- |
| `age`       | Numerical               | Nothing                      | Left as it is (`passthrough`)                             | `1`             |
| `gender`    | Nominal                 | Text, no order               | `OneHotEncoder(drop='first')`                             | `1`             |
| `fever`     | Numerical               | Missing values               | `SimpleImputer` (mean by default)                         | `1`             |
| `cough`     | Ordinal (Mild < Strong) | Text with an order           | `OrdinalEncoder`                                          | `1`             |
| `city`      | Nominal                 | Text, no order, 4 categories | `OneHotEncoder(drop='first')`                             | `3`             |
| `has_covid` | Target                  | Text label                   | Label encoding (planned in the notebook, not applied yet) | not part of `X` |

Total feature columns: `1 + 1 + 1 + 1 + 3 = 7`. After dropping the first column, `gender` (2 categories) gives `1` column and `city` (4 categories) gives `3` columns, so one-hot encoding together makes `4` columns.

```mermaid
flowchart TD
    A["age"] --> A1["Passthrough"]
    B["fever"] --> B1["SimpleImputer"]
    C["cough"] --> C1["OrdinalEncoder"]
    D["gender and city"] --> D1["OneHotEncoder with drop first"]
    A1 --> E(["7 numeric columns"])
    B1 --> E
    C1 --> E
    D1 --> E
```

---

## 4. Approach Without ColumnTransformer

Each column group gets its own transformer. The outputs are NumPy arrays, which are then joined.

| Step            | Transformer                                                | Shape for train |
| --------------- | ---------------------------------------------------------- | --------------- |
| Fever           | `SimpleImputer()` on `X_train[['fever']]`                  | `(80, 1)`       |
| Cough           | `OrdinalEncoder(categories=[['Mild', 'Strong']])`          | `(80, 1)`       |
| Gender and city | `OneHotEncoder(drop='first', sparse_output=False)`         | `(80, 4)`       |
| Age             | Taken out of `X_train` as it is                            | `(80, 1)`       |
| Join all        | `np.concatenate((age, fever, gender_city, cough), axis=1)` | `(80, 7)`       |

```python
X_train_transformed = np.concatenate((X_train_age, X_train_fever, X_train_gender_city, X_train_cough), axis=1)
```

`axis=1` joins the arrays side by side as new columns (not as new rows).

Resulting column order: `age`, `fever`, `gender and city` (4 columns), `cough`.

Problems of this approach:

- Many separate variables and many lines, so it is easy to make a mistake.
- You must repeat every step for the test data, and keep the column order the same.
- It cannot be used neatly inside a `Pipeline`.

---

## 5. Approach With ColumnTransformer

```python
from sklearn.compose import ColumnTransformer

transformer = ColumnTransformer(transformers=[
    ('tnf1', SimpleImputer(), ['fever']),
    ('tnf2', OrdinalEncoder(categories=[['Mild', 'Strong']]), ['cough']),
    ('tnf3', OneHotEncoder(sparse_output=False, drop='first'), ['gender', 'city'])
], remainder='passthrough')
```

Each entry in `transformers` is a tuple of three things: **(name, transformer, columns)**.

| Part        | Meaning                                                  | Example           |
| ----------- | -------------------------------------------------------- | ----------------- |
| name        | Any label you choose, used to find the transformer later | `'tnf1'`          |
| transformer | The object that transforms the columns                   | `SimpleImputer()` |
| columns     | The list of column names (or positions) it works on      | `['fever']`       |

The `remainder` parameter decides what happens to columns that are not listed :

| Value              | Result                                                              |
| ------------------ | ------------------------------------------------------------------- |
| `'drop'` (default) | Unlisted columns are removed from the output                        |
| `'passthrough'`    | Unlisted columns are kept unchanged and placed at the **right** end |

Here `age` is not listed, and `remainder = 'passthrough'` keeps it. So the output order is the order of the listed transformers, then the passthrough columns :

| Position | Column                                   |
| -------- | ---------------------------------------- |
| 1        | `fever` (imputed)                        |
| 2        | `cough` (`0` for Mild, `1` for Strong)   |
| 3 to 6   | `gender` and `city` (one-hot, 4 columns) |
| 7        | `age` (passthrough)                      |

This order is different from the manual approach (where `age` was first), but it holds the same information.

The notebook calls `fit_transform` on `X_train` and `X_test` and gets shapes `(80, 7)` and `(20, 7)`. The imputed `fever` values show the training mean (about `100.66`) in the places that were missing.

To use one fitted step: `transformer.named_transformers_['tnf1']` returns the fitted `SimpleImputer`.

---

## 6. Comparison of the Two Approaches

| Aspect                 | Without ColumnTransformer          | With ColumnTransformer                                          |
| ---------------------- | ---------------------------------- | --------------------------------------------------------------- |
| Code length            | Long, many variables               | Short, one object                                               |
| Joining the outputs    | Manual `np.concatenate`            | Automatic                                                       |
| Column order           | You control it, easy to mix up     | Follows the order of the transformers, then passthrough columns |
| Repeating on test data | Repeat every step by hand          | One call: `transformer.transform(X_test)`                       |
| Works in a `Pipeline`  | Not neatly                         | Yes                                                             |
| Risk of errors         | High                               | Low                                                             |
| Final shape            | `(80, 7)` train and `(20, 7)` test | `(80, 7)` train and `(20, 7)` test                              |

---


```mermaid
flowchart TD
    A[("Full data")] --> B["train_test_split with random_state"]
    B --> C["X_train, y_train"]
    B --> D["X_test, y_test"]
    C --> E["transformer.fit_transform(X_train)"]
    E --> F(["Learns mean, categories, and so on"])
    F -->|"same learned values"| G["transformer.transform(X_test)"]
    D --> G
```

---

### 7. Useful Extras

| Feature                          | Use                                                                                                                   |
| -------------------------------- | --------------------------------------------------------------------------------------------------------------------- |
| `make_column_transformer`        | Same as `ColumnTransformer`, but the names are made for you                                                           |
| `make_column_selector`           | Select columns by data type or name pattern instead of typing each name                                               |
| `set_output(transform='pandas')` | Returns a DataFrame instead of a NumPy array                                                                          |
| `Pipeline`                       | Put the `ColumnTransformer` and the model in one object, so the model is trained and used with the same preprocessing |
| `named_transformers_`            | Access a fitted transformer by its name                                                                               |

---

## Further Reading

Documentation

- [scikit-learn: ColumnTransformer](https://scikit-learn.org/stable/modules/generated/sklearn.compose.ColumnTransformer.html): all parameters, the `remainder` options, the column order, and examples.