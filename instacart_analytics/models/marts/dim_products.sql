{{ config(materialized='table') }}

SELECT DISTINCT
    product_id,
    product_name,
    aisle,
    department
FROM {{ ref('stg_products') }}