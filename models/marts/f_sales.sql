SELECT 
     sales.sale_id,
     sales.customer_id,
     customers.full_name,
     sales.sale_date,
     sales.amount,
     sales.payment_method,
     sales.status
FROM
     {{ ref('stg_sales') }} AS sales
LEFT JOIN {{ ref('dim_customers') }} AS customers
    ON sales.customer_id = customers.customer_id