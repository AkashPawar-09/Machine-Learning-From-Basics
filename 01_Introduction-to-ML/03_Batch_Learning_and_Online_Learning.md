# 03 - Batch Learning and Online Learning

## Table of Contents

1. [Batch Learning](#1-batch-learning)
2. [Online Learning](#2-online-learning)
3. [Which one to use](#3-which-one-to-use)
4. [Difference between Batch Learning and Online Learning](#4-difference-between-batch-learning-and-online-learning)
5. [Summary](#summary)
6. [Further Reading](#further-reading)

---

This topic is about how a model is trained over time: all at once, or step by step as data arrives.

```mermaid
flowchart LR
    T["Training approach"] --> B["Batch (offline) learning"]
    T --> O["Online (incremental) learning"]
    T --> H["Hybrid"]
    B --> B1["Train on the full dataset at once"]
    B --> B2["Deploy a frozen model"]
    B --> B3["Retrain from scratch to update"]
    O --> O1["Pure online: one instance at a time"]
    O --> O2["Mini-batch online: small chunks"]
    O --> O3["Out-of-core: dataset too big for memory"]
    H --> H1["Batch pre-training"]
    H --> H2["Online updates after deployment"]
```

---

## 1. Batch Learning

### Definition

Batch learning (also called offline learning) trains the model on the entire available dataset in one go. Once training is finished, the model is deployed and no longer learns. To learn from new data, you retrain from scratch on old plus new data and replace the old model.

### How it works

```mermaid
flowchart TD
    A[("Collect the full dataset")] --> B["Train the model on all data"]
    B --> C["Evaluate on test data"]
    C --> D(["Deploy the model (frozen)"])
    D --> E["Data changes over time"]
    E --> F[("Collect new plus old data")]
    F --> B
```

### Important points

- Training is done offline, usually on a schedule (daily, weekly, monthly).
- Needs the whole dataset in memory or storage during training.
- Takes a lot of time and compute, so it cannot be done too often.
- Model performance slowly decays as the real world changes. This is called **model rot** or **data drift**.
- Works with almost any algorithm, and results are stable and reproducible.

### Advantages and limitations

| Advantages | Limitations |
| --- | --- |
| Simple to build, test, and debug | Slow and costly to retrain |
| Stable and reproducible results | Cannot adapt quickly to new data |
| Works with any algorithm | Needs large memory and compute for big data |
| Easy to validate before deployment | Model becomes outdated between retrains |

### When to use

- Data does not change fast.
- A delay between retrains is acceptable.
- You need maximum accuracy and reproducibility.
- The algorithm does not support incremental updates.

### Where it is used

- Periodic reports and forecasting models
- Image and text classifiers retrained on a schedule
- Models in regulated areas that must be audited before release

---

## 2. Online Learning

### Definition

Online learning (also called incremental learning) trains the model step by step. Data is fed one instance at a time or in small groups called mini-batches. Each learning step is fast and cheap, so the model can learn on the fly as new data arrives.

### How it works

```mermaid
flowchart TD
    A(["Start with an initial model"]) --> B[("New data arrives<br/>(instance or mini-batch)")]
    B --> C["Model makes a prediction"]
    C --> D["Compare with the true answer"]
    D --> E["Update the model a little"]
    E --> B
```

### Important points

- The model keeps learning after deployment, so it adapts quickly to change.
- Old data can be discarded after it is learned, which saves storage.
- **Out-of-core learning:** very large datasets that do not fit in memory are loaded in chunks and learned chunk by chunk.
- The **learning rate** controls how fast the model adapts:
  - **High learning rate:** adapts fast but quickly forgets old data and is sensitive to noise.
  - **Low learning rate:** learns slowly but is more stable and less affected by noise and outliers.
- **Risk:** bad or noisy data can degrade the model quickly, so performance must be monitored and learning paused if needed.
- Only algorithms that support incremental updates can be used (for example, SGD-based models).

### Advantages and limitations

| Advantages | Limitations |
| --- | --- |
| Adapts quickly to changing data | Bad data can quickly hurt the model |
| Low memory use, works on huge or streaming data | Needs constant monitoring |
| Cheap and fast updates | Harder to test and reproduce |
| No full retraining needed | Learning rate is difficult to tune |

### When to use

- Data arrives continuously as a stream.
- Patterns change quickly over time.
- The dataset is too large to fit in memory.
- You have limited compute or storage for retraining.

### Where it is used

- Stock and market prediction
- Recommendations that update with user activity
- Spam and fraud detection that adapts to new tricks
- Sensor and log stream analysis

---

## 3. Which one to use

```mermaid
flowchart TD
    Q1{"Does data arrive continuously?"}
    Q1 -->|"Yes"| Q2{"Do patterns change fast?"}
    Q1 -->|"No"| BL(["Batch learning"])
    Q2 -->|"Yes"| OL(["Online learning"])
    Q2 -->|"No"| Q3{"Is the data too big for memory?"}
    Q3 -->|"Yes"| OL
    Q3 -->|"No"| BL
```

In practice, many systems combine both: batch learning for the initial model, then online updates to keep it fresh between retrains.

---

## 4. Difference between Batch Learning and Online Learning

| Aspect | Batch Learning | Online Learning |
| --- | --- | --- |
| Also called | Offline learning | Incremental learning |
| Training data | Entire dataset at once | One instance or small mini-batches over time |
| Learning | Once, then frozen | Continuous |
| Updating the model | Full retrain from scratch | Small incremental update |
| Cost of update | High | Low |
| Adapts to change | Slowly | Quickly |
| Memory need | High (all data) | Low (one chunk at a time) |
| Large or streaming data | Difficult | Well suited |
| Stability | High and reproducible | Can fluctuate |
| Sensitivity to bad data | Low (data is cleaned before training) | High (bad data affects the model immediately) |
| Key setting | Epochs and batch size | Learning rate |
| Algorithm support | Almost any algorithm | Only incremental algorithms |
| Main risk | Model rot between retrains | Performance decay from noisy data |
| Best for | Static or slow-changing data | Fast-changing data and streams |

---

## Summary

| Point | Batch | Online |
| --- | --- | --- |
| One-line idea | Learn from all data at once, then freeze | Learn continuously, a little at a time |
| Update | Retrain from scratch | Incremental |
| Strength | Stable and simple | Fast adaptation, low memory |
| Weakness | Slow to update | Sensitive to bad data |

---

## Further Reading

Research papers (PDF)

- [Online Learning: A Comprehensive Survey](https://arxiv.org/pdf/1802.02871) (Hoi et al.): broad survey of online learning. It is long, so use the introduction as an overview.

GeeksforGeeks page

- [Batch (Offline) learning vs Online learning in Artificial Intelligence](https://www.geeksforgeeks.org/artificial-intelligence/batch-offline-learning-vs-online-learning-in-artificial-intelligence/)