-- OnchainGM - Top Users by GM Deploys
-- Shows users who have deployed the most GM cards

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
    sender_address as user_address,
    COUNT(*) as total_gm_deploys,
    COUNT(DISTINCT chain_id) as chains_used,
    COUNT(DISTINCT DATE(block_time)) as active_days,
    MIN(block_time) as first_gm_time,
    MAX(block_time) as last_gm_time,
    STRING_AGG(DISTINCT chain_name, ', ' ORDER BY chain_name) as chains_list
FROM all_gm_events
GROUP BY sender_address
ORDER BY total_gm_deploys DESC
LIMIT 100

