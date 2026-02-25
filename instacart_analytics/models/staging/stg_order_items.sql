{{  config(materialized='view') }}


SELECT * FROM {{ source('raw','order_products_prior') }}
UNION ALL
SELECT * FROM {{ source('raw','order_products_train') }}
