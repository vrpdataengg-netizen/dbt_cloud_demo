WITH orders AS (

    SELECT *
    FROM {{ ref('stg_orders') }}

),

transformed AS (

    SELECT
        order_id,
        customer_id,
        order_date,
        product_id,
        product_name,
        quantity,
        unit_price,
        order_status,
        payment_method,
        total_amount,
        created_at,

        -- Calculate amount independently
        quantity * unit_price AS calculated_amount,

        -- Categorize order value
        CASE
            WHEN total_amount >= 500000 THEN 'HIGH'
            WHEN total_amount >= 10000 THEN 'MEDIUM'
            ELSE 'LOW'
        END AS order_value_category,

        -- Successful order flag
        CASE
            WHEN order_status = 'COMPLETED' THEN 1
            ELSE 0
        END AS completed_order_flag,

        -- Cancelled order flag
        CASE
            WHEN order_status = 'CANCELLED' THEN 1
            ELSE 0
        END AS cancelled_order_flag

    FROM orders

)

SELECT *
FROM transformed