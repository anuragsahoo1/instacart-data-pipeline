{{ config(
    materialized='incremental',
    unique_key='order_product_key'
) }}

WITH base AS (

    SELECT
        o.order_id,
        o.user_id,
        oi.product_id,
        o.order_number,
        o.order_dow,
        o.order_hour_of_day,
        o.days_since_prior_order,
        oi.add_to_cart_order,
        oi.reordered,
        1 AS quantity
    FROM {{ ref('stg_orders') }} o
    JOIN {{ ref('stg_order_items') }} oi
        ON o.order_id = oi.order_id

)

SELECT
    *,
    CONCAT(order_id, '-', product_id) AS order_product_key
FROM base

{% if is_incremental() %}

WHERE order_id > (SELECT MAX(order_id) FROM {{ this }})

{% endif %}
