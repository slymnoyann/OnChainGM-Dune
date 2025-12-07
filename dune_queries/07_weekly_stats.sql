-- OnchainGM - Weekly Statistics
-- Shows weekly GM deploy trends

WITH all_gm_events AS (
    SELECT 
        chain_name,
        chain_id,
        block_time,
        sender_address,
        referrer_address,
        token_id
    FROM query_1234567  -- Replace with your actual query ID from 01_all_gm_deploys.sql
)

SELECT 
    DATE_TRUNC('week', block_time) as week_start,
    COUNT(*) as total_gm_deploys,
    COUNT(DISTINCT sender_address) as unique_users,
    COUNT(DISTINCT chain_id) as active_chains,
    COUNT(*) / 7.0 as avg_daily_gm_deploys,
    COUNT(DISTINCT DATE(block_time)) as active_days_in_week
FROM all_gm_events
GROUP BY DATE_TRUNC('week', block_time)
ORDER BY week_start DESC

