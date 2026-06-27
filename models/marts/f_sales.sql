{{
     config(
          materialized='incremental',
          unique_key='sale_id',
          on_schema_change='sync_all_columns'
     )
}}

WITH sales AS (
     SELECT 
          sale_id,
          customer_id,
          sale_date,
          amount,
          payment_method,
          status
     FROM
          {{ ref('stg_sales') }}

     {% if is_incremental() %}
          WHERE sale_date > (SELECT COALESCE(MAX(sale_date), '1900-01-01') FROM {{ this }})
     {% endif %}
)

SELECT 
     sale_id,
     customer_id,
     sale_date,
     amount,
     payment_method,
     status,
     now() AS updated_at
FROM
     sales



