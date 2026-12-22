# 4 - Ordinal and Label Encoding

## Table of Contents

1. [What is Encoding?](#1-what-is-encoding)
2. [Types of Data: Ordinal vs Nominal](#2-types-of-data-ordinal-vs-nominal)
3. [Types of Encoding](#3-types-of-encoding)
4. [Ordinal Encoding](#4-ordinal-encoding)
5. [Label Encoding](#5-label-encoding)
6. [One-Hot Encoding (Short Note)](#6-one-hot-encoding-short-note)
7. [Ordinal vs Label Encoding](#7-ordinal-vs-label-encoding)
8. [Which Encoding to Use](#8-which-encoding-to-use)
9. [Summary](#summary)
10. [Further Reading](#further-reading)

---

## # What is Encoding?

Machine learning models work with **numbers**. But many real columns hold words: city, education level, T-shirt size, yes or no. These are called **categorical columns** (their values are categories).

**Encoding** means converting the categories of a column into numbers, so that the model can use them.

How to encode correctly depends on one question: **do the categories have a natural order or not?** That is why we first look at the two types of categorical data.

---

## # Types of Data: Ordinal vs Nominal

Categorical data has two types.

| Aspect                                     | Nominal data                            | Ordinal data                                        |
| ------------------------------------------ | --------------------------------------- | --------------------------------------------------- |
| Meaning                                    | Categories with **no order**            | Categories with a **meaningful order or rank**      |
| Can you rank the categories?               | No                                      | Yes                                                 |
| "Greater than" or "less than" makes sense? | No                                      | Yes                                                 |
| Gap between categories                     | Not defined                             | Order is known, but the exact gap is not measurable |
| Everyday examples                          | City, colour, blood group, payment mode | Education level, T-shirt size, customer rating      |
| Usual encoding                             | One-hot encoding (see the next note)    | Ordinal encoding                                    |

**Nominal examples (no order):**

| Column       | Categories          | Why there is no order             |
| ------------ | ------------------- | --------------------------------- |
| City         | Delhi, Mumbai, Pune | No city is "greater" than another |
| Blood group  | A, B, AB, O         | Only names, no ranking            |
| Payment mode | Cash, UPI, Card     | Different options, not levels     |
| Pet type     | Dog, Cat, Bird      | Different kinds, not ranked       |

**Ordinal examples (clear order):**

| Column          | Categories in order                 | Why there is an order                      |
| --------------- | ----------------------------------- | ------------------------------------------ |
| Education level | School, Graduate, Postgraduate, PhD | Each level is higher than the previous one |
| T-shirt size    | S, M, L, XL                         | Sizes increase                             |
| Customer rating | Poor, Average, Good, Excellent      | Quality increases                          |
| Airline class   | Economy, Business, First            | Service level increases                    |
| Pain level      | Mild, Moderate, Severe              | Intensity increases                        |

---

## @ Types of Encoding

| Encoding         | What it does                                                           | Data it suits           | Why it is used                                        | Short use cases                         |
| ---------------- | ---------------------------------------------------------------------- | ----------------------- | ----------------------------------------------------- | --------------------------------------- |
| Ordinal encoding | Replaces each category with a number that **follows the order**        | Ordinal input columns   | Keeps the order information inside one column         | Education level, size, rating, severity |
| Label encoding   | Replaces each category with a number, with **no meaning in the order** | The target column (`y`) | Turns class names into numbers that algorithms accept | Spam or not spam, species, disease type |
| One-hot encoding | Makes a separate yes or no column for each category                    | Nominal input columns   | Avoids creating a false order between categories      | City, colour, payment mode              |

```mermaid
flowchart TD
    A["Categorical column"] --> B{"Is it the target column?"}
    B -->|"Yes"| C(["Label encoding"])
    B -->|"No: an input column"| D{"Do the categories have a natural order?"}
    D -->|"Yes: ordinal data"| E(["Ordinal encoding"])
    D -->|"No: nominal data"| F(["One-hot encoding"])
```

---

## 1. Ordinal Encoding

**Definition:** ordinal encoding replaces each category of an ordinal column with an integer, and the integers follow the real order of the categories.

Example: education level.

| Category     | Encoded number |
| ------------ | -------------- |
| School       | `0`            |
| Graduate     | `1`            |
| Postgraduate | `2`            |
| PhD          | `3`            |

Now a bigger number really means a higher level, so the model can use this information.

**Why it is used:**

- It keeps the order of the categories, which is useful information.
- It uses only one column, so the data does not become wider.
- It is simple and fast.

**When to use:**

- The column is ordinal: there is a clear ranking.
- The column is an input feature (part of `X`).
- Models where the size of the number matters, such as linear and logistic regression, KNN, SVM, and neural networks, and it also works with tree-based models.

**Important points:**

- **You must decide the order.** If no order is given, tools usually sort the categories alphabetically (Graduate, PhD, Postgraduate, School), which is wrong here. Always specify the correct order.
- Starting from `0` or from `1` makes no difference. Only the order of the numbers matters.
- The numbers treat each step as equal (a gap of `1`). In reality, the step from School to Graduate may not equal the step from Postgraduate to PhD. This is usually acceptable.
- Categories that were not seen in the training data can cause problems later, so the list of categories should be complete.

**Use cases:**

| Use case                                  | Ordinal column                          |
| ----------------------------------------- | --------------------------------------- |
| Predicting salary                         | Education level, job level              |
| Predicting customer satisfaction or churn | Feedback rating (Poor to Excellent)     |
| Predicting delivery or return rate        | T-shirt size                            |
| Predicting patient risk                   | Pain level or severity (Mild to Severe) |
| Predicting ticket price                   | Airline class                           |

---

## 2. Label Encoding

**Definition:** label encoding replaces each category with a unique integer from `0` to `n - 1` (where `n` is the number of categories). The numbers are given automatically, usually in alphabetical order, and they have **no real meaning**.

Example: a target column with pet types.

| Category | Encoded number |
| -------- | -------------- |
| Bird     | `0`            |
| Cat      | `1`            |
| Dog      | `2`            |

The numbers only act as names. Dog (`2`) is not "greater" than Cat (`1`).

**Why it is used:**

- Algorithms need numeric targets, not words.
- Each class gets its own number, and the numbers can be converted back to the class names when you read the predictions.
- It is simple and keeps a single column.

**When to use:**

- The **target column** (`y`) of a classification problem: the labels to predict.
- Binary columns such as yes or no.
- Sometimes for input columns with tree-based models, which are less affected by the made-up order.

**Important points:**

- Label encoding is designed for the target column. It works on one column at a time.
- If it is used on a **nominal input column** with a linear or distance-based model, the model may think that a bigger number means "more" (for example, Pune `2` is greater than Delhi `0`). This false order can hurt the results.
- For nominal input columns, one-hot encoding is the safer choice. Some tutorials still use label encoding on features, but it is only appropriate in special cases such as tree-based models.
- The order of the numbers is arbitrary, so never read meaning into them.

**Use cases:**

| Use case                    | Column to label encode        |
| --------------------------- | ----------------------------- |
| Email filter                | Spam or not spam              |
| Plant or animal recognition | Species name                  |
| Medical diagnosis           | Disease type                  |
| Predicting customer churn   | Churn: yes or no              |
| Classifying news articles   | Topic (sports, politics, ...) |

---

## 6. One-Hot Encoding (Short Note)

One-hot encoding is used for **nominal** input columns. It avoids giving a false order to categories that have none, and it is the usual choice when you must not say "one city is greater than another".

| When to use                                             | Why                               | Short use cases            |
| ------------------------------------------------------- | --------------------------------- | -------------------------- |
| Nominal input columns with a small number of categories | No false order between categories | City, colour, payment mode |

How it works and its issues are covered in the next note.

---

## 7. Ordinal vs Label Encoding

Both turn categories into integers, which is why they look alike. The difference is **where they are used and whether the order has a meaning**.

| Aspect                       | Ordinal encoding                     | Label encoding                                   |
| ---------------------------- | ------------------------------------ | ------------------------------------------------ |
| Applied to                   | Input columns (`X`)                  | The target column (`y`)                          |
| Data type                    | Ordinal data                         | Class names with no order                        |
| Who decides the numbers      | **You**, by giving the correct order | Automatic, usually alphabetical                  |
| Do the numbers have meaning? | Yes, bigger means a higher level     | No, they are only names                          |
| Columns handled at once      | One or many columns                  | One column                                       |
| Example                      | School to PhD as `0` to `3`          | Bird, Cat, Dog as `0`, `1`, `2`                  |
| sklearn name                 | `OrdinalEncoder`                     | `LabelEncoder`                                   |
| Main risk                    | Giving a wrong order                 | Creating a false order if used on nominal inputs |

---

## 8. Which Encoding to Use

| Situation                                   | Encoding                            |
| ------------------------------------------- | ----------------------------------- |
| Target column of a classification problem   | Label encoding                      |
| Input column with a natural order           | Ordinal encoding                    |
| Input column with no order (few categories) | One-hot encoding                    |
| Two-category column (yes or no)             | Simple `0` and `1` (label encoding) |

Rule of thumb:

- **Order exists and it is an input?** Ordinal encoding.
- **It is the label you want to predict?** Label encoding.
- **No order and it is an input?** One-hot encoding.

---

## Further Reading

GeeksforGeeks pages


- [Feature Encoding Techniques in Machine Learning](https://www.geeksforgeeks.org/machine-learning/feature-encoding-techniques-machine-learning/): binary, ordinal, and nominal data with the encodings used for each.

Web article

- [Ordinal and Label Encoding in Machine Learning](https://c-sharpcorner.com/article/ordinal-label-encoding-in-machine-learning): explains nominal and ordinal data, and uses ordinal encoding for input columns and label encoding for the target.