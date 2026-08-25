WITH orders AS (

    SELECT *
    FROM {{ ref('fct_orders') }}

)

SELECT
    customer_id,

    COUNT(DISTINCT order_id) AS total_orders,

    SUM(quantity) AS total_quantity,

    SUM(total_amount) AS total_order_amount,

    AVG(total_amount) AS average_order_amount,

    SUM(
        CASE
            WHEN order_status = 'COMPLETED'
            THEN total_amount
            ELSE 0
        END
    ) AS completed_sales,

    SUM(
        CASE
            WHEN order_status = 'CANCELLED'
            THEN total_amount
            ELSE 0
        END
    ) AS cancelled_sales,

    MAX(order_date) AS latest_order_date

FROM orders

GROUP BY customer_id