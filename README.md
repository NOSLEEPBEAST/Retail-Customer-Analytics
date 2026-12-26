# Customer Shopping Behavior Analysis

An end-to-end analytics project on purchasing behavior, product performance, subscriptions and customer segments, built with Python (pandas), PostgreSQL and Power BI.

> **Simulated dataset.** The data (3,900 rows, 18 columns) is simulated. The results illustrate the analysis workflow and do not describe the behavior of real customers.

## Project Overview

The project analyzes a retail purchase dataset to identify which categories generate revenue, how customers differ by demographics and subscription status, and how customers can be segmented by purchase history. The data is cleaned and prepared in Python, loaded into PostgreSQL, queried with SQL and presented in a Power BI dashboard.

## Business Questions

* Which products and categories generate the most revenue?
* How do purchasing patterns differ across demographic groups?
* How many customers are subscribed, and do they spend differently?
* How can customers be segmented by number of previous purchases?
* Which products are discounted most often?

## Tools

* Python (pandas, SQLAlchemy) in a Jupyter notebook
* PostgreSQL and SQL
* Power BI
* Git and GitHub

## Workflow

1. **Clean and prepare (Python).** Fill 37 missing `review_rating` values with the median rating of the product category, standardize column names to snake_case, and drop `promo_code_used` because it was identical to `discount_applied` in every row (checked in the notebook).
2. **Create fields (Python).** `age_group` (four quantile groups of age) and `purchase_frequency_days` (numeric version of `frequency_of_purchases`).
3. **Load (Python to PostgreSQL).** The cleaned data is written to the table `customer`. The same table can be created without Python with `sql/00_create_table_and_load.sql`.
4. **Analyze (SQL).** Ten business questions in `sql/SQL QUERIES.sql`.
5. **Visualize (Power BI).** Dashboard in `dashboard/`.

### From the original file to the SQL table

| Field in SQL | Origin |
| --- | --- |
| `purchase_amount` | Column `Purchase Amount (USD)` renamed |
| `review_rating` | Original column; 37 missing values filled with the category median |
| `age_group` | Created in Python: Young Adult 18-31, Adult 32-44, Middle-aged 45-57, Senior 58-70 |
| `purchase_frequency_days` | Created in Python from `frequency_of_purchases` (Weekly 7, Fortnightly and Bi-Weekly 14, Monthly 30, Quarterly and Every 3 Months 90, Annually 365) |
| `promo_code_used` | Dropped (redundant with `discount_applied`) |

## Dashboard Preview

![Dashboard Preview](dashboard/dashboard_preview.png)

## Key Findings

All figures come from the simulated dataset.

* **Clothing is the largest category by revenue**: USD 104,264 of USD 233,081 (44.7%), followed by Accessories (31.8%), Footwear (15.5%) and Outerwear (7.9%).
* **73% of customers are not subscribed** (2,847 of 3,900). Subscribers and non-subscribers spend about the same per purchase (USD 59.49 and USD 59.87 on average).
* **Revenue by gender reflects the customer mix.** Male customers generated USD 157,890 and female customers USD 75,191, but there are 2,652 male and 1,248 female customers, and the average purchase is similar (USD 59.54 and USD 60.25).
* **Revenue is spread fairly evenly across age groups**, from USD 55,763 (Senior) to USD 62,143 (Young Adult). The groups are quartiles of age, so they have similar sizes.
* **Segments by previous purchases** (New = 1, Returning = 2 to 10, Loyal = more than 10): 83, 701 and 3,116 customers. Most customers fall in the Loyal segment because of how the simulated `previous_purchases` values (1 to 50) are distributed.

## Repository Structure

```text
Retail-Customer-Analytics/
|
+-- data/
|   +-- customer_shopping_behavior.csv          original simulated dataset
|   +-- customer_shopping_behavior_clean.csv    cleaned dataset (output of the notebook steps)
+-- python/       Jupyter notebook: cleaning, feature creation and load to PostgreSQL
+-- sql/          00_create_table_and_load.sql and SQL QUERIES.sql
+-- dashboard/    Power BI file (.pbix) and preview image
+-- documents/    Project report (PDF)
+-- presentation/ Presentation (PowerPoint)
```

## How to Explore

1. Look at the dashboard preview above and the report in `documents/`.
2. To reproduce the SQL results, create a PostgreSQL database and run from the repository root: `psql -d your_database -f sql/00_create_table_and_load.sql`, then `psql -d your_database -f "sql/SQL QUERIES.sql"`.
3. To reproduce the preparation step, open the notebook in `python/`, set the environment variables `PGUSER` and `PGPASSWORD` (optionally `PGHOST`, `PGPORT`, `PGDATABASE`) and run all cells.

## Limitations

* The dataset is simulated, so the findings do not support conclusions about real customers or markets.
* The segment thresholds (1, 2 to 10, more than 10 previous purchases) and the age groups are defined by the author and change the size of each group.
* Each row is one purchase record per customer; the dataset has no dates, so it cannot show trends over time.
* `data/customer_shopping_behavior_clean.csv` was regenerated from the notebook steps while documenting the project; the original cleaned export was not stored.
* The PDF report and the Power BI file were not changed in this documentation update; the presentation only received wording corrections (simulated data, customer counts by gender).
