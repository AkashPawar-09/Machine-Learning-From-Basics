# 01 - Framing a Machine Learning Problem

## Table of Contents

1. [What is ML Problem Framing?](#1-what-is-ml-problem-framing)
2. [Why Framing Matters](#2-why-framing-matters)
3. [Step 1: Is ML the Right Approach?](#3-step-1-is-ml-the-right-approach)
4. [Step 2: Frame the Problem in ML Terms](#4-step-2-frame-the-problem-in-ml-terms)
5. [Spotify Example: Weekly Song Recommendations](#5-spotify-example-weekly-song-recommendations)
6. [Common Mistakes](#6-common-mistakes)
7. [Summary](#summary)
8. [Further Reading](#further-reading)

---

## 1. What is ML Problem Framing?

**Problem framing** means turning a real-world (business) problem into a clear ML task: what goes in, what comes out, and how success is measured. It is done before touching any data or model.

It has two steps:

1. Check that ML is the right approach.
2. Describe the problem in ML terms (goal, output, label, metrics).

```mermaid
flowchart TD
    A["Business problem"] --> B{"Is ML the right approach?"}
    B -->|"No"| C(["Use rules or a simple solution"])
    B -->|"Yes"| D["Define the goal, output and label"]
    D --> E["Define success metrics"]
    E --> F(["Clear ML problem, ready for data and model"])
```

---

## 2. Why Framing Matters

- It stops you from building a model that solves the wrong problem.
- It tells you which data you need to collect.
- It gives a clear way to judge whether the model is good enough.
- It saves time and cost, and gives the whole team a shared language.

---

## 3. Step 1: Is ML the Right Approach?

Ask three questions before you start:

| Check              | Question                                                   |
| ------------------ | ---------------------------------------------------------- |
| Understand problem | What exactly is the problem, and who has it?               |
| Clear use case     | What should the product or feature do for the user?        |
| Understand data    | Do we have enough relevant data (and the right to use it)? |

ML is a good choice when the rules are too many or too complex to write by hand, patterns change over time, and plenty of data exists. It is a poor choice when a few simple rules already work, when there is no data, or when every answer must be exactly correct and fully explainable.

---

## 4. Step 2: Frame the Problem in ML Terms

Define these four things:

| Part                   | Meaning                                                                                  |
| ---------------------- | ---------------------------------------------------------------------------------------- |
| Ideal outcome and goal | What the product should achieve, and what the model must predict                         |
| Output and task type   | What the model returns, which decides the ML task                                        |
| Label (target)         | The value the model learns to predict (often a stand-in, called a proxy label)           |
| Success metrics        | Business metrics (what the company cares about) and model metrics (how well it predicts) |

Choosing the task type:

| If the output is...                      | ML task                   |
| ---------------------------------------- | ------------------------- |
| A category (yes or no, spam or not spam) | Classification            |
| A number (price, time)                   | Regression                |
| Groups found without labels              | Clustering                |
| An ordered list of items for a user      | Ranking or recommendation |

Business metrics and model metrics are different. A model can have a good `AUC` and still not improve what the business cares about, so track both.

---

## 5. Spotify Example: Weekly Song Recommendations

Problem: Spotify has millions of songs, and users cannot find new music they like. Idea: a personalized weekly playlist (like Discover Weekly). This framing is an illustrative simplification; Spotify's real systems are more complex.
- AUC (Area Under the Curve) is a common evaluation metric for classification models that measures how well a model can distinguish between positive and negative classes across all possible classification thresholds.

---

**Step 1: is ML right?**

| Check          | Spotify answer                                                                  |
| -------------- | ------------------------------------------------------------------------------- |
| Problem        | Too many songs, so users struggle to discover music they enjoy                  |
| Use case       | A personalized playlist of new songs for each user, every week                  |
| Data           | Listening history, skips, saves, playlists, song details, user and context info |
| Why not rules? | Millions of users with different, changing tastes; rules cannot scale           |

**Step 2: frame it in ML terms**

| Part             | Spotify framing                                                                                 |
| ---------------- | ----------------------------------------------------------------------------------------------- |
| Ideal outcome    | Each user discovers new songs they love                                                         |
| Model goal       | Predict how likely a user is to enjoy a song                                                    |
| Input (features) | User history, song features (genre, tempo, artist), context (time, device)                      |
| Output           | A score between `0` and `1` for each user and song pair                                         |
| ML task          | Classification (will the user like it?), then ranking by score                                  |
| Label (proxy)    | Listened for 30 seconds or more without skipping, because a real "like" is not always available |
| Business metrics | Weekly listening time, songs saved, user retention                                              |
| Model metrics    | `Precision@K` (share of the top K songs the user liked), `AUC`                                  |
| Constraints      | Scores for millions of users each week, variety of artists, fairness to new artists             |

```mermaid
flowchart TD
    A[("Listening history, song data, context")] --> B["Model: predict how likely the user is to enjoy each song"]
    B --> C["Score for each song"]
    C --> D["Rank songs and keep the top ones"]
    D --> E(["Personalized weekly playlist"])
    E -->|"skips, saves, listening time"| A
```

Link to earlier chapters: weekly playlists can be built with scheduled (batch) training, while fast-changing parts such as the home page may need more frequent updates (see the batch vs online learning chapter).

---

## 6. Common Mistakes

- Starting with a model or data instead of a clear problem statement.
- Using ML when simple rules would do.
- Choosing a proxy label that does not match the real goal (for example, clicks instead of enjoyment).
- Tracking only model metrics and ignoring business metrics.
- Ignoring data availability, privacy, and bias (for example, recommending only popular songs and hiding new artists).

---

## Summary

| Question         | Answer                                                                      |
| ---------------- | --------------------------------------------------------------------------- |
| What is framing? | Turning a business problem into a clear ML task                             |
| Step 1           | Check that ML is the right approach (problem, use case, data)               |
| Step 2           | Define goal, output, label, and success metrics                             |
| Spotify example  | Predict if a user will enjoy a song, then rank songs into a weekly playlist |
| Key rule         | Frame the problem first, then collect data and build the model              |

---

## Further Reading

Research papers and talks (PDF)

- [A Few Useful Things to Know about Machine Learning](https://courses.cs.duke.edu/spring20/compsci527/papers/Domingos.pdf) (Pedro Domingos, 2012): short and easy overview of what ML can and cannot do.
- [Explore, Exploit, and Explain: Personalizing Explainable Recommendations with Bandits](https://static1.squarespace.com/static/5ae0d0b48ab7227d232c2bea/t/5ba85dac7817f764cdda68f4/1537760712983/bart_recsys.pdf) (Spotify research talk slides, 2018): how Spotify frames recommendations on its home page.

Web pages

- [Introduction to ML Problem Framing](https://developers.google.com/machine-learning/problem-framing/problem-framing) (Google): the two-step framing process.
- [Framing an ML problem](https://developers.google.com/machine-learning/problem-framing/ml-framing) (Google): goals, outputs, and success metrics with examples.