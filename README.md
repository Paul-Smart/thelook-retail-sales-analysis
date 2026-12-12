# TheLook Retail | Sales & Product Performance Analysis

**Tools:** Google BigQuery (Standard SQL), Tableau Public  
**Dataset:** [`bigquery-public-data.thelook_ecommerce`](https://console.cloud.google.com/marketplace/product/bigquery-public-data/thelook-ecommerce) — public, synthetic e-commerce data.

## Project overview

This portfolio project explores retail product catalogue composition, order-item activity, products without recorded orders, and time trends for orders currently marked `Complete`. SQL queries prepare summary datasets in BigQuery; the results are visualized in a five-chart Tableau dashboard.

**Live Tableau dashboard:** _Add the full public dashboard URL here._

## Questions explored

1. Which product categories have the most listed products?
2. Which categories contain products with no recorded order items?
3. How does order-item activity differ between product categories and departments?
4. What is the recorded sale-price value by category and department?
5. How does completed-order value vary by month and department?

## SQL files

| File | Analysis | Tableau output |
| --- | --- | --- |
| [`01_product_distribution.sql`](sql/01_product_distribution.sql) | Product count by category (categories with >500 products) | Product Distribution by Category |
| [`02_products_without_recorded_orders.sql`](sql/02_products_without_recorded_orders.sql) | Products with no matching order items | Products Without Recorded Orders by Category |
| [`03_order_items_by_category_department.sql`](sql/03_order_items_by_category_department.sql) | Order-item counts by category and department | Order Items by Category and Department |
| [`04_sale_value_by_category_department.sql`](sql/04_sale_value_by_category_department.sql) | Recorded item sale-price value by category and department | Additional supporting analysis |
| [`05_monthly_completed_order_value.sql`](sql/05_monthly_completed_order_value.sql) | Monthly sale-price value for orders marked Complete | Monthly Completed Order Value |
| [`06_monthly_completed_order_value_by_department.sql`](sql/06_monthly_completed_order_value_by_department.sql) | Same monthly metric split by department | Monthly Completed-Order Value by Department |

## Approach

- Used `JOIN` to connect `products.id` to `order_items.product_id`, and `orders.order_id` to `order_items.order_id`.
- Used a `LEFT JOIN` and `WHERE oi.id IS NULL` to identify product records without matching order-item records.
- Used `COUNT`, `SUM`, `GROUP BY`, `HAVING`, and `DATE_TRUNC` to generate summaries.
- Exported BigQuery query results to CSV and built the dashboard in Tableau.

## Selected findings

- **Intimates** had 2,363 products in the analysed product-distribution query and 10 products without matching order items.
- **Men's Jeans** had 7,543 recorded order items, versus 5,065 for **Women's Jeans**.
- The monthly trend charts provide an overview of recorded sale-price value for orders marked Complete, grouped by order creation month.

The figures reflect a particular dataset snapshot; rerunning these queries later may produce different results.

## Definitions and limitations

- The dataset is **synthetic**; findings are for learning and portfolio demonstration, not real-world company performance.
- The product-distribution query filters to categories with **more than 500** listed products; it is not the full product-category distribution.
- A product without a matching order item is not necessarily current unsold inventory.
- `COUNT(oi.id)` counts order-item rows, not unique orders, buyers, or completed purchases.
- The **monthly completed-order value** queries filter on the order's status of `Complete`, but assign values to **order creation month**, not completion month. `SUM(oi.sale_price)` is an order-item sale-price measure, not a validated net-revenue figure.
- Original queries used recorded sale prices without establishing a reporting currency; this README intentionally avoids labelling them as USD or GHS.

## How to run

1. Open Google Cloud BigQuery and enable access to the public `thelook_ecommerce` dataset.
2. Open any `.sql` file from the `sql/` directory, paste its contents into the BigQuery SQL editor, and run it using GoogleSQL.
3. Export the query results to CSV if you want to recreate the corresponding Tableau chart.

## Portfolio links

- **GitHub profile:** https://github.com/Paul-Smart
- **Tableau dashboard:** _Add the full URL after copying it from Tableau Public._
