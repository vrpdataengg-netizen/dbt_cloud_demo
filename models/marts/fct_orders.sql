{{ config(
    materialized='incremental',
    unique_key='order_id',
    incremental_strategy='merge'
) }}

WITH orders AS (

    SELECT *
    FROM {{ ref('int_orders') }}

    {% if is_incremental() %}

        WHERE created_at > (
            SELECT COALESCE(MAX(created_at), '1900-01-01')
            FROM {{ this }}
        )

    {% endif %}

),

customers AS (

    SELECT *
    FROM {{ ref('dim_customers') }}

)

SELECT
    o.order_id,
    c.customer_key,
    o.customer_id,
    o.order_date,
    o.product_id,
    o.product_name,
    o.quantity,
    o.unit_price,
    o.total_amount,
    o.order_status,
    o.payment_method,
    o.order_value_category,
    o.completed_order_flag,
    o.cancelled_order_flag,
    o.created_at

FROM orders o

LEFT JOIN customers c
    ON o.customer_id = c.customer_id