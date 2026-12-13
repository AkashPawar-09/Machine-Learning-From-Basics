# 06 - Web Scraping

## Table of Contents

1. [What is Web Scraping?](#1-what-is-web-scraping)
2. [How Web Scraping Works](#2-how-web-scraping-works)
3. [Tools and Key Terms](#3-tools-and-key-terms)
4. [About the Two Notebooks](#4-about-the-two-notebooks)
5. [Notebook 1: Scraping One Page](#5-notebook-1-scraping-one-page)
6. [Notebook 2: Scraping All Pages](#6-notebook-2-scraping-all-pages)
7. [Problems Faced and Fixes](#7-problems-faced-and-fixes)
8. [Safe and Responsible Scraping](#8-safe-and-responsible-scraping)
9. [Summary](#summary)
10. [Further Reading](#further-reading)

---

## 1. What is Web Scraping?

**Web scraping** means using a program to read a web page's HTML and pull out the data you need, then store it in a table. It is used when a website shows the data but offers no API (see the API note).

Use it for: collecting data for projects, comparing prices, and building datasets like company ratings and salaries.

---

## 2. How Web Scraping Works

```mermaid
flowchart TD
    A["Python program"] -->|"1. HTTP request"| B[("Website server")]
    B -->|"2. HTML response"| C["BeautifulSoup parses the HTML"]
    C --> D["3. Find tags: find and find_all"]
    D --> E["4. Clean the text"]
    E --> F["Lists and a DataFrame"]
    F --> G[("CSV file")]
```

---

## 3. Tools and Key Terms

| Tool or term      | Purpose                                                    |
| ----------------- | ---------------------------------------------------------- |
| `requests`        | Sends the request and gets the page HTML                   |
| `BeautifulSoup`   | Reads the HTML so you can search it                        |
| `lxml`            | Fast parser that BeautifulSoup uses to read the HTML       |
| `pandas`          | Builds the DataFrame and saves the CSV file                |
| `time`            | `time.sleep()` pauses between requests                     |
| `find_all()`      | Returns every matching tag as a list                       |
| `find()`          | Returns the first matching tag                             |
| `class_`          | Matches tags by their CSS class name                       |
| Inspect (browser) | Right-click, then Inspect, to see which tag holds the data |
| `User-Agent`      | A header that tells the site which browser is asking       |
| Status code       | `200` means success, `403` means blocked                   |

---

## 4. About the Two Notebooks

Both notebooks scrape the company list on AmbitionBox (search word `Nationwide`) and collect nine columns: `name`, `rating`, `industry`, `reviews`, `salaries`, `interviews`, `jobs`, `benefits`, `photos`.

| Item         | `Web-Scrapping-AmbitionBox.ipynb`               | `Web-Scraping-Ambitions-all-pages.ipynb`               |
| ------------ | ----------------------------------------------- | ------------------------------------------------------ |
| Purpose      | Learn scraping step by step on one page         | Scrape many pages in one loop                          |
| Pages        | Page 1 only (20 companies)                      | Loop from page 1 up to 100, stops on a problem         |
| Style        | Explanations, tag inspection, and trial outputs | Short and clean script                                 |
| Extra checks | None                                            | Status code check, empty page check, `time.sleep(5)`   |
| Missing data | Not handled                                     | Missing rating or industry becomes `'--'`              |
| Result       | `AmbitionBox-Web-Scraping.csv` (20 rows)        | 100 rows and 9 columns, saved without the index column |

---

## 5. Notebook 1: Scraping One Page

```mermaid
flowchart TD
    A["Send request to page 1"] --> B{"Status 200?"}
    B -->|"No: 403 Access Denied"| C["Add a User-Agent header"]
    C --> A
    B -->|"Yes"| D["Parse HTML with BeautifulSoup and lxml"]
    D --> E["Inspect the page to find the tags"]
    E --> F["Company name: h2 tag"]
    E --> G["Rating, reviews, salaries, and more: span tags"]
    E --> H["Industry: span text before the | sign"]
    F --> I["Loop over each company card"]
    G --> I
    H --> I
    I --> J["Append to lists, then build a dictionary"]
    J --> K["DataFrame"]
    K --> L[("Save as CSV")]
```

Main learning points:

- Each company sits in one card: `div` with `itemprop='itemListElement'`. Looping over cards keeps a company's details together in one row.
- The six numbers (reviews, salaries, interviews, jobs, benefits, photos) are `span` tags with the same class and come in a fixed order, so index `0` to `5` inside each card gives the right value.
- Industry text looks like `IT Services & Consulting | Bengaluru +515 other locations`, so `.text.split('|')[0].strip()` keeps only the industry.

---

## 6. Notebook 2: Scraping All Pages

```mermaid
flowchart TD
    A(["Start: page = 1"]) --> B["Request the page URL with headers"]
    B --> C{"Status 200?"}
    C -->|"No"| X(["Stop and print the status code"])
    C -->|"Yes"| D["Parse HTML and find company cards"]
    D --> E{"Any cards found?"}
    E -->|"No: verification page"| Y(["Stop and print page title"])
    E -->|"Yes"| F["Extract the 9 values for every card"]
    F --> G["Wait 5 seconds"]
    G --> H["Next page"]
    H --> B
    X --> Z["Build the DataFrame"]
    Y --> Z
    Z --> W[("Save as CSV")]
```

What happened when it ran: pages `1` to `5` worked (20 companies each, so 100 rows). On page `6` the site returned a "Verify - AmbitionBox" security check page with no company cards, so the loop stopped. So the dataset has 100 rows, not the full list.

---

## 7. Problems Faced and Fixes

| Problem                                        | Cause                                                | Fix                                                                                 |
| ---------------------------------------------- | ---------------------------------------------------- | ----------------------------------------------------------------------------------- |
| `403 Forbidden` and "Access Denied"            | Site blocks requests that do not look like a browser | Send a `User-Agent` header                                                          |
| All numbers came out in one flat list          | Same class used for six different values             | Read them per company card by position                                              |
| Industry came with location text               | One tag holds both, separated by a bar sign          | Split at the bar sign, keep the first part, then `.strip()`                         |
| Some rating or industry is missing             | Not every card has every tag                         | Check the tag first and use `'--'` if it is missing                                 |
| Verification page after a few pages            | Bot protection on the site                           | Stop safely, slow down with `time.sleep()`, or use an official API or data download |
| Values like `1.3L`, `85.8k`, and `--` are text | Site shows short forms                               | Clean later: `k` is thousand, `L` is lakh, and `--` is missing                      |

---

## 8. Safe and Responsible Scraping

- Read the site's terms of use and `robots.txt` before scraping.
- Prefer an official API or downloadable data when one exists.
- Add a delay between requests so you do not overload the server.
- Do not try to bypass security checks, and do not collect personal data.
- Save the scraped data to a CSV file so you do not need to scrape again.

---

## Summary

| Point      | Remember                                                            |
| ---------- | ------------------------------------------------------------------- |
| Flow       | Request, parse HTML, find tags, clean text, DataFrame, CSV          |
| Notebook 1 | One page, step by step, from `403` error to a 20-row CSV            |
| Notebook 2 | Loops over pages with checks and a delay, and produced 100 rows     |
| Key tools  | `requests`, `BeautifulSoup`, `lxml`, `pandas`                       |
| Next step  | Clean the text columns (`1.3L`, `85.8k`, `--`) during data cleaning |

---

## Further Reading

GeeksforGeeks pages

- [Implementing Web Scraping in Python with BeautifulSoup](https://www.geeksforgeeks.org/?p=139840)
- [How to Scrape Multiple Pages of a Website Using Python?](https://www.geeksforgeeks.org/?p=565451)
- [Python Web Scraping Tutorial](https://www.geeksforgeeks.org/python/python-web-scraping-tutorial/)