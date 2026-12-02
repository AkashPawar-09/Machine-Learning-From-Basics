# 02 - Supervised and Unsupervised Learning

## Table of Contents

1. [Supervised Learning](#1-supervised-learning)
2. [Unsupervised Learning](#2-unsupervised-learning)
3. [Which one to use](#3-which-one-to-use)
4. [Difference between Supervised and Unsupervised Learning](#4-difference-between-supervised-and-unsupervised-learning)
5. [Summary](#summary)
6. [Further Reading](#further-reading)

---

```mermaid
flowchart LR
    ML["Machine Learning"] --> S["Supervised Learning"]
    ML --> U["Unsupervised Learning"]
    S --> C["Classification"]
    S --> R["Regression"]
    C --> C1["Binary"]
    C --> C2["Multiclass"]
    C --> C3["Multilabel"]
    R --> R1["Simple linear"]
    R --> R2["Multiple linear"]
    R --> R3["Polynomial"]
    R --> R4["Regularized: Ridge, Lasso"]
    R --> R5["Tree-based"]
    R --> R6["Neural network"]
    U --> CL["Clustering"]
    U --> AS["Association"]
    U --> DR["Dimensionality reduction"]
    U --> AD["Anomaly detection"]
    CL --> CL1["Partitioning: K-Means"]
    CL --> CL2["Hierarchical"]
    CL --> CL3["Density-based: DBSCAN"]
    CL --> CL4["Model-based: Gaussian Mixture"]
    AS --> AS1["Apriori"]
    AS --> AS2["FP-Growth"]
    AS --> AS3["Eclat"]
    DR --> DR1["PCA"]
    DR --> DR2["t-SNE"]
    DR --> DR3["UMAP"]
    DR --> DR4["Autoencoders"]
    AD --> AD1["Isolation Forest"]
    AD --> AD2["One-Class SVM"]
    AD --> AD3["Local Outlier Factor"]
```

---

## 1. Supervised Learning

### Definition

Supervised learning is a type of machine learning where the model is trained on labelled data. Every training example has an input (features, `X`) and the correct output (label or target, `y`). The model learns a mapping from `X` to `y`, then predicts `y` for new, unseen inputs.

**Analogy:** a student learning with a teacher who gives questions together with correct answers. After enough practice, the student can answer new questions.

### Important points

- Needs labelled data, and labelling usually costs time and money.
- Has a clear goal: predict a known target.
- Performance is easy to measure by comparing predictions with true labels (accuracy, precision, recall, F1, MSE, RMSE, R2).
- Training minimises an error (loss) between predicted and actual output.
- Needs a train/test split to check that the model generalizes.
- Main risks: overfitting, poor quality or wrongly labelled data, and class imbalance.

### How it works

```mermaid
flowchart TD
    A[("Labelled data (X, y)")] --> B["Split into train and test"]
    B --> C["Train the model on train set"]
    C --> D["Predict on test set"]
    D --> E{"Compare with true labels<br/>and measure error"}
    E -->|"poor"| C
    E -->|"good"| F(["Deploy: predict y for new X"])
```

### Types

```mermaid
flowchart LR
    S["Supervised Learning"] --> C["Classification: predict a category"]
    S --> R["Regression: predict a number"]
    C --> C1["Binary: 2 classes"]
    C --> C2["Multiclass: more than 2 classes"]
    C --> C3["Multilabel: many labels per item"]
    C --> CA1["Logistic Regression"]
    C --> CA2["k-NN"]
    C --> CA3["Naive Bayes"]
    C --> CA4["SVM"]
    C --> CA5["Decision Tree and Random Forest"]
    C --> CA6["Neural Network"]
    R --> R1["Simple linear"]
    R --> R2["Multiple linear"]
    R --> R3["Polynomial"]
    R --> R4["Regularized: Ridge, Lasso, Elastic Net"]
    R --> R5["Tree-based: Decision Tree, Random Forest"]
    R --> R6["Neural network"]
```

| Type           | Output           | Common algorithms                                                                                  |
|----------------|------------------|----------------------------------------------------------------------------------------------------|
| Classification | Discrete class   | Logistic Regression, k-NN, Naive Bayes, SVM, Decision Tree, Random Forest, Neural Network          |
| Regression     | Continuous value | Linear Regression, Polynomial Regression, Ridge, Lasso, Decision Tree Regressor, Random Forest Regressor |

### When to use

- You have labelled data, or can afford to label it.
- You know exactly what you want to predict (a category or a number).
- You need measurable accuracy to compare models.
- Past examples are a good guide to the future.

### Real-world uses

- Email spam filtering
- Face unlock and photo tagging
- Voice assistants
- Loan and credit approval
- Medical diagnosis from scans
- Price, weather, and demand prediction

### Advantages and limitations

| Advantages                                   | Limitations                                   |
|----------------------------------------------|-----------------------------------------------|
| High accuracy when enough good labels exist  | Labelling is expensive and slow               |
| Easy to evaluate and compare models          | Cannot find patterns it was not trained for   |
| Well understood, many mature algorithms      | Can overfit and inherit bias in labels        |

---

## 2. Unsupervised Learning

### Definition

Unsupervised learning is a type of machine learning where the model is trained on unlabelled data. There is no target column. The algorithm explores the data on its own to find hidden patterns, groups, or structure.

**Analogy:** a child is given a box of mixed fruits with no names and sorts them into piles by colour, size, and shape.

### Important points

- No labels needed, so data is cheap and plentiful.
- Goal is discovery and exploration, not prediction of a known target.
- Hard to evaluate because there is no single correct answer. Uses internal measures (silhouette score, inertia, explained variance) and human judgment.
- Results need interpretation: the algorithm finds groups, but a person decides what they mean.
- The number of groups (for example, `K` in K-Means) often has to be chosen by you.
- Features usually need scaling, because distance-based methods are sensitive to units.

### How it works

```mermaid
flowchart TD
    A[("Unlabelled data (X only)")] --> B["Choose algorithm and settings"]
    B --> C["Algorithm finds structure"]
    C --> D["Groups, rules, or compressed features"]
    D --> E(["Human interprets and uses the result"])
```

### Types

```mermaid
flowchart LR
    U["Unsupervised Learning"] --> C["Clustering: group similar items"]
    U --> A["Association: find items that occur together"]
    U --> D["Dimensionality reduction: fewer features, same information"]
    U --> N["Anomaly detection: find unusual items"]
    C --> C1["Partitioning: K-Means"]
    C --> C2["Hierarchical: Agglomerative, Divisive"]
    C --> C3["Density-based: DBSCAN"]
    C --> C4["Model-based: Gaussian Mixture"]
    A --> A1["Apriori"]
    A --> A2["FP-Growth"]
    A --> A3["Eclat"]
    D --> D1["Linear: PCA"]
    D --> D2["Non-linear: t-SNE, UMAP"]
    D --> D3["Neural: Autoencoders"]
    N --> N1["Isolation Forest"]
    N --> N2["One-Class SVM"]
    N --> N3["Local Outlier Factor"]
```

| Type                     | Goal                                               | Common algorithms                                      |
|--------------------------|----------------------------------------------------|--------------------------------------------------------|
| Clustering               | Group similar data points                          | K-Means, Hierarchical, DBSCAN, Gaussian Mixture        |
| Association              | Find rules about items occurring together          | Apriori, FP-Growth, Eclat                              |
| Dimensionality reduction | Reduce the number of features, keep key information| PCA, t-SNE, UMAP, Autoencoders                         |
| Anomaly detection        | Spot rare, unusual points                          | Isolation Forest, One-Class SVM, Local Outlier Factor  |

### When to use

- You have no labels, or labelling is too costly.
- You want to explore and understand the data first.
- You want to segment users, products, or documents into groups.
- You want to reduce features before training another model, or to visualise high-dimensional data.
- You want to detect outliers or unusual behaviour.

### Real-world uses

- Customer segmentation
- Grouping similar news stories
- "Frequently bought together" suggestions
- Recommendations of similar movies and songs
- Fraud and unusual-activity alerts
- Image compression
- Topic discovery in large sets of documents

### Advantages and limitations

| Advantages                                   | Limitations                                            |
|----------------------------------------------|--------------------------------------------------------|
| No labels needed                             | Results are harder to validate                         |
| Can discover patterns humans did not expect  | Number of clusters and settings often need guessing    |
| Useful preprocessing for supervised models   | Output may not be meaningful without domain knowledge  |
| Works well on large raw datasets             | Sensitive to scaling, noise, and outliers              |

---

## 3. Which one to use

```mermaid
flowchart TD
    Q1{"Do you have labelled data?"}
    Q1 -->|"Yes"| Q2{"What do you want to predict?"}
    Q1 -->|"No"| Q3{"What do you want to do<br/>with the data?"}

    Q2 -->|"A category"| CL(["Supervised: Classification"])
    Q2 -->|"A number"| RG(["Supervised: Regression"])

    Q3 -->|"Group similar items"| UC(["Unsupervised: Clustering"])
    Q3 -->|"Find items occurring together"| UA(["Unsupervised: Association"])
    Q3 -->|"Reduce features or visualise"| UD(["Unsupervised: Dimensionality reduction"])
    Q3 -->|"Find unusual items"| UN(["Unsupervised: Anomaly detection"])
```

**Rule of thumb:** if you have labels and a target to predict, use supervised learning. If you do not, or you want to explore, use unsupervised learning. With only a few labels, semi-supervised learning is the middle path.

---

## 4. Difference between Supervised and Unsupervised Learning

| Aspect                 | Supervised Learning                                                                | Unsupervised Learning                                                              |
|------------------------|------------------------------------------------------------------------------------|------------------------------------------------------------------------------------|
| Input data             | Labelled (`X` and `y`)                                                             | Unlabelled (`X` only)                                                              |
| Supervision            | Needs a "teacher" (the labels)                                                     | No teacher                                                                         |
| Main goal              | Predict a known output                                                             | Discover hidden structure                                                          |
| Output                 | A class or a number                                                                | Groups, rules, or reduced features                                                 |
| Main tasks             | Classification, Regression                                                         | Clustering, Association, Dimensionality reduction, Anomaly detection               |
| Typical algorithms     | Linear and Logistic Regression, k-NN, SVM, Decision Tree, Random Forest, Neural Networks | K-Means, Hierarchical Clustering, DBSCAN, PCA, Apriori, Isolation Forest     |
| Evaluation             | Direct and clear (accuracy, F1, MSE, R2)                                           | Indirect (silhouette score, inertia, explained variance) and subjective            |
| Data preparation cost  | High (labelling)                                                                   | Low (no labelling)                                                                 |
| Feedback               | Model is corrected using known answers                                             | No feedback on correctness                                                         |
| Accuracy of results    | Generally high and reliable                                                        | Generally lower and less certain                                                   |
| Complexity             | Simple to understand, training can be heavy                                        | Often more complex to interpret                                                    |
| Use when               | You know what to predict and have labels                                           | You want to explore or group data without labels                                   |
| Example                | Predict if an email is spam                                                        | Group customers into segments                                                      |

---

## Summary

| Point         | Supervised                         | Unsupervised                                                         |
|---------------|------------------------------------|----------------------------------------------------------------------|
| One-line idea | Learn from examples with answers   | Find patterns without answers                                        |
| Data          | Labelled                           | Unlabelled                                                           |
| Core tasks    | Classification, Regression         | Clustering, Association, Dimensionality reduction, Anomaly detection |
| Key risk      | Overfitting, costly labels         | Hard to validate, results need interpretation                        |

---

## Further Reading

Research papers (PDF)

- [A Tutorial on Principal Component Analysis](https://arxiv.org/pdf/1404.1100) (Shlens, 2014): beginner-friendly tutorial on PCA, a core unsupervised dimensionality reduction method. Related to section 2.

GeeksforGeeks pages

- [Supervised Machine Learning](https://www.geeksforgeeks.org/machine-learning/supervised-machine-learning/): section 1
- [Supervised and Unsupervised learning](https://www.geeksforgeeks.org/machine-learning/supervised-unsupervised-learning/): sections 1 and 2
- [Difference between Supervised and Unsupervised Learning](https://www.geeksforgeeks.org/machine-learning/difference-between-supervised-and-unsupervised-learning/): section 4
- [Real-Life Examples of Supervised Learning and Unsupervised Learning](https://www.geeksforgeeks.org/machine-learning/real-life-examples-of-supervised-learning-and-unsupervised-learning/): daily-life examples