-- Dune Analytics'te Hangi Chain Tabloları Mevcut?
-- Bu sorgu, Dune'da mevcut olan chain log tablolarını kontrol eder
-- Desteklenmeyen chain'leri ana sorgudan kaldırın

-- Mevcut tabloları kontrol et
SHOW TABLES LIKE '%logs%'

-- Alternatif olarak, her chain için test sorgusu çalıştırın:

-- Ethereum
SELECT COUNT(*) FROM ethereum.logs LIMIT 1;

-- Base  
SELECT COUNT(*) FROM base.logs LIMIT 1;

-- Optimism
SELECT COUNT(*) FROM optimism.logs LIMIT 1;

-- Arbitrum
SELECT COUNT(*) FROM arbitrum.logs LIMIT 1;

-- Polygon
SELECT COUNT(*) FROM polygon.logs LIMIT 1;

-- zkSync
SELECT COUNT(*) FROM zksync.logs LIMIT 1;

-- Linea
SELECT COUNT(*) FROM linea.logs LIMIT 1;

-- Scroll
SELECT COUNT(*) FROM scroll.logs LIMIT 1;

-- Blast
SELECT COUNT(*) FROM blast.logs LIMIT 1;

-- Zora
SELECT COUNT(*) FROM zora.logs LIMIT 1;

-- Mode
SELECT COUNT(*) FROM mode.logs LIMIT 1;

-- Mantle
SELECT COUNT(*) FROM mantle.logs LIMIT 1;

-- Celo
SELECT COUNT(*) FROM celo.logs LIMIT 1;

-- Avalanche
SELECT COUNT(*) FROM avalanche.logs LIMIT 1;

-- BNB Chain
SELECT COUNT(*) FROM bnb.logs LIMIT 1;

-- Gnosis
SELECT COUNT(*) FROM gnosis.logs LIMIT 1;

-- Eğer bir chain için "Table does not exist" hatası alırsanız,
-- o chain'i 01_all_gm_deploys.sql dosyasından kaldırın

