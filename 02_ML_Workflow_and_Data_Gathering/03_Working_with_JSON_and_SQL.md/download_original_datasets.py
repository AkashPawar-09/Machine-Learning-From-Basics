"""
Optional helper script to download the full original raw files directly
from the official CampusX 100 Days of Machine Learning GitHub repository (Day 16).

Usage:
    python download_original_datasets.py
"""
import urllib.request
import urllib.parse

BASE_URL = "https://raw.githubusercontent.com/campusx-official/100-days-of-machine-learning/main/day16%20-%20working-with-json-and-sql/"

FILES = [
    "train.json",
    "world.sql",
]

for filename in FILES:
    url = BASE_URL + urllib.parse.quote(filename)
    print(f"Downloading {filename}...")
    try:
        urllib.request.urlretrieve(url, filename)
        print(f"  Saved {filename}")
    except Exception as e:
        print(f"  Could not download {filename} ({e}). Keeping bundled practice file.")
