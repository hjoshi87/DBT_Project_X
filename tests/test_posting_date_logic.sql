-- Ensure activated_at is before or equal to deactivated_at
SELECT 
    job_posting_id,
    activated_at,
    deactivated_at,
    'Activated date after deactivated date' as error_message
FROM {{ ref('stg_job_postings') }}
WHERE activated_at > deactivated_at
  AND deactivated_at IS NOT NULL
