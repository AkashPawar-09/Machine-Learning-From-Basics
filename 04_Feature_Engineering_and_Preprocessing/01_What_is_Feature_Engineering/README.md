# 01 - What is Feature Engineering?

## Table of Contents

1. [What is Feature Engineering?](#1-what-is-feature-engineering)
2. [The Four Parts at a Glance](#2-the-four-parts-at-a-glance)
3. [Feature Transformation](#3-feature-transformation)
4. [Feature Construction](#4-feature-construction)
5. [Feature Selection](#5-feature-selection)
6. [Feature Extraction](#6-feature-extraction)
7. [Construction vs Selection vs Extraction](#7-construction-vs-selection-vs-extraction)
8. [Summary](#summary)
9. [Further Reading](#further-reading)

---

## 1. What is Feature Engineering?

A **feature** is one input column the model learns from, such as age, price, or city. The **target** is the column we want to predict.

**Feature engineering** is the process of preparing, creating, and choosing the right features, using knowledge of the problem (**domain knowledge**), so that the model can learn better. It sits between cleaning the data and training the model.

Why it matters:

- Models understand only numbers, so text and categories must be converted.
- Models cannot handle missing values and are affected by very large values and different scales.
- Better features usually improve a model more than switching to a fancier algorithm.
- Fewer, better features make training faster and reduce overfitting.

Real-world idea: to predict a house price, raw columns like `year_built` and `city` are not ideal. A better feature is `age_of_house = current_year - year_built`, and `city` must be converted to numbers.

```mermaid
flowchart TD
    A[("Raw data")] --> B["Feature engineering"]
    B --> C["Train the model"]
    C --> D["Evaluate"]
    D --> E{"Good enough?"}
    E -->|"No: improve the features"| B
    E -->|"Yes"| F(["Deploy the model"])
```

Note: this note is an overview. Each topic is covered in detail in later notes.

---

## 2. The Four Parts at a Glance

```mermaid
flowchart TD
    A["Feature Engineering"] --> B["1. Feature Transformation"]
    A --> C["2. Feature Construction"]
    A --> D["3. Feature Selection"]
    A --> E["4. Feature Extraction"]
    B --> B1["1.1 Missing Value Imputation"]
    B --> B2["1.2 Handling Categorical Features"]
    B --> B3["1.3 Outlier Detection"]
    B --> B4["1.4 Feature Scaling"]
```

| Part                   | Main idea                                              | Everyday example                                 |
| ---------------------- | ------------------------------------------------------ | ------------------------------------------------ |
| Feature Transformation | Clean and convert existing features into a usable form | Filling a blank cell, converting text to numbers |
| Feature Construction   | Create new features from existing ones                 | Height and weight give BMI                       |
| Feature Selection      | Keep only the useful features                          | Dropping the roll number when predicting marks   |
| Feature Extraction     | Combine many features into fewer new ones              | 784 pixels of an image compressed to 50 numbers  |

---

## 3. Feature Transformation

Changing the existing columns into a form the model can use. It has four steps.

### 3.1 Missing Value Imputation

**Term:** a **missing value** is an empty cell. **Imputation** means filling it with a sensible value.

Example: a fitness band records daily steps, but the battery died on Wednesday.

| Day | Steps   |
| --- | ------- |
| Mon | 8000    |
| Tue | 7500    |
| Wed | missing |
| Thu | 9000    |

| Method                  | Wednesday gets                       | When to use                           |
| ----------------------- | ------------------------------------ | ------------------------------------- |
| Mean                    | `(8000 + 7500 + 9000) / 3 = 8166.67` | Numbers without big outliers          |
| Median                  | `8000` (middle value)                | Numbers with outliers                 |
| Mode                    | Most frequent value                  | Categories, like the most common city |
| Forward fill            | `7500` (previous day)                | Time series data                      |
| Constant                | `0` or `-1`                          | When "missing" has its own meaning    |
| Model-based (KNN, MICE) | Predicted from other columns         | More accurate, but more complex       |

Other options: drop the rows (only if very few are missing), and add a **missing indicator** column that records which values were missing.

### 3.2 Handling Categorical Features

**Term:** a **categorical feature** holds labels, not numbers. **Encoding** converts labels to numbers.

- **Ordinal:** the categories have a natural order (small, medium, large).
- **Nominal:** the categories have no order (red, blue, green).

Example: a T-shirt shop has `size` and `colour`.

| Size | Ordinal encoding |
| ---- | ---------------- |
| S    | 1                |
| M    | 2                |
| L    | 3                |
| XL   | 4                |

| Colour | is_Red | is_Blue | is_Green |
| ------ | ------ | ------- | -------- |
| Red    | 1      | 0       | 0        |
| Blue   | 0      | 1       | 0        |
| Green  | 0      | 0       | 1        |

The second table is **one-hot encoding**: one new column per category, with `1` for the matching one.

```mermaid
flowchart TD
    A{"Do the categories have an order?"} -->|"Yes: S, M, L"| B(["Ordinal (label) encoding"])
    A -->|"No: Red, Blue, Green"| C(["One-hot encoding"])
```

Why not number the colours 1, 2, 3? The model would think Green (3) is "bigger" than Blue (2), which has no meaning.

### 3.3 Outlier Detection

**Term:** an **outlier** is a value far away from the rest. It can be a mistake or a real extreme case.

Example: monthly electricity bills of homes in a street (in rupees): `1100, 1200, 1300, 1350, 1500, 25000`. The last one is probably a shop or a meter error.

| Method     | Idea                                                                   |
| ---------- | ---------------------------------------------------------------------- |
| Boxplot    | Draw the data and look for dots far from the box                       |
| Z-score    | Flag values more than about 3 standard deviations from the mean        |
| IQR rule   | Flag values outside `Q1 - 1.5 x IQR` and `Q3 + 1.5 x IQR`              |
| Percentile | Flag the extreme top and bottom values, such as below 1% and above 99% |

IQR rule for the bills: `Q1 = 1225`, `Q3 = 1462.5`, `IQR = 237.5`, so the upper limit is `1462.5 + 1.5 x 237.5 = 1818.75`. The bill `25000` is far above it, so it is an outlier.

```mermaid
flowchart TD
    A{"Is the extreme value real?"} -->|"No: a data entry error"| B(["Fix it or remove it"])
    A -->|"Yes: a real case"| C{"Does it hurt the model?"}
    C -->|"Yes"| D(["Cap it, transform it, or use a robust model"])
    C -->|"No"| E(["Keep it"])
```

### 3.4 Feature Scaling

**Term:** **scaling** puts numerical features on a similar range so that one column does not dominate another just because its numbers are bigger.

Example: used cars have `km_driven` (10,000 to 110,000) and `owners` (1 to 3). Without scaling, a model that uses distances would care almost only about `km_driven`.

| Method                    | Formula                   | Result for `km_driven` = 10,000 / 60,000 / 110,000 |
| ------------------------- | ------------------------- | -------------------------------------------------- |
| Normalization (min-max)   | `(x - min) / (max - min)` | `0`, `0.5`, `1`                                    |
| Standardization (z-score) | `(x - mean) / std`        | about `-1.22`, `0`, `1.22`                         |

- Normalization squeezes values into `0` to `1`. Standardization gives mean `0` and standard deviation `1`.
- Scaling is needed for distance and gradient based models: KNN, SVM, K-Means, linear and logistic regression, neural networks, and PCA.
- Tree-based models (decision tree, random forest, XGBoost) do not need scaling.

---

## 4. Feature Construction

**Term:** also called feature creation. We build **new features** from the existing ones, using common sense about the problem.

Example 1 (health): from `weight` and `height` we build BMI. For `70 kg` and `1.75 m`: `BMI = weight / height^2 = 70 / 3.0625 = 22.86`.

Example 2 (online shopping): an order timestamp `2025-03-15 20:30` can be split into useful parts.

| New feature  | Value    |
| ------------ | -------- |
| `hour`       | `20`     |
| `weekday`    | Saturday |
| `is_weekend` | `1`      |

Example 3 (age groups): binning turns a number into a group: `8` becomes Child, `25` becomes Adult, `70` becomes Senior.

| Technique               | Idea                             | Example                          |
| ----------------------- | -------------------------------- | -------------------------------- |
| Arithmetic (ratio, sum) | Combine columns with maths       | `price_per_sqft = price / area`  |
| Date and time parts     | Split a date into pieces         | Day, month, weekday, hour        |
| Binning                 | Turn numbers into groups         | Age to age group                 |
| Splitting text          | Break one text column into parts | Full name to first and last name |
| Interaction             | Multiply or combine two features | `length x width` as area         |

Note: good construction needs domain knowledge. More features are not always better, because useless ones add noise.

---

## 5. Feature Selection

**Term:** choosing the **most useful subset** of the existing features and dropping the rest. The remaining columns stay unchanged.

Example: predicting a student's exam score from `study_hours`, `attendance`, `previous_score`, `roll_number`, and `favourite_colour`. The roll number and favourite colour have nothing to do with marks, so we drop them.

Types of unwanted features:

- **Irrelevant:** no link to the target (roll number).
- **Redundant:** repeats another column (height in cm and height in inches).
- **Noisy:** mostly random values.

| Method   | How it works                                        | Examples                                     | Speed  |
| -------- | --------------------------------------------------- | -------------------------------------------- | ------ |
| Filter   | Score each feature with statistics, before training | Correlation, chi-square, variance threshold  | Fast   |
| Wrapper  | Train the model on different feature subsets        | Forward selection, backward elimination, RFE | Slow   |
| Embedded | Selection happens while the model trains            | Lasso, tree feature importance               | Medium |

Benefits: faster training, less overfitting, and a simpler model that is easier to explain.

---

## 6. Feature Extraction

**Term:** we **create fewer new features by combining the original ones**. The old columns are replaced, not kept. This is mainly used to reduce a very large number of features (dimensionality reduction) or to turn raw data into numbers.

Example 1 (images): a small `28 x 28` photo of a digit has `784` pixel columns. A method like PCA can compress these into about `50` new numbers that still keep most of the information.

Example 2 (text): customer reviews like "great phone, fast delivery" are text. They are converted into numbers with word counts, TF-IDF, or word embeddings, so the model can use them.

| Technique          | Used for                                         |
| ------------------ | ------------------------------------------------ |
| PCA                | Compress many numerical columns into few         |
| LDA                | Compress while keeping the classes separable     |
| t-SNE              | Squeeze data into 2 or 3 dimensions for plotting |
| Autoencoders       | Neural network that learns a compact form        |
| TF-IDF, embeddings | Turn text into numbers                           |

Note: the new features are mixtures of the old ones, so they are harder to interpret.

---

## 7. Construction vs Selection vs Extraction

These three are often confused.

| Aspect             | Feature Construction           | Feature Selection               | Feature Extraction                        |
| ------------------ | ------------------------------ | ------------------------------- | ----------------------------------------- |
| Idea               | Add new features               | Keep the best existing features | Replace many features with fewer new ones |
| Number of columns  | Increases                      | Decreases                       | Decreases                                 |
| Original columns   | Kept                           | Kept (a subset)                 | Replaced                                  |
| Values             | New columns made from old ones | Unchanged                       | New combined values                       |
| Easy to interpret? | Yes                            | Yes                             | Usually not                               |
| Example            | Height and weight give BMI     | Drop roll number                | 784 pixels to 50 PCA components           |

---

## Further Reading

Research paper (PDF)

- [A Few Useful Things to Know about Machine Learning](https://courses.cs.duke.edu/spring20/compsci527/papers/Domingos.pdf) (Pedro Domingos, 2012): short and easy. It explains why feature engineering is often the most important part of a project.

Web articles

- [What is feature engineering?](https://www.ibm.com/think/topics/feature-engineering) (IBM): overview of techniques.
- [A Beginner's Guide to Feature Engineering](https://analyticsvidhya.com/blog/2021/10/a-beginners-guide-to-feature-engineering-everything-you-need-to-know) (Analytics Vidhya): the main techniques step by step.