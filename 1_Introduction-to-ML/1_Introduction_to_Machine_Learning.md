# 01 - Introduction to Machine Learning

## Table of Contents

1. [What is Machine Learning?](#1-what-is-machine-learning)
2. [Types of Machine Learning (by supervision)](#2-types-of-machine-learning-by-supervision)
3. [Types of ML Systems (by training and generalization)](#3-types-of-ml-systems-by-training-and-generalization)
4. [Main Challenges in Machine Learning](#4-main-challenges-in-machine-learning)
5. [Summary](#summary)
6. [Further Reading](#further-reading)

---

## 1. What is Machine Learning?

### Concept

Machine Learning (ML) is the field of study that gives computers the ability to learn from data instead of being explicitly programmed with rules.

Two standard definitions:

- **Arthur Samuel (1959):** the field of study that gives computers the ability to learn without being explicitly programmed.
- **Tom Mitchell (1997):** a program learns from experience E with respect to a task T and a performance measure P, if its performance on T, as measured by P, improves with experience E.

Example (spam filter):

| Mitchell term   | Spam filter                                            |
|-----------------|--------------------------------------------------------|
| `Task T`        | Flag spam emails                                       |
| `Experience E`  | Training set of emails labelled spam or not spam       |
| `Performance P` | Accuracy (ratio of correctly classified emails)        |

### Traditional programming vs Machine Learning

```mermaid
flowchart LR
    subgraph TP["Traditional Programming"]
        direction LR
        A1["Data"] --> C1["Program with hand-written rules"]
        B1["Rules"] --> C1
        C1 --> D1["Output"]
    end
    subgraph ML["Machine Learning"]
        direction LR
        A2["Data"] --> C2["Learning algorithm"]
        B2["Expected output"] --> C2
        C2 --> D2["Learned rules (model)"]
    end
```

In traditional programming the developer writes the rules. In ML the algorithm finds the rules from examples, and those rules are then applied to new data.

### Why use ML

| Situation                            | Why ML helps                                               |
|--------------------------------------|------------------------------------------------------------|
| Problem needs long lists of rules    | One model replaces many hand-tuned rules (spam filtering)  |
| Problem is too complex for rules     | Speech and image recognition                               |
| Environment keeps changing           | Model can be retrained on fresh data                       |
| Humans want insight from large data  | Inspecting the model reveals patterns (data mining)        |

### Typical ML workflow

```mermaid
flowchart LR
    A["Collect data"] --> B["Clean and prepare"]
    B --> C["Choose model"]
    C --> D["Train"]
    D --> E["Evaluate"]
    E -->|"good enough"| F["Deploy and monitor"]
    E -->|"not good enough"| B
```

---

## 2. Types of Machine Learning (by supervision)

### Concept

The first way to classify ML systems is by how much supervision (labelled answers) they get during training.

```mermaid
flowchart TD
    ML["Machine Learning"] --> S["Supervised"]
    ML --> U["Unsupervised"]
    ML --> SS["Semi-supervised"]
    ML --> SF["Self-supervised"]
    ML --> R["Reinforcement"]

    S --> S1["Classification"]
    S --> S2["Regression"]

    U --> U1["Clustering"]
    U --> U2["Anomaly and novelty detection"]
    U --> U3["Dimensionality reduction"]
    U --> U4["Association rule learning"]
```

### 2.1 Supervised learning

The training set includes the desired answer, called a label (or target).

| Task           | Output            | Example                                  |
|----------------|-------------------|------------------------------------------|
| Classification | Discrete class    | Spam or not spam                         |
| Regression     | Continuous number | Price of a car from mileage, age, brand  |

Common algorithms: Linear Regression, Logistic Regression, k-Nearest Neighbors, Support Vector Machines, Decision Trees, Random Forests, Neural Networks.

Terminology: features (predictors) are the input columns, the label (target) is the column to predict.

```mermaid
flowchart LR
    A["Labelled data (X, y)"] --> B["Learning algorithm"]
    B --> C["Model"]
    D["New X"] --> C
    C --> E["Predicted y"]
```

### 2.2 Unsupervised learning

The training data is unlabelled. The system tries to find structure on its own.

| Task                      | Goal                                        | Example                                  |
|---------------------------|---------------------------------------------|------------------------------------------|
| Clustering                | Group similar instances                     | Segment blog visitors into groups        |
| Anomaly detection         | Spot unusual instances                      | Fraud detection, manufacturing defects   |
| Novelty detection         | Spot instances unlike the training set      | Detect a new kind of defect              |
| Dimensionality reduction  | Reduce number of features, keep information | Visualise data in 2D                     |
| Association rule learning | Find relations between attributes           | People who buy A also buy B              |

Common algorithms: K-Means, DBSCAN, Hierarchical Clustering, PCA, Isolation Forest, Apriori.

### 2.3 Semi-supervised learning

A small amount of labelled data plus a large amount of unlabelled data. Most algorithms combine unsupervised and supervised parts. Example: photo-hosting service clusters faces automatically, then the user labels each person once, and every photo gets a name.

### 2.4 Self-supervised learning

Labels are generated automatically from the unlabelled data itself, then a supervised model is trained on them. Example: hide part of an image and train the model to reconstruct it, or hide the next word in a sentence and train the model to predict it.

### 2.5 Reinforcement learning

An agent observes an environment, selects actions, and receives rewards or penalties. It learns a policy (the best strategy) that maximises total reward over time.

```mermaid
flowchart LR
    A["Agent (policy)"] -->|"action"| E["Environment"]
    E -->|"new state"| A
    E -->|"reward or penalty"| A
    A -->|"update policy"| A
```

Examples: game-playing agents, walking robots.

### Quick comparison

| Type            | Labels              | Goal                                   |
|-----------------|---------------------|----------------------------------------|
| Supervised      | All labelled        | Predict a target                       |
| Unsupervised    | None                | Discover structure                     |
| Semi-supervised | Few labelled        | Predict with less labelling effort     |
| Self-supervised | Generated from data | Learn representations, then fine-tune  |
| Reinforcement   | Rewards, no labels  | Learn best actions                     |

---

## 3. Types of ML Systems (by training and generalization)

Two more independent ways to classify systems:

```mermaid
flowchart TD
    A["Classification of ML systems"] --> B["How they learn over time"]
    A --> C["How they generalize"]
    B --> B1["Batch learning"]
    B --> B2["Online learning"]
    C --> C1["Instance-based"]
    C --> C2["Model-based"]
```

### 3.1 Batch vs Online learning

Batch (offline) learning: the system is trained using all available data at once, then launched and no longer learns. To learn from new data, retrain from scratch on old plus new data, then replace the model.

Online (incremental) learning: the system is trained incrementally by feeding data instances sequentially, one at a time or in small mini-batches. Each learning step is fast and cheap, so it can learn on the fly.

```mermaid
flowchart LR
    subgraph BL["Batch learning"]
        direction LR
        B1["All data"] --> B2["Train once"] --> B3["Deploy (frozen)"]
    end
    subgraph OL["Online learning"]
        direction LR
        O1["New data arrives"] --> O2["Update model"] --> O3["Predict"]
        O3 --> O1
    end
```

| Aspect           | Batch                                        | Online                                       |
|------------------|----------------------------------------------|----------------------------------------------|
| Training         | All data, offline                            | Incremental, continuous                      |
| Cost of update   | High (full retrain)                          | Low (small step)                             |
| Adapts to change | Slowly                                       | Quickly                                      |
| Huge datasets    | Needs lots of memory                         | Works out-of-core (load data in chunks)      |
| Key setting      | Epochs, batch size                           | Learning rate                                |
| Risk             | Model rot (performance decays as data drifts)| Bad data degrades the model, so monitor it   |

Learning rate in online learning: high value adapts fast but forgets old data quickly; low value learns slowly but is less sensitive to noise and outliers.

### 3.2 Instance-based vs Model-based learning

Instance-based learning: the system memorises the training examples, then generalizes to new cases by comparing them to stored ones using a similarity measure. Example: k-Nearest Neighbors.

Model-based learning: build a model from the examples, then use the model to predict. Example: Linear Regression.

```mermaid
flowchart LR
    subgraph IB["Instance-based"]
        direction LR
        I1["Store training instances"] --> I2["Compare new instance using similarity"] --> I3["Predict from closest ones"]
    end
    subgraph MB["Model-based"]
        direction LR
        M1["Training data"] --> M2["Fit model parameters"] --> M3["Predict using the model"]
    end
```

### Worked example: model-based (simple linear model)

Task: predict life satisfaction from GDP per capita.

Model: `life_satisfaction = theta0 + theta1 * gdp_per_capita`

The algorithm tunes `theta0` and `theta1` so the model fits training data best. Fitting means minimising a cost function (distance between predictions and true values).

Dry run with toy data (`theta0 = 4.0`, `theta1 = 0.0001`):

| Country | GDP per capita | Prediction = `4.0 + 0.0001 * GDP` | Actual | Error |
|---------|----------------|-----------------------------------|--------|-------|
| A       | `20000`        | `6.0`                             | `6.2`  | `0.2` |
| B       | `40000`        | `8.0`                             | `7.4`  | `0.6` |
| C       | `10000`        | `5.0`                             | `5.1`  | `0.1` |

Training adjusts `theta0` and `theta1` until the total error is as small as possible. Then predict for a new country by plugging its GDP into the formula.

### Worked example: instance-based (k-NN, k = 3)

To predict for a new country, find the 3 most similar countries (by GDP) and average their values.

| Step | Action                                                     |
|------|------------------------------------------------------------|
| `1`  | Compute distance from new GDP to every stored country      |
| `2`  | Pick the 3 nearest                                         |
| `3`  | Average their life satisfaction values                     |

---

## 4. Main Challenges in Machine Learning

In short: you pick a learning algorithm and train it on some data. Two things can go wrong: bad algorithm or bad data.

```mermaid
flowchart TD
    A["Main challenges"] --> B["Bad data"]
    A --> C["Bad algorithm / model"]

    B --> B1["Insufficient quantity"]
    B --> B2["Nonrepresentative data"]
    B --> B3["Poor quality data"]
    B --> B4["Irrelevant features"]

    C --> C1["Overfitting"]
    C --> C2["Underfitting"]
```

### 4.1 Insufficient quantity of training data

Most algorithms need thousands of examples for simple problems and millions for complex ones (image or speech recognition). With enough data, even simple algorithms perform similarly to complex ones.

### 4.2 Nonrepresentative training data

Training data must represent the cases you want to generalize to.

- **Sampling noise:** sample is too small, so it is nonrepresentative by chance.
- **Sampling bias:** even a large sample is flawed if the collection method is biased (for example, a survey only reaching people who respond to emails).

### 4.3 Poor quality data

Errors, outliers, and noise make it harder for the model to find patterns. Data cleaning is a major part of an ML project:

- Discard or fix obvious outliers.
- For missing values, either drop the feature, drop the instances, fill with a value (median, mean, zero), or train with and without the feature.

### 4.4 Irrelevant features

Garbage in, garbage out. Success depends on good features. This is called feature engineering:

```mermaid
flowchart LR
    A["Feature engineering"] --> B["Feature selection: pick the most useful"]
    A --> C["Feature extraction: combine into more useful ones"]
    A --> D["Feature creation: gather new data"]
```

### 4.5 Overfitting the training data

The model performs well on training data but generalizes poorly. It has learned noise and quirks of the training set, not the real pattern. This happens when the model is too complex relative to the amount and noisiness of data.

Fixes:

- Simplify the model (fewer parameters, fewer features).
- Gather more training data.
- Reduce noise (fix errors, remove outliers).
- Apply regularization: constrain the model to make it simpler. The strength is controlled by a hyperparameter.

### 4.6 Underfitting the training data

The model is too simple to learn the underlying structure, so it performs badly even on the training data.

Fixes:

- Use a more powerful model with more parameters.
- Provide better features.
- Reduce constraints (lower the regularization strength).

### Overfitting vs Underfitting

| Aspect                   | Underfitting                       | Good fit | Overfitting                    |
|--------------------------|------------------------------------|----------|--------------------------------|
| Model complexity         | Too low                            | Balanced | Too high                       |
| Training error           | High                               | Low      | Very low                       |
| Validation or test error | High                               | Low      | High                           |
| Main cure                | More complex model, better features| -        | Simplify, more data, regularize|

### 4.7 Testing and validating

You can only know how well a model generalizes by testing it on new data. Split data into a training set and a test set (commonly 80/20, or 99/1 for very large datasets). The error on the test set is the generalization error (out-of-sample error).

Hyperparameter tuning and model selection need a third set. Using the test set for this would make the model fit that specific test set, so the generalization estimate becomes too optimistic.

```mermaid
flowchart LR
    D["Full dataset"] --> T["Training set"]
    D --> V["Validation set"]
    D --> X["Test set"]
    T -->|"train candidate models"| M["Models"]
    M -->|"pick the best on"| V
    V -->|"retrain best on train + validation"| F["Final model"]
    F -->|"final generalization estimate"| X
```

Cross-validation: instead of one fixed validation set, split the training set into several folds, train on all but one, validate on the held-out fold, and average the scores. It uses data efficiently but costs more training time.

Data mismatch: if training data (for example, web images) differs from production data (for example, phone photos), hold out part of the training data as a train-dev set to tell overfitting apart from data mismatch.

### 4.8 No Free Lunch theorem

No model is guaranteed to work better than every other model across all problems. The only way to know the best model for a dataset is to evaluate them all, which is impractical, so in practice you make reasonable assumptions about the data and evaluate a few sensible models.

---

## Summary

| Topic             | One-line takeaway                                                                                   |
|-------------------|-----------------------------------------------------------------------------------------------------|
| What is ML        | Systems that improve at a task by learning from data                                                |
| By supervision    | Supervised, unsupervised, semi-supervised, self-supervised, reinforcement                           |
| By training       | Batch (offline, retrain fully) vs online (incremental)                                              |
| By generalization | Instance-based (compare to stored examples) vs model-based (fit a model)                            |
| Challenges        | Data quantity, representativeness, quality, features; overfitting and underfitting; proper validation|

---

## Further Reading

Research papers (PDF)

- [A Few Useful Things to Know about Machine Learning](https://courses.cs.duke.edu/spring20/compsci527/papers/Domingos.pdf) (Pedro Domingos, 2012): short and easy to read. Covers what ML is, generalization, overfitting, features, and the role of data. Related to topics 1 and 4.
- [The Unreasonable Effectiveness of Data](https://www.cs.bu.edu/fac/snyder/cs505/Readings/UnreasonableEffectivenessOfData.pdf) (Halevy, Norvig, Pereira, 2009): short article on why more data often beats a cleverer algorithm. Related to topic 4 (insufficient data).
- [Reinforcement Learning: A Survey](https://arxiv.org/pdf/cs/9605103) (Kaelbling, Littman, Moore, 1996): classic paper on the agent, environment, and reward setup. It is long, so read the introduction first. Related to topic 2.

GeeksforGeeks pages

- [Introduction to Machine Learning](https://www.geeksforgeeks.org/machine-learning/introduction-machine-learning/): topic 1
- [Types of Machine Learning](https://www.geeksforgeeks.org/machine-learning/types-of-machine-learning/): topic 2
- [Underfitting and Overfitting in Machine Learning](https://www.geeksforgeeks.org/underfitting-and-overfitting-in-machine-learning/): topic 4