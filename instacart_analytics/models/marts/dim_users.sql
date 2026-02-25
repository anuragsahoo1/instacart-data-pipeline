{{ config(materialized='table') }}

SELECT
    user_id,
    COUNT(order_id) AS total_order,
    AVG(days_since_prior_order) AS avg_days_between_orders,
    MIN(order_number) AS first_order_number,
    MAX(order_number) as last_order_number
FROM {{ ref('stg_orders') }}
GROUP BY user_id
