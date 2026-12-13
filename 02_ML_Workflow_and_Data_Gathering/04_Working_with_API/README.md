# 04 - Fetching Data from an API

## Table of Contents

1. [What is an API?](#1-what-is-an-api)
2. [How an API Request Works](#2-how-an-api-request-works)
3. [Key Terms](#3-key-terms)
4. [API Key and Safety](#4-api-key-and-safety)
5. [Fetching Data in an ML Project](#5-fetching-data-in-an-ml-project)
6. [Status Codes](#6-status-codes)
7. [Limits and Good Practice](#7-limits-and-good-practice)
8. [Summary](#summary)
9. [Further Reading](#further-reading)

---

## 1. What is an API?

An **API** (Application Programming Interface) is a set of rules that lets one program ask another program for data. You do not need to know how the other system works inside. You only send a request in the right format and get data back.

Analogy: in a restaurant, you (client) tell the waiter (API) what you want, and the kitchen (server) prepares it. The API documentation is the menu.

For data collection in ML, APIs are a clean way to get fresh, structured data (usually in `JSON` format) without scraping web pages.

---

## 2. How an API Request Works

```mermaid
flowchart TD
    A["Your program (client)"] -->|"1. Request: method, URL, API key"| B["API server"]
    B --> C{"Is the API key valid?"}
    C -->|"No"| D(["Error response, for example 401"])
    C -->|"Yes"| E[("Server database")]
    E --> F(["Response: status 200 and JSON data"])
    F -->|"2. Data comes back"| A
```

A request has these parts:

```text
GET  https://api.example.com/v1/items?category=books&page=1
 |    |                       |         |
 |    base URL                endpoint  parameters
 method
```

A typical response is `JSON`, which looks like a Python dictionary:

```json
{
  "page": 1,
  "results": [
    { "id": 101, "title": "Example item", "rating": 4.5 }
  ]
}
```

---

## 3. Key Terms

| Term       | Meaning                                                                |
| ---------- | ---------------------------------------------------------------------- |
| Endpoint   | The URL path for one kind of data, for example `/v1/items`             |
| Method     | The action to perform. `GET` reads data, which is what we use to fetch |
| Parameters | Extra options in the URL, such as `?page=1` or a search word           |
| Headers    | Extra information sent with the request, such as the API key           |
| API key    | A secret code that identifies you to the API                           |
| Response   | The data and status code that the server sends back                    |
| `JSON`     | The most common response format (keys and values)                      |
| Rate limit | The maximum number of requests allowed in a time period                |
| Pagination | Large results come in pages, so you request page 1, 2, 3, and so on    |

Other methods exist (`POST`, `PUT`, `DELETE`) for sending, updating, and deleting data, but for fetching data `GET` is enough.

---

## 4. API Key and Safety

Most APIs ask you to sign up and get an **API key**. You send the key with every request. The API docs say where it goes, usually one of two places:

| Where the key goes | Example                          |
| ------------------ | -------------------------------- |
| URL parameter      | `?api_key=YOUR_KEY`              |
| Request header     | `Authorization: Bearer YOUR_KEY` |

Your key is like a password. Since your notes and code go to GitHub, keep it safe:

| Do                                                        | Do not                                            |
| --------------------------------------------------------- | ------------------------------------------------- |
| Store the key in an environment variable or a `.env` file | Write the key directly in your notebook or code   |
| Add `.env` to `.gitignore` before the first commit        | Push the key to GitHub or share screenshots of it |
| Generate a new key right away if it ever leaks            | Reuse one key for everything                      |

---

## 5. Fetching Data in an ML Project

```mermaid
flowchart TD
    A["Get an API key"] --> B["Read the docs: endpoint and parameters"]
    B --> C["Send a GET request with the key"]
    C --> D{"Status code 200?"}
    D -->|"No"| E["Check the key, URL, and limits, then retry"]
    E --> C
    D -->|"Yes"| F["Read the JSON response"]
    F --> G["Convert to a DataFrame"]
    G --> H[("Save as a CSV file")]
```

Tools used: the `requests` library to send the request, `.json()` to read the response, and `pandas` to turn it into a table and save it with `to_csv()`.

---

## 6. Status Codes

Always check the status code before using the data.

| Code  | Meaning            | What to do                                    |
| ----- | ------------------ | --------------------------------------------- |
| `200` | OK, request worked | Read the data                                 |
| `400` | Bad request        | Check the URL and parameters                  |
| `401` | Unauthorized       | Key is missing or wrong                       |
| `403` | Forbidden          | Your key is not allowed to use this endpoint  |
| `404` | Not found          | Check the endpoint spelling                   |
| `429` | Too many requests  | You hit the rate limit, so wait and slow down |
| `500` | Server error       | Problem on the API side, so try again later   |

---

## 7. Limits and Good Practice

- Free plans have limits on requests per minute, day, or month. Read them in the docs.
- Use pagination to collect all pages of a large result.
- Save the fetched data to a CSV file so you do not call the API again and again.
- Wait briefly between requests, and handle errors instead of letting the program crash.
- Read the API's terms of use before using the data.

---

## Summary

| Point       | Remember                                                          |
| ----------- | ----------------------------------------------------------------- |
| API         | A set of rules for one program to request data from another       |
| Request     | Method + URL + parameters + API key                               |
| Response    | Status code + data (usually `JSON`)                               |
| API key     | Secret, so keep it out of your code and GitHub                    |
| Workflow    | Request, check status, read `JSON`, make a DataFrame, save as CSV |
| Study later | Pagination, error handling, rate limits, and authentication types |

---

## Further Reading

GeeksforGeeks page

- [REST API Introduction](https://www.geeksforgeeks.org/node-js/rest-api-introduction/)

Web article

- [What is a REST API?](https://www.freecodecamp.org/news/what-is-a-rest-api/) (freeCodeCamp): beginner explanation of requests, responses, and JSON.