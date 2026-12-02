# 04 - Instance-based and Model-based Learning

## Table of Contents

1. [Instance-based Learning](#1-instance-based-learning)
2. [Model-based Learning](#2-model-based-learning)
3. [Which one to use](#3-which-one-to-use)
4. [Difference between Instance-based and Model-based Learning](#4-difference-between-instance-based-and-model-based-learning)
5. [Summary](#summary)
6. [Further Reading](#further-reading)

---

This topic is about how a model generalizes: by remembering the training examples, or by learning a general rule from them.

```mermaid
flowchart LR
    G["How the system generalizes"] --> I["Instance-based learning"]
    G --> M["Model-based learning"]
    I --> I1["Also called memory-based or lazy learning"]
    I --> I2["k-Nearest Neighbors (k-NN)"]
    I --> I3["Locally Weighted Learning"]
    I --> I4["Case-Based Reasoning"]
    I --> I5["Learning Vector Quantization"]
    M --> M1["Also called eager learning"]
    M --> M2["Linear Regression"]
    M --> M3["Logistic Regression"]
    M --> M4["Naive Bayes"]
    M --> M5["Support Vector Machine"]
    M --> M6["Decision Tree"]
    M --> M7["Neural Network"]
```

---

## 1. Instance-based Learning

### Definition

Instance-based learning memorizes the training examples (instances) and generalizes to a new case by comparing it with the stored ones using a similarity (distance) measure. It does not build an explicit model. The data itself is the model.

It is also called **memory-based learning** or **lazy learning**, because the real work is delayed until a prediction is requested.

### How it works

```mermaid
flowchart TD
    A[("Store all training instances")] --> B["New instance arrives"]
    B --> C["Measure similarity to every stored instance"]
    C --> D["Select the most similar instances"]
    D --> E(["Predict from them (vote or average)"])
```

### Important points

- Training is almost nothing: just store the data.
- Prediction is slow, because each query is compared with the stored data (about `O(n)` for `n` instances).
- Needs a lot of memory, since all training data must be kept.
- Makes local decisions, so it can handle complex and irregular decision boundaries.
- Adapts easily to new data: just add the new instances.
- Sensitive to noise, irrelevant features, and feature scaling, because it depends on distances.
- Performance drops in very high-dimensional data.

### Advantages and limitations

| Advantages | Limitations |
|---|---|
| Very simple, no training phase | Slow predictions on large data |
| Handles complex, non-linear patterns | High memory use |
| Easy to add new data | Sensitive to noise and irrelevant features |
| Works well on small datasets | Needs feature scaling and a good distance measure |

### When to use

- The dataset is small or medium.
- The decision boundary is complex and irregular.
- New data keeps arriving and you want to use it immediately.
- You do not need very fast predictions.

### Where it is used

- Similarity-based recommendations
- Pattern and handwriting recognition on small datasets
- Case-based diagnosis and help systems

---

## 2. Model-based Learning

### Definition

Model-based learning builds a general model from the training examples, then uses the model to make predictions. The model summarises the pattern in the data (for example, a formula, a set of rules, or a decision boundary). After training, the training data is no longer needed for prediction.

It is also called **eager learning**, because the work is done during training.

### How it works

```mermaid
flowchart TD
    A[("Training data")] --> B["Choose a model type"]
    B --> C["Fit the model parameters by minimising a cost function"]
    C --> D["Trained model (training data no longer needed)"]
    E(["New instance arrives"]) --> D
    D --> F(["Predict using the model"])
```

### Important points

- Has a real training phase, which can take time and compute.
- Prediction is fast, because it only evaluates the model.
- Compact: only the model parameters are stored, not the whole dataset.
- Generalizes well when the model type suits the data.
- Needs you to pick the model type and tune its settings.
- Risks: overfitting if the model is too complex, underfitting if it is too simple.
- Updating with new data usually means retraining.

### Advantages and limitations

| Advantages | Limitations |
|---|---|
| Fast predictions | Training takes time |
| Small storage after training | Needs choosing and tuning a model |
| Generalizes well to unseen data | Can overfit or underfit |
| Works well on large datasets | Retraining needed for new data |

### When to use

- The dataset is large.
- You need fast predictions.
- You want a compact model you can store and deploy easily.
- The pattern in the data can be captured by a general rule.

### Where it is used

- Price and sales prediction with regression
- Spam classification with Naive Bayes or Logistic Regression
- Image and speech recognition with neural networks
- Credit scoring and risk prediction

---

## 3. Which one to use

```mermaid
flowchart TD
    Q1{"Is the dataset large?"}
    Q1 -->|"Yes"| MB(["Model-based"])
    Q1 -->|"No"| Q2{"Need very fast predictions?"}
    Q2 -->|"Yes"| MB
    Q2 -->|"No"| Q3{"Is the pattern complex and irregular?"}
    Q3 -->|"Yes"| IB(["Instance-based"])
    Q3 -->|"No"| MB
```

---

## 4. Difference between Instance-based and Model-based Learning

| Aspect | Instance-based Learning | Model-based Learning |
|---|---|---|
| Also called | Memory-based, lazy learning | Eager learning |
| Core idea | Memorize data, compare new case with stored cases | Learn a general model from data |
| Explicit model | No | Yes |
| Training phase | Minimal (just store data) | Significant (fit the model) |
| Prediction speed | Slow (searches stored data) | Fast (evaluates the model) |
| What is stored | The whole training set | Only the model parameters |
| Memory use | High | Low |
| Generalization | Local, based on similar instances | Global, based on the learned pattern |
| New data | Easy: add the instances | Usually needs retraining |
| Sensitivity to noise and irrelevant features | High | Depends on the model and regularization |
| Interpretability | Low insight into the data | Often gives insight into relationships |
| Best for | Small data, complex boundaries | Large data, fast predictions |
| Examples | k-NN, Locally Weighted Learning, Case-Based Reasoning | Linear Regression, SVM, Decision Tree, Neural Network |

---

## Summary

| Point | Instance-based | Model-based |
|---|---|---|
| One-line idea | Remember the examples | Learn the rule |
| Work happens | At prediction time | At training time |
| Strength | Simple, flexible | Fast and compact |
| Weakness | Slow and memory-heavy | Needs training and tuning |

---

## Further Reading

Research papers (PDF)

- [Instance-Based Learning Algorithms](https://sci2s.ugr.es/keel/pdf/algorithm/articulo/aha1991.pdf) (Aha, Kibler, Albert, 1991): the classic paper that introduced instance-based learning. Read the introduction and section 2 first.
- [A Few Useful Things to Know about Machine Learning](https://courses.cs.duke.edu/spring20/compsci527/papers/Domingos.pdf) (Pedro Domingos, 2012): short and easy. Explains how learners generalize and the trade-offs of different model types.

GeeksforGeeks page

- [Instance-based learning](https://www.geeksforgeeks.org/machine-learning/instance-based-learning/)