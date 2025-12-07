-- OnchainGM - Hourly Trends
-- Shows GM deploy activity by hour of day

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
    EXTRACT(HOUR FROM block_time) as hour_of_day,
    COUNT(*) as total_gm_deploys,
    COUNT(DISTINCT sender_address) as unique_users,
    COUNT(DISTINCT chain_id) as active_chains
FROM all_gm_events
GROUP BY EXTRACT(HOUR FROM block_time)
ORDER BY hour_of_day

