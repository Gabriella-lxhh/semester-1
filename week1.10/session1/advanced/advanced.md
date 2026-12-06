# Challenging Yourself

*Even if you have done databases to some extent before, you should ensure you are paying attention to the theory topic.*

There is a very nice library which allows you to run sqlite using Python. In week 11, everyone will learn about this but for if you are confident in your ability to use python and to do some SQL, you can have a headstart.

(The library docs)[https://docs.python.org/3/library/sqlite3.html].

Create an interactive python program which allows you to:
- Effectively filter & search the database
- Export data as csv files
- **big challenge** Use the filtered data to produce some suitable graphs.

For example, being able to see a pie chart of the %s of restaurants are which cuisine, or being able to export all the restaurants in a certain area.
import csv
import sqlite3
from collections import Counter
from contextlib import closing
from pathlib import Path

folder = Path(__file__).resolve().parent
database = folder / "leeds_eats.db"
csv_path = folder / "filtered_restaurants.csv"

query = """
SELECT name, cuisine, postcode
FROM restaurants
WHERE COALESCE(name, '') LIKE ?
  AND COALESCE(cuisine, '') LIKE ?
  AND COALESCE(postcode, '') LIKE ?
ORDER BY name
"""

with closing(sqlite3.connect(database.as_uri() + "?mode=ro", uri=True)) as connection:
    while True:
        name = input("Restaurant name (blank for any): ").strip()
        cuisine = input("Cuisine (blank for any): ").strip()
        postcode = input("Postcode prefix, e.g. LS2 (blank for any): ").strip()

        parameters = (f"%{name}%", f"%{cuisine}%", f"{postcode}%")
        rows = connection.execute(query, parameters).fetchall()

        print(f"\nFound {len(rows)} restaurant(s).")
        for restaurant_name, restaurant_cuisine, restaurant_postcode in rows:
            print(f"{restaurant_name} | {restaurant_cuisine} | {restaurant_postcode}")

        if rows:
            print("\nCuisine breakdown")
            counts = Counter(cuisine or "Unknown" for _, cuisine, _ in rows)
            for cuisine, count in counts.most_common():
                share = count / len(rows)
                bar = "#" * max(1, round(share * 30))
                print(f"{cuisine:<15} {bar} {share:.1%} ({count})")

            if input("\nExport these results to CSV? (y/n): ").strip().lower() == "y":
                with csv_path.open("w", encoding="utf-8", newline="") as file:
                    writer = csv.writer(file)
                    writer.writerow(["name", "cuisine", "postcode"])
                    writer.writerows(rows)
                print(f"Saved {csv_path.name}")

        if input("\nSearch again? (y/n): ").strip().lower() != "y":
            break