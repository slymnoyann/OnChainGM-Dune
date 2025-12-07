-- OnchainGM - Chain Statistics
-- Shows GM deploy counts per chain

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
    chain_name,
    chain_id,
    COUNT(*) as total_gm_deploys,
    COUNT(DISTINCT sender_address) as unique_users,
    COUNT(CASE WHEN referrer_address IS NOT NULL THEN 1 END) as gm_with_referral,
    MIN(block_time) as first_gm_time,
    MAX(block_time) as last_gm_time,
    COUNT(*) * 100.0 / SUM(COUNT(*)) OVER () as percentage_of_total
FROM all_gm_events
GROUP BY chain_name, chain_id
ORDER BY total_gm_deploys DESC

