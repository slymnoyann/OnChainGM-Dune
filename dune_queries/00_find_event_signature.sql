-- OnchainGM - Find Event Signature Hash
-- Bu sorgu, kontrat adresindeki event'leri bulur ve OnChainGMEvent'in hash'ini gösterir
-- Önce bu sorguyu çalıştırın ve event signature hash'ini bulun

-- Ethereum için test (diğer chain'ler için de benzer şekilde yapabilirsiniz)
SELECT 
    topic0 as event_signature_hash,
    COUNT(*) as event_count,
    MIN(block_time) as first_seen,
    MAX(block_time) as last_seen
FROM ethereum.logs
WHERE contract_address = 0xcD21a60fB9f981dc1274F15ECaa250941edabd4E
    AND block_time >= NOW() - INTERVAL '30' DAY
GROUP BY topic0
ORDER BY event_count DESC
LIMIT 20

-- Bu sorgu, kontrat adresindeki en yaygın event'leri gösterecektir
-- OnChainGMEvent için topic0 değerini bulun ve kopyalayın
-- Genellikle en yaygın event, OnChainGMEvent olacaktır

