SELECT 
     sale_id,
     customer_id,
     sale_date,
     amount,
     payment_method,
     status
FROM
     {{ ref('raw_sales') }}
 