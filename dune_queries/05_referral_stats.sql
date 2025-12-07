-- OnchainGM - Referral Statistics
-- Shows top referrers and referral activity

WITH all_gm_events AS (
    SELECT 
        chain_name,
        chain_id,
        block_time,
        sender_address,
        referrer_address,
        token_id
    FROM query_1234567  -- Replace with your actual query ID from 01_all_gm_deploys.sql
    WHERE referrer_address IS NOT NULL
)

SELECT 
    referrer_address,
    COUNT(*) as total_referrals,
    COUNT(DISTINCT sender_address) as unique_referred_users,
    COUNT(DISTINCT chain_id) as chains_referred_on,
    MIN(block_time) as first_referral_time,
    MAX(block_time) as last_referral_time
FROM all_gm_events
GROUP BY referrer_address
ORDER BY total_referrals DESC
LIMIT 100

