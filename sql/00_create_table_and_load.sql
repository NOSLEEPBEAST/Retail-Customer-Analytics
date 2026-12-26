-- ============================================================
-- Table creation and data load (PostgreSQL)
-- ============================================================
-- Creates the table `customer` used by "SQL QUERIES.sql" and loads the cleaned dataset
-- data/customer_shopping_behavior_clean.csv.
--
-- Run from the repository root, for example:
--   psql -d your_database -f sql/00_create_table_and_load.sql
--
-- The cleaned file is the result of the steps in python/Retail Customer Analytics.ipynb
-- applied to data/customer_shopping_behavior.csv (simulated dataset):
--   1. 37 missing review_rating values filled with the median rating of their category.
--   2. Column names converted to snake_case; "Purchase Amount (USD)" renamed purchase_amount.
--   3. age_group created with pandas.qcut (4 quantile groups of age):
--        Young Adult 18-31 | Adult 32-44 | Middle-aged 45-57 | Senior 58-70
--   4. purchase_frequency_days created from frequency_of_purchases
--        (Weekly 7, Fortnightly 14, Bi-Weekly 14, Monthly 30, Quarterly 90,
--         Every 3 Months 90, Annually 365).
--   5. promo_code_used dropped: it was identical to discount_applied in every row.
--
-- The data/customer_shopping_behavior_clean.csv file was regenerated from the notebook
-- steps while documenting the project; the original export was not stored in the repository.
-- ============================================================

DROP TABLE IF EXISTS customer;

CREATE TABLE customer (
    customer_id             BIGINT,
    age                     BIGINT,
    gender                  TEXT,
    item_purchased          TEXT,
    category                TEXT,
    purchase_amount         BIGINT,            -- USD
    location                TEXT,
    size                    TEXT,
    color                   TEXT,
    season                  TEXT,
    review_rating           DOUBLE PRECISION,
    subscription_status     TEXT,
    shipping_type           TEXT,
    discount_applied        TEXT,
    previous_purchases      BIGINT,
    payment_method          TEXT,
    frequency_of_purchases  TEXT,
    age_group               TEXT,
    purchase_frequency_days BIGINT
);

\copy customer FROM 'data/customer_shopping_behavior_clean.csv' WITH (FORMAT csv, HEADER true)

-- Sanity check: 3900 rows, no missing review_rating
SELECT COUNT(*) AS total_rows, COUNT(*) FILTER (WHERE review_rating IS NULL) AS missing_rating FROM customer;
