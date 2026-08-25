WITH customers AS (

    SELECT DISTINCT
        customer_id
    FROM {{ ref('stg_orders') }}

)

SELECT
    customer_id,
    'CUSTOMER_' || customer_id AS customer_key
FROM customers