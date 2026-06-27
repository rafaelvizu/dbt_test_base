select
    customer_id,
    concat(first_name, ' ', last_name) as full_name,
    email,
    /* data da ultima compra */
    (SELECT MAX(sale_date) FROM {{ ref('stg_sales') }} WHERE customer_id = stg_customers.customer_id) AS last_purchase_date,
    /* data da primeira compra */
    (SELECT MIN(sale_date) FROM {{ ref('stg_sales') }} WHERE customer_id = stg_customers.customer_id) AS first_purchase_date,
    /* total de compras */
    (SELECT COUNT(*) FROM {{ ref('stg_sales') }} WHERE customer_id = stg_customers.customer_id) AS total_purchases,
    /* total gasto */
    (SELECT SUM(amount) FROM {{ ref('stg_sales') }} WHERE customer_id = stg_customers.customer_id) AS total_spent,
    created_at
from {{ ref('stg_customers') }} AS stg_customers
