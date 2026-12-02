# 05 - Major Challenges in Machine Learning

## Table of Contents

- [Part A: Data challenges](#part-a-data-challenges)
  1. [Data Collection](#1-data-collection)
  2. [Insufficient Data / Labelled Data](#2-insufficient-data--labelled-data)
  3. [Non-Representative Data](#3-non-representative-data)
  4. [Poor-Quality Data](#4-poor-quality-data)
  5. [Irrelevant Features](#5-irrelevant-features)
- [Part B: Model challenges](#part-b-model-challenges)
  6. [Overfitting](#6-overfitting)
  7. [Underfitting](#7-underfitting)
- [Part C: Deployment and cost challenges](#part-c-deployment-and-cost-challenges)
  8. [Software Integration](#8-software-integration)
  9. [Offline Learning / Deployment](#9-offline-learning--deployment)
  10. [Cost Involved](#10-cost-involved)
- [Summary](#summary)
- [Further Reading](#further-reading)

---

Building a good ML system is not only about picking an algorithm. Problems usually come from the data, from the model, or from deployment and cost. This chapter covers ten challenges, each with its causes and practical solutions.

```mermaid
flowchart LR
    ML["Major challenges in ML"] --> D["Data challenges"]
    ML --> M["Model challenges"]
    ML --> P["Deployment and cost challenges"]

    D --> D1["1. Data collection"]
    D --> D2["2. Insufficient data and labels"]
    D --> D3["3. Non-representative data"]
    D --> D4["4. Poor-quality data"]
    D --> D5["5. Irrelevant features"]

    D1 --> D1a["API"]
    D1 --> D1b["Web scraping"]
    D3 --> D3a["Sampling noise"]
    D3 --> D3b["Sampling bias"]
    D5 --> D5a["Filter methods"]
    D5 --> D5b["Wrapper methods"]
    D5 --> D5c["Embedded methods"]

    M --> M1["6. Overfitting"]
    M --> M2["7. Underfitting"]

    P --> P1["8. Software integration"]
    P --> P2["9. Offline learning and deployment"]
    P --> P3["10. Cost involved"]

    P3 --> P3a["Infrastructure cost"]
    P3 --> P3b["Development cost"]
    P3 --> P3c["Data cost"]
    P3 --> P3d["Operational cost"]
    P3 --> P3e["Cloud provider comparison"]
```

---

# Part A: Data challenges

## 1. Data Collection

Every ML project starts with collecting data. The sources and methods you pick decide how good the rest of the project can be.

| Method       | Meaning                                                                                     |
|--------------|---------------------------------------------------------------------------------------------|
| API          | Request structured data from a service that offers it officially                            |
| Web scraping | Automatically extract data from web pages (check the site's terms and legal limits first)   |

---

## 2. Insufficient Data / Labelled Data

Model performance depends on the quality of the algorithm, the quality of the data, and the quantity of the data. With too little data (or too few labels), even a good algorithm cannot learn well.

```mermaid
flowchart TD
    P[("Insufficient or unlabelled data")] --> S1(["Data augmentation"])
    P --> S2(["Transfer learning"])
    P --> S3(["Semi-supervised learning"])
    P --> S4(["Active learning"])
    P --> S5(["Crowdsourcing"])
```

| Solution                 | Meaning                                                                             |
|--------------------------|-------------------------------------------------------------------------------------|
| Data augmentation        | Create synthetic data from existing samples                                         |
| Transfer learning        | Use a pre-trained model and fine-tune it on your data                               |
| Semi-supervised learning | Use a small labelled set together with a large unlabelled set                       |
| Active learning          | The model picks the most useful unlabelled samples and asks a human to label them   |
| Crowdsourcing            | Many people label the data, usually through an online platform                      |

---

## 3. Non-Representative Data

The training data does not represent the cases the model will see in real use. Result: poor generalization and biased predictions.

Sampling issue types:

| Type           | Meaning                                                                        |
|----------------|--------------------------------------------------------------------------------|
| Sampling noise | The sample is too small, so it is unrepresentative by chance                   |
| Sampling bias  | The collection method is flawed, so even a large sample is unrepresentative    |

```mermaid
flowchart TD
    P[("Non-representative data")] --> S1(["Stratified sampling"])
    P --> S2(["Random sampling"])
    P --> S3(["Data collection diversity"])
    P --> S4(["Regular model updates"])
    P --> S5(["Bias detection"])
    P --> S6(["Cross-validation"])
```

| Solution                  | Meaning                                                                           |
|---------------------------|-----------------------------------------------------------------------------------|
| Stratified sampling       | Keep each group's proportion in the sample the same as in the full population     |
| Random sampling           | Give every instance an equal chance of being selected                             |
| Data collection diversity | Collect from varied sources, groups, and conditions                               |
| Regular model updates     | Retrain as the real data changes                                                  |
| Bias detection            | Check model results across different groups                                       |
| Cross-validation          | Test the model on several different splits of the data                            |

---

## 4. Poor-Quality Data

"Garbage in, garbage out": a model trained on bad data gives bad results.

**Issue types:** missing values, outliers, duplicates, inconsistencies, formatting issues, noise, incorrect labels.

```mermaid
flowchart TD
    P[("Poor-quality data")] --> S1(["Data profiling"])
    P --> S2(["Missing value detection"])
    P --> S3(["Outlier detection"])
    P --> S4(["De-duplication"])
    P --> S5(["Validation rules"])
    P --> S6(["Data quality monitoring"])
```

| Solution                | Meaning                                                                  |
|-------------------------|--------------------------------------------------------------------------|
| Data profiling          | Summarise the data (types, ranges, distributions) to understand it       |
| Missing value detection | Find missing values, then drop or fill them                              |
| Outlier detection       | Find extreme values, then fix, cap, or remove them                       |
| De-duplication          | Remove repeated records                                                  |
| Validation rules        | Automatic checks such as allowed ranges, types, and formats              |
| Data quality monitoring | Track data quality continuously over time                                |

---

## 5. Irrelevant Features

Features that have no meaningful relationship with the target variable. They confuse the model, increase training time, and reduce performance. The fix is feature selection.

```mermaid
flowchart LR
    P["Irrelevant features"] --> F["Filter methods"]
    P --> W["Wrapper methods"]
    P --> E["Embedded methods"]
    F --> F1["Correlation"]
    F --> F2["Chi-square"]
    F --> F3["Mutual information"]
    F --> F4["Variance threshold"]
    W --> W1["Forward selection"]
    W --> W2["Backward elimination"]
    W --> W3["Recursive feature elimination"]
    E --> E1["Lasso (L1) regularization"]
    E --> E2["Tree-based feature importance"]
```

| Method   | Meaning                                                                                                  |
|----------|----------------------------------------------------------------------------------------------------------|
| Filter   | Statistical techniques applied before training: correlation, chi-square, mutual information, variance threshold |
| Wrapper  | Train the model on different feature subsets and keep the subset that performs best                      |
| Embedded | Feature selection happens during model training itself                                                   |

---

# Part B: Model challenges

## 6. Overfitting

The model performs excellently on training data but poorly on new or unseen data. It has learned noise and quirks of the training set instead of the real pattern.

```mermaid
flowchart LR
    O["Overfitting"] --> C["Causes"]
    O --> S["Solutions"]
    C --> C1["Too many parameters"]
    C --> C2["Model too complex"]
    C --> C3["Insufficient data"]
    C --> C4["Training too long"]
    C --> C5["Too many features"]
    C --> C6["No regularization"]
    S --> S1["Get more training data"]
    S --> S2["Reduce model complexity"]
    S --> S3["Regularization techniques"]
    S --> S4["Early stopping"]
    S --> S5["Cross-validation"]
    S --> S6["Data augmentation"]
    S --> S7["Ensemble methods"]
```

**Early stopping:** stop training when the validation error starts increasing.

---

## 7. Underfitting

The model performs poorly on both the training and the testing dataset, because it has not learned the actual relationships in the data.

```mermaid
flowchart LR
    U["Underfitting"] --> C["Causes"]
    U --> G["Signs"]
    U --> S["Solutions"]
    C --> C1["Model too simple or low capacity"]
    C --> C2["Poor feature engineering"]
    C --> C3["Excessive regularization"]
    C --> C4["Insufficient training"]
    G --> G1["Training and test accuracy are both low"]
    G --> G2["Model cannot capture obvious patterns"]
    G --> G3["Learning curve plateaus at poor performance"]
    G --> G4["Predictions have consistently high error"]
    S --> S1["Increase model complexity"]
    S --> S2["Add more features"]
    S --> S3["Reduce regularization"]
    S --> S4["Train longer"]
    S --> S5["Better feature engineering"]
    S --> S6["Choose a better algorithm"]
```

### Overfitting vs Underfitting

| Aspect                    | Underfitting                                     | Overfitting                              |
|---------------------------|--------------------------------------------------|------------------------------------------|
| Training performance      | Poor                                             | Excellent                                |
| Test or new-data performance | Poor                                          | Poor                                     |
| Model complexity          | Too low                                          | Too high                                 |
| Typical error source      | High bias                                        | High variance                            |
| Main cure                 | More complexity, better features, less regularization | More data, simpler model, regularization |

---

# Part C: Deployment and cost challenges

## 8. Software Integration

An ML model must work inside a larger software ecosystem, across different platforms, languages, and environments.

```mermaid
flowchart LR
    I["Software integration best practices"] --> B1["Use standard formats"]
    I --> B2["API first approach"]
    I --> B3["Containerization"]
    I --> B4["Model versioning"]
    I --> B5["Performance optimization"]
    I --> B6["Monitoring and logging"]
    I --> B7["Training"]
```

| Practice                 | Meaning                                                                                               |
|--------------------------|-------------------------------------------------------------------------------------------------------|
| Use standard formats     | Save and share models and data in common formats that other tools can read                            |
| API first approach       | Design the interface first, so other software calls the model through a clear API                     |
| Containerization         | Package the model with its dependencies (for example, in a container) so it runs the same everywhere  |
| Model versioning         | Track every model version so you can compare, roll back, and reproduce                                |
| Performance optimization | Make the model faster and smaller for production                                                      |
| Monitoring and logging   | Record predictions, errors, and performance after deployment                                          |
| Training                 | Train the team that builds, uses, and maintains the system                                            |

---

## 9. Offline Learning / Deployment

An offline-learning model does not update itself with new data in real time. To update it, you must retrain it offline and redeploy it.

- Requires scheduled retraining.
- Does not adapt to new patterns on its own.

### Challenges

```mermaid
flowchart TD
    C["Offline deployment challenges"] --> C1["1. Model staleness (concept drift)"]
    C --> C2["2. Update frequency dilemma"]
    C --> C3["3. Retraining overhead"]
    C --> C4["4. Data collection and storage"]
    C --> C5["5. Deployment challenges"]
```

| Challenge                   | Meaning                                                                      |
|-----------------------------|------------------------------------------------------------------------------|
| Model staleness (concept drift) | The real-world pattern changes over time, so the model becomes outdated  |
| Update frequency dilemma    | Retrain too often and it is costly, too rarely and the model is stale        |
| Retraining overhead         | Every retrain repeats the full pipeline (below)                              |
| Data collection and storage | New data must be collected, stored, and managed continuously                 |
| Deployment challenges       | Each new model must be released without breaking the system                  |

Retraining pipeline (the overhead of every update):

```mermaid
flowchart TD
    A[("1. Data collection")] --> B["2. Data cleaning"]
    B --> C["3. Feature engineering"]
    C --> D["4. Model training"]
    D --> E["5. Validation"]
    E --> F["6. Testing"]
    F --> G(["7. Deployment"])
```

### Solutions

```mermaid
flowchart TD
    S["Solutions"] --> S1(["Automated retraining pipelines"])
    S --> S2(["Model monitoring"])
    S --> S3(["Feature store"])
    S --> S4(["Online learning"])
```

### When to use offline learning vs online learning

```mermaid
flowchart LR
    W{"Choose the learning mode"} --> OF["Offline learning"]
    W --> ON["Online learning"]
    OF --> OF1["Stable data distribution"]
    OF --> OF2["Batch predictions are acceptable"]
    OF --> OF3["Lower complexity and cost preferred"]
    OF --> OF4["Regularity required for model validation"]
    OF --> OF5["Historical data is sufficient"]
    ON --> ON1["Rapidly changing environments"]
    ON --> ON2["Real-time adaptation required"]
    ON --> ON3["Streaming data"]
    ON --> ON4["Personalization at scale"]
```

See chapter 03 for the full comparison of batch (offline) and online learning.

---

## 10. Cost Involved

```mermaid
flowchart LR
    C["Cost involved"] --> C1["1. Infrastructure cost"]
    C --> C2["2. Development cost"]
    C --> C3["3. Data cost"]
    C --> C4["4. Operational cost"]
    C --> C5["5. Cloud provider comparison"]
    C1 --> C1a["CPU, GPU, TPU"]
    C1 --> C1b["Network cost"]
    C1 --> C1c["Training cost"]
    C2 --> C2a["Human resources"]
    C3 --> C3a["Web scraping"]
    C3 --> C3b["APIs"]
    C3 --> C3c["Data purchase"]
```

| Cost                      | What it includes                                                                     |
|---------------------------|--------------------------------------------------------------------------------------|
| Infrastructure            | Compute (CPU, GPU, TPU), network, and the cost of training runs                      |
| Development               | Human resources: engineers, data scientists, and domain experts                      |
| Data                      | Web scraping, paid APIs, and buying datasets                                         |
| Operational               | Running, monitoring, maintaining, and retraining the model after deployment          |
| Cloud provider comparison | Compare providers before choosing (below)                                            |

### Cloud provider comparison

| Provider                   | Managed ML platform    | Accelerators                    |
|----------------------------|------------------------|---------------------------------|
| Amazon Web Services (AWS)  | Amazon SageMaker       | GPUs and AWS's own chips        |
| Google Cloud               | Vertex AI              | GPUs and TPUs                   |
| Microsoft Azure            | Azure Machine Learning | GPUs                            |

What to compare: pricing model (on-demand, reserved, spot), availability of the CPU, GPU, or TPU you need, free tier, data transfer (network) cost, region, and how well the platform fits your team's tools. Prices change often, so check each provider's current price list.

---

## Summary

| Challenge               | One-line fix                                                                          |
|-------------------------|---------------------------------------------------------------------------------------|
| Data collection         | Use reliable sources (APIs, scraping with care)                                       |
| Insufficient data       | Augmentation, transfer learning, semi-supervised learning, active learning, crowdsourcing |
| Non-representative data | Stratified and random sampling, diverse data, bias detection                          |
| Poor-quality data       | Profiling, cleaning, validation rules, monitoring                                     |
| Irrelevant features     | Filter, wrapper, and embedded feature selection                                       |
| Overfitting             | More data, simpler model, regularization, early stopping                              |
| Underfitting            | More complex model, better features, less regularization, train longer                |
| Software integration    | Standard formats, API first, containers, versioning, monitoring                       |
| Offline deployment      | Automated retraining, monitoring, feature store, online learning                      |
| Cost                    | Plan infrastructure, people, data, and operations; compare cloud providers            |

---

## Further Reading

Research papers (PDF)

- [A Few Useful Things to Know about Machine Learning](https://courses.cs.duke.edu/spring20/compsci527/papers/Domingos.pdf) (Pedro Domingos, 2012): short and easy. Covers overfitting, features, and the role of data. Related to sections 2 to 7.
- [Learning under Concept Drift: an Overview](https://arxiv.org/pdf/1010.4784) (Zliobaite, 2010): overview of concept drift, which is why deployed models go stale. Related to section 9.
- [Hidden Technical Debt in Machine Learning Systems](https://proceedings.neurips.cc/paper/2015/file/86df7dcfd896fcaf2674f757a2463eba-Paper.pdf) (Sculley et al., 2015): why ML systems are hard and costly to integrate and maintain. Related to sections 8 to 10.

GeeksforGeeks pages

- [Major Challenges Faced By Machine Learning Professionals](https://www.geeksforgeeks.org/blogs/major-challenges-faced-by-machine-learning-professionals/): overview of the whole chapter
- [Underfitting and Overfitting in Machine Learning](https://www.geeksforgeeks.org/underfitting-and-overfitting-in-machine-learning/): sections 6 and 7
- [Mastering Machine Learning Production: Components, Practices, Challenges](https://www.geeksforgeeks.org/machine-learning/mastering-machine-learning-production-components-practices-challenges/): sections 8 and 9