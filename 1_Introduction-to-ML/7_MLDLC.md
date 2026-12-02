# 07 - MLDLC (Machine Learning Development Life Cycle)

## Table of Contents

- [What is MLDLC?](#what-is-mldlc)
1. [Framing the Problem](#1-framing-the-problem)
2. [Gathering Data](#2-gathering-data)
3. [Data Preprocessing](#3-data-preprocessing)
4. [Exploratory Data Analysis (EDA)](#4-exploratory-data-analysis-eda)
5. [Feature Engineering and Selection](#5-feature-engineering-and-selection)
6. [Model Training, Evaluation and Selection](#6-model-training-evaluation-and-selection)
7. [Model Testing](#7-model-testing)
8. [Model Deployment](#8-model-deployment)
9. [Monitoring, Maintenance and Optimization](#9-monitoring-maintenance-and-optimization)
- [MLDLC compared with SDLC](#mldlc-compared-with-sdlc)
- [MLDLC and CRISP-DM](#mldlc-and-crisp-dm)
- [Summary](#summary)
- [Further Reading](#further-reading)

---

## What is MLDLC?

The Machine Learning Development Life Cycle (MLDLC) is a structured, iterative process for taking a business problem to a working ML solution: define the problem, collect and prepare data, build and test a model, deploy it, and keep it healthy over time. It is the ML version of the Software Development Life Cycle (SDLC).

**Important points:**

- It is a cycle, not a straight line. Findings in a later step often send you back to an earlier step.
- Most of the effort goes into data work (gathering, cleaning, features), not into the algorithm.
- The work does not end at deployment. Deployed models need monitoring and retraining.
- Different sources group the steps differently. This chapter uses the common nine-step version.

```mermaid
flowchart TD
    A(["1. Framing the problem"]) --> B[("2. Gathering data")]
    B --> C["3. Data preprocessing"]
    C --> D["4. Exploratory data analysis"]
    D --> E["5. Feature engineering and selection"]
    E --> F["6. Model training, evaluation and selection"]
    F -->|"not good enough"| E
    F --> G{"7. Model testing"}
    G -->|"fails on unseen data"| F
    G --> H(["8. Model deployment"])
    H --> I["9. Monitoring, maintenance and optimization"]
    I -->|"drift or new data"| B
    I -->|"goal changed"| A
```

---

## 1. Framing the Problem

Turn a business need into a clear ML problem. A wrong framing wastes every later step.

```mermaid
flowchart LR
    P["Framing the problem"] --> P1["Business goal"]
    P --> P2["ML task type"]
    P --> P3["Success metrics"]
    P --> P4["Constraints"]
    P --> P5["Data availability"]
    P2 --> T1["Classification"]
    P2 --> T2["Regression"]
    P2 --> T3["Clustering"]
    P2 --> T4["Anomaly detection"]
    P2 --> T5["Recommendation"]
    P2 --> T6["Reinforcement learning"]
    P4 --> C1["Cost and time"]
    P4 --> C2["Speed of prediction"]
    P4 --> C3["Explainability"]
    P4 --> C4["Privacy and ethics"]
```

---

## 2. Gathering Data

Collect the data the model will learn from. Quality and quantity here set the ceiling for the whole project (see chapter 5).

```mermaid
flowchart TD
    D[("Data sources")] --> D1["Databases and data warehouses"]
    D --> D2["Files: CSV, Excel, JSON"]
    D --> D3["APIs"]
    D --> D4["Web scraping"]
    D --> D5["Sensors and IoT devices"]
    D --> D6["Surveys and forms"]
    D --> D7["Public datasets"]
    D --> D8["Purchased or partner data"]
```

Things to check: enough quantity, relevance to the problem, representativeness, label availability, legal and privacy limits, and collection cost.

**Output:** a raw dataset.

---

## 3. Data Preprocessing

Clean and prepare raw data so that algorithms can use it.

```mermaid
flowchart LR
    P["Data preprocessing"] --> A["Cleaning"]
    P --> B["Scaling"]
    P --> C["Encoding"]
    P --> D["Balancing"]
    P --> E["Splitting"]
    A --> A1["Remove duplicates"]
    A --> A2["Handle missing values"]
    A --> A3["Handle outliers"]
    A --> A4["Fix inconsistencies and formats"]
    B --> B1["Normalization (min-max)"]
    B --> B2["Standardization (z-score)"]
    C --> C1["Label encoding"]
    C --> C2["One-hot encoding"]
    C --> C3["Ordinal encoding"]
    D --> D1["Oversampling"]
    D --> D2["Undersampling"]
    D --> D3["Class weights"]
    E --> E1["Train set"]
    E --> E2["Validation set"]
    E --> E3["Test set"]
```

| Task           | Meaning                                                                                 |
|----------------|-----------------------------------------------------------------------------------------|
| Missing values | Drop the rows or columns, or fill them (mean, median, mode, or a model-based estimate)  |
| Outliers       | Find extreme values, then fix, cap, or remove them                                      |
| Scaling        | Bring features to a similar range, which matters for distance-based and gradient-based algorithms |
| Encoding       | Convert text categories into numbers                                                    |
| Balancing      | Fix a large difference in the number of examples per class                              |
| Splitting      | Keep unseen data aside so that evaluation is honest                                     |

**Output:** a clean dataset, split into train, validation, and test sets.

---

## 4. Exploratory Data Analysis (EDA)

Study the data to understand it before modelling. EDA reveals patterns, problems, and ideas for features.

```mermaid
flowchart LR
    E["Exploratory data analysis"] --> U["Univariate analysis"]
    E --> B["Bivariate analysis"]
    E --> M["Multivariate analysis"]
    E --> Q["Data quality checks"]
    U --> U1["Summary statistics"]
    U --> U2["Histograms and box plots"]
    B --> B1["Scatter plots"]
    B --> B2["Correlation with the target"]
    M --> M1["Correlation heatmap"]
    M --> M2["Pair plots"]
    Q --> Q1["Missing value patterns"]
    Q --> Q2["Outliers"]
    Q --> Q3["Class balance"]
    Q --> Q4["Data leakage"]
```

**Data leakage** means information from the target or from the future sneaks into the features, which makes results look better than they are in real use.

**Output:** insights about the data and a list of feature ideas.

---

## 5. Feature Engineering and Selection

Create better inputs for the model and drop the useless ones.

```mermaid
flowchart LR
    F["Feature engineering and selection"] --> C["Feature construction"]
    F --> T["Feature transformation"]
    F --> X["Feature extraction"]
    F --> S["Feature selection"]
    C --> C1["New features from existing ones"]
    C --> C2["Date and time parts"]
    T --> T1["Log and power transforms"]
    T --> T2["Binning"]
    T --> T3["Polynomial features"]
    X --> X1["PCA and other dimensionality reduction"]
    X --> X2["Text vectorization"]
    S --> S1["Filter methods"]
    S --> S2["Wrapper methods"]
    S --> S3["Embedded methods"]
```

Good features often improve results more than a more complex algorithm. Removing irrelevant features also cuts training time and reduces overfitting (chapter 5).

**Output:** the final feature set.

---

## 6. Model Training, Evaluation and Selection

Train candidate models, measure them on validation data, and pick the best.

```mermaid
flowchart TD
    A["Choose candidate algorithms for the task"] --> B["Train on the training set"]
    B --> C["Evaluate on the validation set"]
    C --> D["Tune hyperparameters"]
    D --> E["Compare models"]
    E --> F{"Good enough?"}
    F -->|"No"| G["Better features, more data, or another algorithm"]
    G --> A
    F -->|"Yes"| H(["Select the best model"])
```

Candidate algorithms by problem type:

```mermaid
flowchart LR
    M["Model choice"] --> S["Supervised"]
    M --> U["Unsupervised"]
    M --> R["Reinforcement"]
    S --> S1["Classification: Logistic Regression, k-NN, SVM, Decision Tree, Random Forest, Neural Network"]
    S --> S2["Regression: Linear, Polynomial, Ridge, Lasso, Tree-based, Neural Network"]
    U --> U1["Clustering: K-Means, Hierarchical, DBSCAN"]
    U --> U2["Dimensionality reduction: PCA, t-SNE"]
    U --> U3["Anomaly detection: Isolation Forest"]
    R --> R1["Q-learning, Policy gradient methods"]
```

Evaluation metrics:

| Task           | Common metrics                                                        |
|----------------|-----------------------------------------------------------------------|
| Classification | Accuracy, precision, recall, F1 score, ROC-AUC, confusion matrix      |
| Regression     | MAE, MSE, RMSE, R2                                                    |
| Clustering     | Silhouette score, inertia                                             |

Hyperparameter tuning methods: grid search, random search, and Bayesian optimization. Use cross-validation to get a reliable score, and watch for overfitting and underfitting (chapter 5).

**Output:** the selected, tuned model.

---

## 7. Model Testing

Check the selected model once on the held-out test set, which it has never seen. This gives the honest estimate of real-world performance.

| Check                                          | Purpose                                              |
|------------------------------------------------|------------------------------------------------------|
| Test set performance                           | Confirms the model generalizes                       |
| Comparison with the success metrics from step 1| Confirms the model is good enough for the business   |
| Robustness and edge cases                      | Confirms the model handles unusual inputs            |
| Fairness and bias checks                       | Confirms results are fair across groups              |
| Speed and resource use                         | Confirms it meets latency and cost limits            |

Do not tune the model on the test set. If you do, the test result becomes too optimistic and you need new unseen data.

**Output:** a test report and a go or no-go decision.

---

## 8. Model Deployment

Make the model available to real users and systems (see chapter 5, section 8 for integration practices).

```mermaid
flowchart LR
    D["Deployment"] --> M["Deployment modes"]
    D --> P["Practices"]
    M --> M1["Batch: predictions on a schedule"]
    M --> M2["Real-time: web service or API"]
    M --> M3["Edge: on the device"]
    M --> M4["Embedded inside an application"]
    P --> P1["Package the model with its dependencies"]
    P --> P2["Containerization"]
    P --> P3["Model versioning"]
    P --> P4["CI/CD pipeline"]
    P --> P5["Gradual rollout and A/B testing"]
```

**Output:** a running model service or application.

---

## 9. Monitoring, Maintenance and Optimization

A deployed model slowly gets worse as the world changes. This step keeps it useful.

```mermaid
flowchart LR
    O["Monitoring and maintenance"] --> W["What to watch"]
    O --> A["What to do"]
    W --> W1["Prediction quality"]
    W --> W2["Data drift"]
    W --> W3["Concept drift"]
    W --> W4["Latency and errors"]
    W --> W5["Cost"]
    A --> A1["Retrain on new data"]
    A --> A2["Online learning updates"]
    A --> A3["Tune and optimize the model"]
    A --> A4["Collect user feedback"]
    A --> A5["Roll back to an earlier version"]
```

| Term          | Meaning                                                                     |
|---------------|-----------------------------------------------------------------------------|
| Data drift    | The input data changes compared with training data                          |
| Concept drift | The relationship between inputs and target changes                          |
| Retraining    | Rebuild the model on fresh data, on a schedule or when drift is detected    |

See chapter 3 for batch retraining versus online learning.

**Output:** a model that stays accurate, plus a record of its performance.

---

## MLDLC compared with SDLC

#### SDLC (Software Development Life Cycle)

| Aspect             | Traditional software (SDLC) | Machine learning (MLDLC)                 |
|--------------------|-----------------------------|------------------------------------------|
| Logic              | Written by developers as rules | Learned from data                     |
| Main input         | Requirements and code       | Data and code                            |
| Quality depends on | Code correctness            | Data quality, model, and code            |
| Testing            | Fixed expected outputs      | Statistical performance on unseen data   |
| Behaviour over time| Stays the same until changed| Can degrade as data changes              |
| After release      | Bug fixes and features      | Monitoring, retraining, and data updates |
| Result             | Deterministic               | Probabilistic                            |

---

## MLDLC and CRISP-DM

#### CRISP-DM (Cross-Industry Standard Process for Data Mining)

CRISP-DM is an older standard process for data mining with six phases. The two line up closely:

| CRISP-DM phase         | MLDLC step                                              |
|------------------------|---------------------------------------------------------|
| Business understanding | 1. Framing the problem                                  |
| Data understanding     | 2. Gathering data, 4. EDA                               |
| Data preparation       | 3. Data preprocessing, 5. Feature engineering and selection |
| Modeling               | 6. Model training, evaluation and selection             |
| Evaluation             | 7. Model testing                                        |
| Deployment             | 8. Model deployment, 9. Monitoring and optimization     |

MLDLC is the process view of ML projects. MLOps is the set of practices and tools that automate it, especially deployment, monitoring, and retraining.

---

## Summary

| Step                                       | Goal                                   | Output                    |
|--------------------------------------------|----------------------------------------|---------------------------|
| 1. Framing the problem                     | Define the problem, metrics, and limits| Problem statement and plan|
| 2. Gathering data                          | Collect relevant data                  | Raw dataset               |
| 3. Data preprocessing                      | Clean and prepare the data             | Clean, split dataset      |
| 4. EDA                                     | Understand the data                    | Insights and feature ideas|
| 5. Feature engineering and selection       | Build the best inputs                  | Final feature set         |
| 6. Model training, evaluation and selection| Train, compare, and tune models        | Best model                |
| 7. Model testing                           | Check generalization on unseen data    | Test report               |
| 8. Model deployment                        | Release the model to users             | Live model service        |
| 9. Monitoring and optimization             | Keep the model accurate over time      | Maintained model          |

---

## Further Reading

Research papers (PDF)

- [Machine Learning Operations (MLOps): Overview, Definition, and Architecture](https://arxiv.org/pdf/2205.02302) (Kreuzberger, Kuhl, Hirschl): explains how deployment, monitoring, and retraining are automated. Related to steps 8 and 9.

GeeksforGeeks page

- [Machine Learning Lifecycle](https://www.geeksforgeeks.org/machine-learning/machine-learning-lifecycle/)