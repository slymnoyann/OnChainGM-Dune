-- OnchainGM - Daily Statistics
-- Shows daily GM deploy counts across all chains

WITH all_gm_events AS (
    -- This references the main query (01_all_gm_deploys.sql)
    -- In Dune, you can either:
    -- 1. Use this as a CTE within the same query
    -- 2. Create a view/table from 01_all_gm_deploys.sql and reference it here
    -- 3. Copy the UNION ALL logic from 01_all_gm_deploys.sql
    
    SELECT 
        chain_name,
        chain_id,
        block_time,
        sender_address,
        referrer_address,
        token_id
    FROM query_1234567  -- Replace with your actual query ID from 01_all_gm_deploys.sql
    -- OR use the CTE from 01_all_gm_deploys.sql here
)

SELECT 
    DATE(block_time) as date,
    COUNT(*) as total_gm_deploys,
    COUNT(DISTINCT sender_address) as unique_users,
    COUNT(DISTINCT chain_id) as active_chains,
    COUNT(DISTINCT CASE WHEN referrer_address IS NOT NULL THEN sender_address END) as users_with_referral,
    COUNT(CASE WHEN referrer_address IS NOT NULL THEN 1 END) as gm_with_referral
FROM all_gm_events
GROUP BY DATE(block_time)
ORDER BY date DESC

