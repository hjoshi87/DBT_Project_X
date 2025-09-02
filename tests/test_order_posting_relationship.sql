
-- Every posting should have a corresponding order
SELECT 
    p.job_posting_id,
    p.order_id,
    'Posting without corresponding order' as error_message
FROM {{ ref('stg_job_postings') }} p
LEFT JOIN {{ ref('stg_job_orders') }} o
  ON p.order_id = o.order_id
WHERE o.order_id IS NULL