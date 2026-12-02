# 06 - Applications of Machine Learning in Various Fields

## Table of Contents

1. [Transportation](#1-transportation)
2. [Banking](#2-banking)
3. [Retail](#3-retail)
4. [Manufacturing](#4-manufacturing)
5. [Consumer Internet](#5-consumer-internet)
6. [Conclusion](#conclusion)
7. [Further Reading](#further-reading)

---

Machine learning is used wherever there is data and a decision to make. This chapter covers five sectors: transportation, banking, retail, manufacturing, and the consumer internet. Each sector has a flow diagram and a table with the application, its description, and its business impact.

```mermaid
flowchart LR
    ML["Applications of ML"] --> T["Transportation"]
    ML --> B["Banking"]
    ML --> R["Retail"]
    ML --> M["Manufacturing"]
    ML --> C["Consumer internet"]

    T --> T1["Traffic prediction and ETA"]
    T --> T2["Demand forecasting and dynamic pricing"]
    T --> T3["Driver assistance and autonomous driving"]
    T --> T4["Predictive maintenance"]
    T --> T5["Route and fleet optimization"]

    B --> B1["Credit risk assessment"]
    B --> B2["Fraud detection"]
    B --> B3["Customer segmentation"]
    B --> B4["Anti-money laundering"]
    B --> B5["Chatbots and virtual assistants"]

    R --> R1["Recommendation systems"]
    R --> R2["Demand forecasting and inventory"]
    R --> R3["Dynamic pricing"]
    R --> R4["Market basket analysis"]
    R --> R5["Customer churn prediction"]

    M --> M1["Predictive maintenance"]
    M --> M2["Visual quality inspection"]
    M --> M3["Process optimization"]
    M --> M4["Production and supply planning"]
    M --> M5["Robotics and automation"]

    C --> C1["Search ranking"]
    C --> C2["Content recommendation"]
    C --> C3["Spam and abuse detection"]
    C --> C4["Ad targeting"]
    C --> C5["Voice assistants and translation"]
```

---

## 1. Transportation

Transportation systems produce large streams of data (GPS, sensors, cameras, tickets), which ML turns into predictions and decisions.

```mermaid
flowchart TD
    A[("Data: GPS, sensors, cameras, ticketing")] --> B["ML analysis"]
    B --> C{"What is the goal?"}
    C -->|"Travel time"| D["Traffic prediction and ETA"]
    C -->|"Demand"| E["Demand forecasting and pricing"]
    C -->|"Safety"| F["Driver assistance"]
    C -->|"Reliability"| G["Predictive maintenance"]
    D --> H(["Shorter trips and lower fuel use"])
    E --> I(["Better vehicle utilization"])
    F --> J(["Fewer accidents"])
    G --> K(["Less unplanned downtime"])
```

| Application | Description | Business Impact |
| --- | --- | --- |
| Traffic prediction and ETA | Learns from historical and live traffic data to predict congestion and arrival times, and suggests faster routes | Shorter travel times, lower fuel cost, and more reliable arrival estimates |
| Demand forecasting and dynamic pricing | Predicts ride or booking demand by area and time, matches drivers with riders, and adjusts prices to demand | Shorter waits for customers, better driver utilization, and higher revenue |
| Driver assistance and autonomous driving | Computer vision and sensor data detect lanes, vehicles, signs, and pedestrians to assist or replace the driver | Higher safety, lower risk of human error, and new mobility services |
| Predictive maintenance | Sensor data from vehicles, trains, or aircraft is used to predict failures before they happen | Less unplanned downtime and lower repair costs |
| Route and fleet optimization | Plans delivery routes and vehicle assignments using demand, distance, and traffic | Lower fuel and labour cost, and faster deliveries |
| Smart traffic signal control | Adjusts signal timing to current traffic flow (often with reinforcement learning) | Less congestion and shorter waiting times |

---

## 2. Banking

Banks hold large amounts of labelled transaction and customer history, which suits ML for risk, fraud, and personalization.

```mermaid
flowchart TD
    A(["Loan application"]) --> B["ML algorithm analysis"]
    B --> C{"Risk assessment"}
    C -->|"Low risk"| D(["Approved"])
    C -->|"High risk"| E(["Manual review"])
    C -->|"Very high risk"| F(["Rejected"])
```

| Application | Description | Business Impact |
| --- | --- | --- |
| Credit risk assessment | Analyses the applicant's profile and history against past repayment and default patterns to score risk | Fewer bad loans, faster approvals, and consistent decisions |
| Fraud detection | Flags card and online transactions that differ from a customer's normal behaviour or match known fraud patterns | Lower financial losses and stronger customer trust |
| Customer segmentation | Groups customers by behaviour, income, and product use | Better targeted products and higher product adoption |
| Anti-money laundering | Spots unusual transaction networks and patterns that need investigation | Better regulatory compliance and fewer missed cases |
| Chatbots and virtual assistants | Understand customer questions in natural language and answer or route them | Lower support cost and 24/7 service |
| Branch location planning | Uses population, income, and transaction data to find the best places for new branches | Wider customer reach and better use of investment |
| Algorithmic trading and risk forecasting | Models market data to forecast prices and measure portfolio risk | Faster decisions and better risk control, though models can fail in unusual markets |

---

## 3. Retail

Retail combines purchase history, browsing, and stock data, which makes it a natural fit for ML.

```mermaid
flowchart TD
    A[("Data: purchases, browsing, stock, prices")] --> B["ML analysis"]
    B --> C{"What is the goal?"}
    C -->|"Sell more"| D["Recommendations and basket analysis"]
    C -->|"Stock right"| E["Demand forecasting"]
    C -->|"Price right"| F["Dynamic pricing"]
    C -->|"Keep customers"| G["Churn prediction and segmentation"]
    D --> H(["Higher sales per customer"])
    E --> I(["Fewer stock-outs and less waste"])
    F --> J(["Better margins"])
    G --> K(["Higher customer retention"])
```

| Application | Description | Business Impact |
| --- | --- | --- |
| Recommendation systems | Suggest products based on similar items and similar customers | Higher sales, larger baskets, and a more personal shopping experience |
| Demand forecasting and inventory optimization | Predicts how much of each product will sell, by store and time | Fewer stock-outs, less overstock and waste, and lower storage cost |
| Dynamic pricing | Adjusts prices using demand, competition, stock level, and time | Better margins and faster clearing of slow stock |
| Market basket analysis | Finds products that are often bought together (association rules) | Better shelf layout, bundles, and cross-selling |
| Customer segmentation and targeted marketing | Groups customers and tailors offers to each group | Higher response to campaigns and lower marketing waste |
| Customer churn prediction | Predicts which customers are likely to stop buying | Earlier retention offers and higher lifetime value |
| Computer vision in stores | Monitors shelves, supports self-checkout, and enables visual product search | Fewer empty shelves, shorter queues, and lower labour cost |

---

## 4. Manufacturing

Factories generate sensor, machine, and quality data, which ML uses to keep production running and products consistent.

```mermaid
flowchart TD
    A[("Data: sensors, machine logs, images")] --> B["ML analysis"]
    B --> C{"What is the goal?"}
    C -->|"Machine health"| D["Predictive maintenance"]
    C -->|"Product quality"| E["Visual inspection"]
    C -->|"Efficiency"| F["Process optimization"]
    C -->|"Planning"| G["Production and supply planning"]
    D --> H(["Less unplanned downtime"])
    E --> I(["Fewer defects reach customers"])
    F --> J(["Higher yield and lower waste"])
    G --> K(["Better use of materials and capacity"])
```

| Application | Description | Business Impact |
| --- | --- | --- |
| Predictive maintenance | Learns normal machine behaviour from vibration, temperature, and pressure data and warns before a failure | Less unplanned downtime and lower maintenance cost |
| Visual quality inspection | Cameras and computer vision detect defects on the production line | Higher and more consistent quality, with fewer defective products shipped |
| Process optimization | Finds the machine settings that improve yield and reduce scrap | Higher output and lower material waste |
| Production and supply planning | Forecasts demand and plans materials, schedules, and inventory | Lower inventory cost and fewer delays |
| Robotics and automation | Robots learn tasks such as picking, sorting, and assembly (often with reinforcement learning) | Higher productivity and safer work for people |
| Energy optimization | Predicts and reduces energy use in plants | Lower energy cost and smaller environmental impact |

---

## 5. Consumer Internet

Consumer internet services (search, social media, streaming, messaging, online marketplaces) serve very large numbers of users, so they depend on ML for personalization and safety.

```mermaid
flowchart TD
    A[("Data: clicks, searches, views, messages")] --> B["ML analysis"]
    B --> C{"What is the goal?"}
    C -->|"Find"| D["Search ranking"]
    C -->|"Engage"| E["Content recommendation"]
    C -->|"Protect"| F["Spam and abuse detection"]
    C -->|"Monetize"| G["Ad targeting"]
    D --> H(["Faster, more relevant results"])
    E --> I(["More time spent and loyalty"])
    F --> J(["Safer platform and trust"])
    G --> K(["Higher ad revenue"])
```

| Application | Description | Business Impact |
| --- | --- | --- |
| Search ranking and autocomplete | Ranks results and predicts queries based on relevance and user behaviour | More relevant results and higher user satisfaction |
| Content recommendation | Suggests videos, music, posts, and products based on behaviour and similar users | Higher engagement, longer sessions, and better retention |
| Spam and abuse detection | Classifies spam emails, fake accounts, and harmful content | Safer platforms, lower moderation cost, and user trust |
| Ad targeting and click prediction | Predicts which ads a user is likely to engage with | Higher return for advertisers and higher platform revenue |
| Voice assistants and chatbots | Speech recognition and language understanding handle spoken and written requests | Lower support cost and easier use of services |
| Machine translation | Translates text and speech between languages | Wider global reach and better accessibility |
| Image and face recognition | Tags photos, unlocks phones, and organises media | Better user experience and new features |
| Sentiment analysis of reviews | Reads reviews and feedback to find satisfaction trends | Faster product and service improvements |

---

## Conclusion

Across all six chapters, one thread connects the ideas. ML is a way for systems to learn from data (chapter 1). The right kind of learning depends on the data and the goal: supervised learning when labels exist, unsupervised learning when they do not (chapter 2). How the model is trained and used also matters: batch or online updates (chapter 3), and generalizing by remembering examples or by learning a model (chapter 4). Whatever the choice, the same challenges appear: data quality and quantity, overfitting and underfitting, integration, deployment, and cost (chapter 5). The applications in this chapter are where all of these meet.

```mermaid
flowchart LR
    A["1. What ML is"] --> B["2. Supervised and unsupervised learning"]
    B --> C["3. Batch and online learning"]
    C --> D["4. Instance-based and model-based learning"]
    D --> E["5. Major challenges"]
    E --> F["6. Applications in real sectors"]
```

How the ideas from earlier chapters show up in the applications:

| Application | Typical learning type | Typical training mode | Main challenge to watch |
| --- | --- | --- | --- |
| Credit risk assessment | Supervised (classification) | Batch, retrained on a schedule | Biased or unrepresentative data, explainability |
| Fraud detection | Supervised and unsupervised (anomaly detection) | Frequent or online updates | Concept drift and very few fraud examples |
| Customer segmentation | Unsupervised (clustering) | Batch | Hard to validate, results need interpretation |
| Traffic prediction and ETA | Supervised (regression) | Frequent or online updates | Changing conditions and data quality |
| Autonomous driving and signal control | Supervised and reinforcement learning | Mostly batch, with careful updates | Safety, rare events, and cost |
| Recommendations | Often similarity-based (close to instance-based) and unsupervised | Frequent or online updates | Cold start, bias, and scale |
| Demand forecasting | Supervised (regression) | Batch, retrained regularly | Concept drift and seasonality |
| Predictive maintenance | Supervised and anomaly detection | Batch or streaming | Few failure examples and noisy sensors |
| Visual quality inspection | Supervised (classification) | Batch | Needs many labelled images and new product variants |
| Spam and abuse detection | Supervised (classification) | Online or frequent updates | Attackers change tactics, so models go stale |

**Key takeaways:**

- ML adds the most value where there is a lot of data and a repeated decision: approve or reject, recommend or not, repair now or later.
- The business impact usually comes from three things: saving cost, reducing risk, and improving the customer experience.
- Good results depend as much on data quality, monitoring, and retraining as on the algorithm.
- Models do not stay good forever. In fast-changing sectors such as banking, retail, and the consumer internet, plan for drift and regular updates.
- Human review still matters for high-risk decisions, which is why the loan flow above sends high-risk cases to manual review.

---

## Further Reading

Research papers (PDF)

- [Traffic Prediction using Artificial Intelligence: Review of Recent Advances and Emerging Opportunities](https://arxiv.org/pdf/2305.19591) (Shaygan et al.): review of traffic prediction methods. It is long, so read the introduction first. Related to transportation.
- [A Comparison Study of Credit Card Fraud Detection: Supervised versus Unsupervised](https://arxiv.org/pdf/1904.10604): compares supervised and unsupervised models on card fraud data. Related to banking and chapter 2.
- [Amazon.com Recommendations: Item-to-Item Collaborative Filtering](https://www.cs.umd.edu/%7Esamir/498/Amazon-Recommendations.pdf) (Linden, Smith, York, 2003): short and easy industry article on recommendations. Related to retail and the consumer internet.
- [Machine learning in manufacturing: advantages, challenges, and applications](https://strathprints.strath.ac.uk/57509/1/Wuest_etal_PMR2016_machine_learning_in_manufacturing_advantages_challenges.pdf) (Wuest et al., 2016): open-access overview, with the PDF on the page. Related to manufacturing.

GeeksforGeeks page

- [Top Machine Learning Applications](https://www.geeksforgeeks.org/machine-learning/applications-of-machine-learning/): overview of ML applications across fields