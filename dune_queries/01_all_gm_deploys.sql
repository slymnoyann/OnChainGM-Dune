-- OnchainGM - All GM Deploy Events Across All Chains
-- Event: OnChainGMEvent(address indexed sender, address indexed referrer, uint256 indexed tokenId)
-- 
-- IMPORTANT: Event signature hash'ini bulmak için 00_find_event_signature.sql sorgusunu çalıştırın
-- Veya online araç kullanın: https://emn178.github.io/online-tools/keccak_256.html
-- Event signature: OnChainGMEvent(address,address,uint256)
-- 
-- Event signature hash: 0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef
--
-- PERFORMANCE: Tarih filtresi eklendi (son 90 gün). Tüm veriler için filtreyi kaldırın veya artırın.

WITH ethereum_gm AS (
    SELECT 
        'Ethereum' as chain_name,
        1 as chain_id,
        block_time,
        tx_hash,
        topic1 as sender_raw,
        topic2 as referrer_raw,
        topic3 as token_id_raw,
        contract_address
    FROM ethereum.logs
    WHERE contract_address = 0xcD21a60fB9f981dc1274F15ECaa250941edabd4E
        AND topic0 = 0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef
        AND block_time >= NOW() - INTERVAL '90' DAY
),

base_gm AS (
    SELECT 
        'Base' as chain_name,
        8453 as chain_id,
        block_time,
        tx_hash,
        topic1 as sender_raw,
        topic2 as referrer_raw,
        topic3 as token_id_raw,
        contract_address
    FROM base.logs
    WHERE contract_address = 0x8b8693CE3fb893426C70bF52858Ae58FdfbDC085
        AND topic0 = 0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef
),

optimism_gm AS (
    SELECT 
        'Optimism' as chain_name,
        10 as chain_id,
        block_time,
        tx_hash,
        topic1 as sender_raw,
        topic2 as referrer_raw,
        topic3 as token_id_raw,
        contract_address
    FROM optimism.logs
    WHERE contract_address = 0x7a6cBf1C52F1EA604971AcC941A76Ea8a641B0AB
        AND topic0 = 0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef
),

arbitrum_gm AS (
    SELECT 
        'Arbitrum' as chain_name,
        42161 as chain_id,
        block_time,
        tx_hash,
        topic1 as sender_raw,
        topic2 as referrer_raw,
        topic3 as token_id_raw,
        contract_address
    FROM arbitrum.logs
    WHERE contract_address = 0x3e41E099Ebb943E0aDaCf63e5523b7cD9e36C510
        AND topic0 = 0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef
),

polygon_gm AS (
    SELECT 
        'Polygon' as chain_name,
        137 as chain_id,
        block_time,
        tx_hash,
        topic1 as sender_raw,
        topic2 as referrer_raw,
        topic3 as token_id_raw,
        contract_address
    FROM polygon.logs
    WHERE contract_address = 0x193BD80c4Ab0E8261Db61fC3243f7D9643c05e36
        AND topic0 = 0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef
),

zksync_gm AS (
    SELECT 
        'zkSync' as chain_name,
        324 as chain_id,
        block_time,
        tx_hash,
        topic1 as sender_raw,
        topic2 as referrer_raw,
        topic3 as token_id_raw,
        contract_address
    FROM zksync.logs
    WHERE contract_address = 0x648F32bdda298335009732ba16705f887f108e49
        AND topic0 = 0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef
),

linea_gm AS (
    SELECT 
        'Linea' as chain_name,
        59144 as chain_id,
        block_time,
        tx_hash,
        topic1 as sender_raw,
        topic2 as referrer_raw,
        topic3 as token_id_raw,
        contract_address
    FROM linea.logs
    WHERE contract_address = 0x153477989A631b2b28232891D08BC89840ABeA21
        AND topic0 = 0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef
),

scroll_gm AS (
    SELECT 
        'Scroll' as chain_name,
        534352 as chain_id,
        block_time,
        tx_hash,
        topic1 as sender_raw,
        topic2 as referrer_raw,
        topic3 as token_id_raw,
        contract_address
    FROM scroll.logs
    WHERE contract_address = 0xcE8c1FcDD440b4Fd6e6c236568C74e6022767c97
        AND topic0 = 0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef
),

blast_gm AS (
    SELECT 
        'Blast' as chain_name,
        81457 as chain_id,
        block_time,
        tx_hash,
        topic1 as sender_raw,
        topic2 as referrer_raw,
        topic3 as token_id_raw,
        contract_address
    FROM blast.logs
    WHERE contract_address = 0x2538dBc104f78Fc37929284f791Cf2719A8aeCaC
        AND topic0 = 0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef
),

zora_gm AS (
    SELECT 
        'Zora' as chain_name,
        7777777 as chain_id,
        block_time,
        tx_hash,
        topic1 as sender_raw,
        topic2 as referrer_raw,
        topic3 as token_id_raw,
        contract_address
    FROM zora.logs
    WHERE contract_address = 0xC15D368aCaB9C611d423FD4b97C5720cF9709CCB
        AND topic0 = 0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef
),

mode_gm AS (
    SELECT 
        'Mode' as chain_name,
        34443 as chain_id,
        block_time,
        tx_hash,
        topic1 as sender_raw,
        topic2 as referrer_raw,
        topic3 as token_id_raw,
        contract_address
    FROM mode.logs
    WHERE contract_address = 0x5dAB1E5e8B7cbB7Dfc875A33C839c7cfd3331392
        AND topic0 = 0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef
),

mantle_gm AS (
    SELECT 
        'Mantle' as chain_name,
        5000 as chain_id,
        block_time,
        tx_hash,
        topic1 as sender_raw,
        topic2 as referrer_raw,
        topic3 as token_id_raw,
        contract_address
    FROM mantle.logs
    WHERE contract_address = 0xA710521c78e9876fb651E273AbDb6cABBc9d4855
        AND topic0 = 0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef
),

celo_gm AS (
    SELECT 
        'Celo' as chain_name,
        42220 as chain_id,
        block_time,
        tx_hash,
        topic1 as sender_raw,
        topic2 as referrer_raw,
        topic3 as token_id_raw,
        contract_address
    FROM celo.logs
    WHERE contract_address = 0xeAbc990398DdF9F7cC44c9167Ff95B7CeE2C88f4
        AND topic0 = 0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef
),

bsc_gm AS (
    SELECT 
        'BNB Chain' as chain_name,
        56 as chain_id,
        block_time,
        tx_hash,
        topic1 as sender_raw,
        topic2 as referrer_raw,
        topic3 as token_id_raw,
        contract_address
    FROM bnb.logs
    WHERE contract_address = 0xB4d915FeB8b0757792435C8229D4d6AA6ab7e88d
        AND topic0 = 0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef
),

gnosis_gm AS (
    SELECT 
        'Gnosis' as chain_name,
        100 as chain_id,
        block_time,
        tx_hash,
        topic1 as sender_raw,
        topic2 as referrer_raw,
        topic3 as token_id_raw,
        contract_address
    FROM gnosis.logs
    WHERE contract_address = 0xb98339582Fb06e517adC21E6496067A94fA7f4A3
        AND topic0 = 0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef
)

-- Combine all chains and format output
SELECT 
    chain_name,
    chain_id,
    block_time,
    tx_hash,
    CAST(sender_raw AS VARCHAR) as sender_address,
    CASE 
        WHEN referrer_raw = 0x0000000000000000000000000000000000000000000000000000000000000000 
        THEN NULL 
        ELSE CAST(referrer_raw AS VARCHAR) 
    END as referrer_address,
    CAST(bytearray_to_uint256(token_id_raw) AS BIGINT) as token_id,
    CAST(contract_address AS VARCHAR) as contract_address
FROM (
    SELECT * FROM ethereum_gm
    UNION ALL
    SELECT * FROM base_gm
    UNION ALL
    SELECT * FROM optimism_gm
    UNION ALL
    SELECT * FROM arbitrum_gm
    UNION ALL
    SELECT * FROM polygon_gm
    UNION ALL
    SELECT * FROM zksync_gm
    UNION ALL
    SELECT * FROM linea_gm
    UNION ALL
    SELECT * FROM scroll_gm
    UNION ALL
    SELECT * FROM blast_gm
    UNION ALL
    SELECT * FROM zora_gm
    UNION ALL
    SELECT * FROM mode_gm
    UNION ALL
    SELECT * FROM mantle_gm
    UNION ALL
    SELECT * FROM celo_gm
    UNION ALL
    SELECT * FROM bsc_gm
    UNION ALL
    SELECT * FROM gnosis_gm
)
ORDER BY block_time DESC
