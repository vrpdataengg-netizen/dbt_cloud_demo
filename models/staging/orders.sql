WITH source_data AS (

    SELECT *
    FROM {{ source('RAW_SCHEMA', 'orders') }}

),

renamed AS (

    SELECT
        ORDER_ID        AS order_id,
        CUSTOMER_ID     AS customer_id,
        ORDER_DATE      AS order_date,
        PRODUCT_ID      AS product_id,
        PRODUCT_NAME    AS product_name,
        QUANTITY        AS quantity,
        UNIT_PRICE      AS unit_price,
        ORDER_STATUS    AS order_status,
        PAYMENT_METHOD  AS payment_method,
        TOTAL_AMOUNT    AS total_amount,
        CREATED_AT      AS created_at

    FROM source_data

)

SELECT *
FROM renamed