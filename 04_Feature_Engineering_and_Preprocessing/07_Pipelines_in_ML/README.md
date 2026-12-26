# 7 - Pipelines in Machine Learning

## Table of Contents

1. [What is a Pipeline?](#1-what-is-a-pipeline)
2. [About the Two Notebooks](#2-about-the-two-notebooks)
3. [Dataset and Train-Test Split](#3-dataset-and-train-test-split)
4. [The Five Steps of the Pipeline](#4-the-five-steps-of-the-pipeline)
5. [How a Pipeline Works: fit and predict](#5-how-a-pipeline-works-fit-and-predict)
6. [Exploring a Trained Pipeline](#6-exploring-a-trained-pipeline)
7. [Prediction and Accuracy](#7-prediction-and-accuracy)
8. [Saving and Loading the Pipeline with pickle](#8-saving-and-loading-the-pipeline-with-pickle)
9. [Predicting with the Loaded Pipeline](#9-predicting-with-the-loaded-pipeline)
10. [Further Reading](#further-reading)

---

## 1. What is a Pipeline?

A **pipeline** chains all the steps of a machine learning workflow (imputing, encoding, scaling, feature selection, and the model) into **one object**. You call `fit()` once to train every step, and `predict()` once to use every step.

Real-world idea: a car wash. Each car goes through the same stations (soap, rinse, dry) in the same order. A pipeline makes sure every row of data goes through the same stations, in the same order, for training and for new data.

Why use it:

| Benefit                 | Meaning                                                                             |
| ----------------------- | ----------------------------------------------------------------------------------- |
| Less code               | One `fit` and one `predict` instead of many separate calls                          |
| Safe (no data leakage)  | Learned values (mean, categories, and so on) come only from the training data       |
| Same steps every time   | Test data and new data get exactly the same preprocessing                           |
| Easy to save and deploy | One object holds all steps and the model                                            |
| Easy tuning             | You can search the settings of all steps together (for example with `GridSearchCV`) |

```mermaid
flowchart LR
    A[("Raw data")] --> B["Imputation"]
    B --> C["One-hot encoding"]
    C --> D["Scaling"]
    D --> E["Feature selection"]
    E --> F["Model"]
    F --> G(["Prediction"])
```

All steps except the last must be **transformers** (they change the data). The last step can be the model.

---

## 2. About the Two Notebooks

This README covers both notebooks.

| Notebook                      | Purpose                                                | Main content                                                                       |
| ----------------------------- | ------------------------------------------------------ | ---------------------------------------------------------------------------------- |
| `Pipelines_in_ML.ipynb`       | Build, train, explore, test, and save a pipeline       | Titanic data, 5 steps, `named_steps`, accuracy `0.603`, `pipe.pkl` export          |
| `Pedict_using_Pipeline.ipynb` | Load the saved pipeline and predict for new passengers | `pickle.load`, input as a NumPy array and as a DataFrame, the feature-name warning |

---

## 3. Dataset and Train-Test Split

The data is the Titanic dataset from seaborn. The notebook keeps 8 columns:

| Column        | Type                       | Role             |
| ------------- | -------------------------- | ---------------- |
| `alive`       | Text (`yes` or `no`)       | **Target** (`y`) |
| `pclass`      | Number (`1`, `2`, `3`)     | Feature          |
| `sex`         | Text                       | Feature          |
| `age`         | Number, has missing values | Feature          |
| `sibsp`       | Number                     | Feature          |
| `parch`       | Number                     | Feature          |
| `fare`        | Number                     | Feature          |
| `embark_town` | Text, has missing values   | Feature          |

Split: `test_size=0.2` and `random_state=12`.

| Part      | Shape      |
| --------- | ---------- |
| `X_train` | `(712, 7)` |
| `X_test`  | `(179, 7)` |

---

## 4. The Five Steps of the Pipeline

| Step | Name in the pipeline     | Tool                                         | What it does                                                                                                                               |
| ---- | ------------------------ | -------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------ |
| 1    | `Imputation_Transformer` | `ColumnTransformer` with two `SimpleImputer` | Fills missing `age` with the mean and missing `embark_town` with the most frequent town. `remainder='passthrough'` keeps the other columns |
| 2    | `OneHotEncoding`         | `ColumnTransformer` with `OneHotEncoder`     | Turns text columns into `0` and `1` columns. `handle_unknown='ignore'` gives all zeros for a category not seen in training                 |
| 3    | `Scaling`                | `ColumnTransformer` with `MinMaxScaler`      | Scales columns to `0` to `1` using `(x - min) / (max - min)`                                                                               |
| 4    | `feature_selection`      | `SelectKBest(score_func=chi2, k=8)`          | Keeps the 8 columns most related to the target. `chi2` needs non-negative values, which the scaling provides                               |
| 5    | `Train_the_model`        | `DecisionTreeClassifier()`                   | The model that learns and predicts                                                                                                         |

```python
pipe = Pipeline([
    ('Imputation_Transformer', trf1),
    ('OneHotEncoding', trf2),
    ('Scaling', trf3),
    ('feature_selection', trf4),
    ('Train_the_model', trf5)
])
```

Each item is a `(name, step)` pair. The names are chosen by me and are used later to find a step.

Notes:

- `remainder='passthrough'` keeps unlisted columns. The default `'drop'` would remove them. In step 3 there is no `remainder`, so every column that is not scaled is dropped.
- `slice(0, 10)` means columns `0` to `9` (the end `10` is not included).
- `make_pipeline` was imported in the notebook but not used. It builds the same pipeline and names the steps automatically.

---

## 5. How a Pipeline Works: fit and predict

```mermaid
flowchart TD
    A["pipe.fit(X_train, y_train)"] --> B["Step 1: learn, then transform"]
    B --> C["Step 2: learn, then transform"]
    C --> D["Step 3: learn, then transform"]
    D --> E["Step 4: learn, then transform"]
    E --> F["Step 5: train the model"]
    G["pipe.predict(X_test)"] --> H["Steps 1 to 4: only transform, with the learned values"]
    H --> I["Step 5: model predicts"]
    I --> J(["Predicted labels"])
```

| Call                         | What happens                                                                                                        |
| ---------------------------- | ------------------------------------------------------------------------------------------------------------------- |
| `pipe.fit(X_train, y_train)` | Each transformer learns from the training data and transforms it, then passes it on. The last step trains the model |
| `pipe.predict(X_test)`       | Each transformer only applies what it already learned, then the model predicts. Nothing is learned again            |

Because the learning happens only on `X_train`, the test data cannot leak into the training.

---

## 6. Exploring a Trained Pipeline

After training, the fitted steps can be inspected.

| Expression                                                 | Gives                                                                                                |
| ---------------------------------------------------------- | ---------------------------------------------------------------------------------------------------- |
| `pipe.named_steps`                                         | Dictionary of all steps by name                                                                      |
| `pipe.named_steps['Imputation_Transformer']`               | One step                                                                                             |
| `pipe.named_steps['Imputation_Transformer'].transformers_` | The fitted parts inside the `ColumnTransformer`, including the `remainder` columns `[0, 1, 3, 4, 5]` |
| `...transformers_[0][1].statistics_`                       | The learned value of the first imputer: `29.495` (the mean age of the training data)                 |
| `...transformers_[1][1].statistics_`                       | The learned value of the second imputer: `'Southampton'` (the most frequent town)                    |

This shows what the pipeline learned: it will fill any missing age with `29.495` and any missing town with Southampton.

---

## 7. Prediction and Accuracy

```python
y_pred = pipe.predict(X_test)
accuracy_score(y_test, y_pred)    # 0.6033...
```

The accuracy is `0.603`, about 60 percent correct. 

---

## 8. Saving and Loading the Pipeline with pickle

```python
import pickle

pickle.dump(pipe, open('pipe.pkl', 'wb'))       # save: 'wb' means write in binary
pipe = pickle.load(open('pipe.pkl', 'rb'))      # load: 'rb' means read in binary
```

```mermaid
flowchart TD
    A["Trained pipeline: pipe"] --> B["pickle.dump"]
    B --> C[("pipe.pkl file")]
    C --> D["pickle.load in another notebook or app"]
    D --> E(["Ready to predict, no retraining"])
```

Why save the whole pipeline (not only the model): the saved file contains every preprocessing step and the learned values, so new data is prepared exactly as the training data was.

Important points:

- Load only `pickle` files you trust. A pickle file can run code when it is loaded.
- Use the same versions of Python and scikit-learn when loading as when saving, or loading may fail or behave differently.

---

## 9. Predicting with the Loaded Pipeline

`Pedict_using_Pipeline.ipynb` loads `pipe.pkl` and predicts for two passengers. The input must have the **same 7 columns in the same order** as the training data: `pclass`, `sex`, `age`, `sibsp`, `parch`, `fare`, `embark_town`.

| Input   | `pclass` | `sex`  | `age` | `sibsp` | `parch`              | `fare` | `embark_town` | Prediction |
| ------- | -------- | ------ | ----- | ------- | -------------------- | ------ | ------------- | ---------- |
| Input 1 | `3`      | female | `25`  | `0`     | `0` (see section 11) | `11.5` | Southampton   | `no`       |
| Input 2 | `2`      | male   | `22`  | `2`     | `1`                  | `12.0` | Southampton   | `no`       |

Two ways of giving the input:

| Way                         | Code idea                                                                                          | Result                                               |
| --------------------------- | -------------------------------------------------------------------------------------------------- | ---------------------------------------------------- |
| NumPy array                 | `np.array([...], dtype=object).reshape(1, 7)`                                                      | Works, but shows a `UserWarning` about feature names |
| DataFrame with column names | `pd.DataFrame([[...]], columns=['pclass', 'sex', 'age', 'sibsp', 'parch', 'fare', 'embark_town'])` | Works with no warning                                |

Why the warning appears: the pipeline was trained on a DataFrame, so it remembers the column names. A plain array has no names, so scikit-learn warns. The prediction itself is still made. Passing a DataFrame with the same column names removes the warning.

Notes:

- `reshape(1, 7)` makes a table with 1 row and 7 columns, because the pipeline expects a 2D input.
- `dtype=object` is needed because the row mixes numbers and text.
- No retraining is needed. The loaded pipeline already contains all learned values.

---

## Further Reading

Documentation

- [scikit-learn: Pipelines and composite estimators](https://scikit-learn.org/stable/modules/compose.html): how to chain steps, access them by name, use `make_pipeline`, and tune all steps together.
- [GFG Machine Learning Pipeline](https://www.geeksforgeeks.org/blogs/machine-learning-pipeline/) : A machine learning pipeline is a step-by-step process that automates data preparation, model training and deployment. 