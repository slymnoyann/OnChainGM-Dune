# Dune Analytics'e OnchainGM Panosu Kurulum Rehberi

Bu rehber, OnchainGM sorgularını Dune Analytics'e adım adım nasıl ekleyeceğinizi gösterir.

## 📋 İçindekiler

1. [Dune Analytics Hesabı Oluşturma](#1-dune-analytics-hesabı-oluşturma)
2. [Ana Sorguyu Oluşturma](#2-ana-sorguyu-oluşturma)
3. [Event Signature'ı Kontrol Etme](#3-event-signatureı-kontrol-etme)
4. [İstatistik Sorgularını Oluşturma](#4-istatistik-sorgularını-oluşturma)
5. [Dashboard Oluşturma](#5-dashboard-oluşturma)
6. [Görselleştirmeler Ekleme](#6-görselleştirmeler-ekleme)

---

## 1. Dune Analytics Hesabı Oluşturma

### Adım 1.1: Hesap Oluştur
1. https://dune.com adresine gidin
2. Sağ üst köşedeki **"Sign In"** butonuna tıklayın
3. Wallet ile giriş yapın (MetaMask, WalletConnect, vs.) veya email ile kayıt olun

### Adım 1.2: Dashboard'a Erişim
- Giriş yaptıktan sonra ana sayfaya yönlendirileceksiniz
- Sol menüden **"Queries"** ve **"Dashboards"** seçeneklerini göreceksiniz

---

## 2. Ana Sorguyu Oluşturma

### Adım 2.1: Yeni Sorgu Oluştur
1. Sol menüden **"Queries"** sekmesine tıklayın
2. Sağ üst köşedeki **"+ New Query"** butonuna tıklayın
3. Yeni bir sorgu editörü açılacak

### Adım 2.2: Sorgu Adını ve Açıklamasını Girin
1. Üst kısımdaki **"Untitled Query"** yazısına tıklayın
2. Sorgu adını girin: `OnchainGM - All GM Deploys`
3. Açıklama ekleyin: `Tüm chain'lerden OnchainGM deploy event'lerini toplar`

### Adım 2.3: Event Signature'ı Kontrol Et
Önce event signature'ın doğru olduğundan emin olalım. Sorgu editörüne şunu yazın:

```sql
SELECT event_signature('OnChainGMEvent(address,address,uint256)')
```

**Çalıştırın** (Run butonuna tıklayın veya `Ctrl/Cmd + Enter`)

**Sonuç:** Bir hash değeri göreceksiniz (örn: `0x...`). Bu değeri not edin, gerekirse kullanacağız.

**Not:** Eğer `event_signature()` fonksiyonu çalışmazsa, manuel olarak hash'i hesaplayın:
- Online araç: https://emn178.github.io/online-tools/keccak_256.html
- Event signature: `OnChainGMEvent(address,address,uint256)`

### Adım 2.4: Ana Sorguyu Yapıştırın
1. Sorgu editörünü temizleyin (tüm içeriği silin)
2. `dune_queries/01_all_gm_deploys.sql` dosyasını açın
3. Tüm içeriği kopyalayın
4. Dune sorgu editörüne yapıştırın

### Adım 2.5: Chain Tablolarını Kontrol Et
Dune Analytics'te her chain için tablo olmayabilir. Desteklenen chain'leri kontrol etmek için:

```sql
SHOW TABLES LIKE '%logs%'
```

Bu sorgu, mevcut log tablolarını gösterecektir. Genellikle şu formatlarda olur:
- `ethereum.logs`
- `base.logs`
- `polygon.logs`
- `arbitrum.logs`
- `optimism.logs`
- vb.

**Önemli:** Ana sorguda (`01_all_gm_deploys.sql`) sadece Dune'da mevcut olan chain'leri bırakın. Olmayan chain'lerin CTE'lerini silin veya yorum satırı yapın.

### Adım 2.6: Sorguyu Test Edin
1. Sorguyu çalıştırın (`Run` butonu veya `Ctrl/Cmd + Enter`)
2. Hata varsa, hata mesajını okuyun ve düzeltin
3. Sonuçlar görünüyorsa, sorgu başarılı demektir

### Adım 2.7: Sorguyu Kaydedin
1. Sağ üst köşedeki **"Save"** butonuna tıklayın
2. Sorgu otomatik olarak kaydedilecek
3. **Query ID'yi not edin** (URL'de görünecek: `dune.com/queries/1234567`)

**Örnek Query ID:** `1234567` (sizin gerçek Query ID'niz farklı olacak)

---

## 3. Event Signature'ı Kontrol Etme

Eğer sorgu çalışmıyorsa, event signature'ı manuel olarak kontrol edin:

### Yöntem 1: Dune'da Test Sorgusu
```sql
-- Ethereum'da test edin
SELECT 
    topic0,
    COUNT(*) as count
FROM ethereum.logs
WHERE contract_address = 0xcD21a60fB9f981dc1274F15ECaa250941edabd4E
    AND block_time >= NOW() - INTERVAL '7' DAY
GROUP BY topic0
ORDER BY count DESC
LIMIT 10
```

Bu sorgu, kontrat adresindeki en yaygın event'leri gösterecektir. `OnChainGMEvent` için doğru `topic0` değerini bulun.

### Yöntem 2: Online Araç
1. https://emn178.github.io/online-tools/keccak_256.html adresine gidin
2. **Text** alanına şunu yazın: `OnChainGMEvent(address,address,uint256)`
3. **Hash** değerini kopyalayın
4. Sorguda `event_signature('OnChainGMEvent(address,address,uint256)')` yerine bu hash'i kullanın

**Örnek:**
```sql
-- event_signature() yerine manuel hash kullanımı
WHERE topic0 = 0x1234567890abcdef... -- hash değeriniz
```

---

## 4. İstatistik Sorgularını Oluşturma

Ana sorguyu oluşturduktan sonra, istatistik sorgularını oluşturalım.

### Adım 4.1: Günlük İstatistikler Sorgusu
1. **"+ New Query"** butonuna tıklayın
2. Sorgu adı: `OnchainGM - Daily Stats`
3. `02_daily_stats.sql` dosyasını açın ve içeriği kopyalayın
4. **ÖNEMLİ:** `query_1234567` yerine ana sorgunun Query ID'sini yazın

**Örnek:**
```sql
-- Eski:
FROM query_1234567

-- Yeni (sizin Query ID'niz):
FROM query_9876543  -- Ana sorgunun Query ID'si
```

5. Sorguyu çalıştırın ve kaydedin

### Adım 4.2: Diğer İstatistik Sorguları
Aynı işlemi diğer sorgular için de tekrarlayın:

- **03_chain_stats.sql** → `OnchainGM - Chain Stats`
- **04_top_users.sql** → `OnchainGM - Top Users`
- **05_referral_stats.sql** → `OnchainGM - Referral Stats`
- **06_hourly_trends.sql** → `OnchainGM - Hourly Trends`
- **07_weekly_stats.sql** → `OnchainGM - Weekly Stats`

**Her sorguda:**
1. `query_1234567` yerine ana sorgunun Query ID'sini yazın
2. Sorguyu çalıştırın
3. Hata varsa düzeltin
4. Kaydedin

---

## 5. Dashboard Oluşturma

### Adım 5.1: Yeni Dashboard Oluştur
1. Sol menüden **"Dashboards"** sekmesine tıklayın
2. Sağ üst köşedeki **"+ New Dashboard"** butonuna tıklayın
3. Dashboard adını girin: `OnchainGM Analytics`
4. Açıklama ekleyin: `OnchainGM deploy işlemlerinin tüm chain'lerdeki analizi`

### Adım 5.2: Dashboard Ayarları
1. Dashboard ayarlarına gidin (dişli ikonu)
2. **Visibility** ayarını seçin:
   - **Public**: Herkes görebilir
   - **Unlisted**: Link ile erişilebilir
   - **Private**: Sadece siz görebilirsiniz
3. Kaydedin

---

## 6. Görselleştirmeler Ekleme

### Adım 6.1: İlk Görselleştirmeyi Ekleme
1. Dashboard sayfasında **"+ Add"** butonuna tıklayın
2. **"New visualization"** seçeneğini seçin
3. Açılan pencerede:
   - **Query** dropdown'ından bir sorgu seçin (örn: `OnchainGM - Daily Stats`)
   - **Visualization type** seçin (örn: `Line chart`)
   - **Save** butonuna tıklayın

### Adım 6.2: Günlük İstatistikler - Line Chart
**Sorgu:** `OnchainGM - Daily Stats`

**Ayarlar:**
- **X-axis:** `date`
- **Y-axis:** `total_gm_deploys`
- **Title:** `Daily GM Deploys`
- **Chart type:** Line chart

### Adım 6.3: Chain İstatistikleri - Pie Chart
**Sorgu:** `OnchainGM - Chain Stats`

**Ayarlar:**
- **Values:** `total_gm_deploys`
- **Labels:** `chain_name`
- **Title:** `GM Deploys by Chain`
- **Chart type:** Pie chart

### Adım 6.4: Top Users - Table
**Sorgu:** `OnchainGM - Top Users`

**Ayarlar:**
- **Columns:** Tüm kolonları göster
- **Title:** `Top Users by GM Deploys`
- **Chart type:** Table
- **Limit:** 20 (sadece ilk 20 kullanıcıyı göster)

### Adım 6.5: Referral Stats - Bar Chart
**Sorgu:** `OnchainGM - Referral Stats`

**Ayarlar:**
- **X-axis:** `referrer_address` (ilk 20 karakter)
- **Y-axis:** `total_referrals`
- **Title:** `Top Referrers`
- **Chart type:** Bar chart

### Adım 6.6: Hourly Trends - Line Chart
**Sorgu:** `OnchainGM - Hourly Trends`

**Ayarlar:**
- **X-axis:** `hour_of_day`
- **Y-axis:** `total_gm_deploys`
- **Title:** `GM Deploys by Hour of Day`
- **Chart type:** Line chart

### Adım 6.7: Weekly Stats - Line Chart
**Sorgu:** `OnchainGM - Weekly Stats`

**Ayarlar:**
- **X-axis:** `week_start`
- **Y-axis:** `total_gm_deploys`
- **Title:** `Weekly GM Deploy Trends`
- **Chart type:** Line chart

### Adım 6.8: Görselleştirmeleri Düzenleme
1. Her görselleştirmenin üzerine gelin
2. **Edit** butonuna tıklayın
3. Boyutları, renkleri ve diğer ayarları özelleştirin
4. **Save** butonuna tıklayın

### Adım 6.9: Dashboard Düzenini Ayarlama
1. Görselleştirmeleri sürükleyip bırakarak yeniden düzenleyin
2. Boyutlarını ayarlayın (sağ alt köşeden)
3. Dashboard'u kaydedin

---

## 7. Ek İpuçları

### Sorgu Performansını Artırma
Eğer sorgular yavaşsa:

1. **Tarih filtresi ekleyin:**
```sql
WHERE block_time >= NOW() - INTERVAL '30' DAY
```

2. **Limit ekleyin:**
```sql
LIMIT 1000
```

3. **Gereksiz chain'leri kaldırın** (Dune'da tablo olmayan chain'ler)

### Hata Ayıklama
Sorgu çalışmıyorsa:

1. **Hata mesajını okuyun** - Genellikle neyin yanlış olduğunu söyler
2. **Küçük test sorguları yazın** - Her chain için ayrı ayrı test edin
3. **Dune Docs'a bakın** - https://docs.dune.com

### Chain Tablolarını Kontrol Etme
Hangi chain'lerin desteklendiğini görmek için:

```sql
-- Tüm tabloları listele
SHOW TABLES

-- Logs tablolarını filtrele
SHOW TABLES LIKE '%logs%'

-- Belirli bir chain'i kontrol et
SELECT COUNT(*) 
FROM base.logs 
LIMIT 1
```

---

## 8. Son Kontroller

Dashboard'u yayınlamadan önce:

- [ ] Tüm sorgular çalışıyor mu?
- [ ] Query ID'ler doğru mu?
- [ ] Görselleştirmeler düzgün görünüyor mu?
- [ ] Dashboard başlığı ve açıklaması var mı?
- [ ] Gerekirse tarih filtreleri eklendi mi?

---

## 9. Yardım ve Destek

### Dune Analytics Dokümantasyonu
- **Ana Dokümantasyon:** https://docs.dune.com
- **SQL Rehberi:** https://docs.dune.com/reference/sql
- **Dashboard Rehberi:** https://docs.dune.com/dashboards

### Topluluk
- **Dune Discord:** https://discord.gg/dune
- **Dune Forum:** https://dune.com/community

### Yaygın Hatalar ve Çözümleri

**Hata:** `Table 'chain_name.logs' does not exist`
**Çözüm:** Bu chain Dune'da desteklenmiyor. Sorgudan kaldırın.

**Hata:** `Invalid event signature`
**Çözüm:** Event signature'ı manuel olarak kontrol edin ve hash'i kullanın.

**Hata:** `Query timeout`
**Çözüm:** Tarih filtresi ekleyin veya limit kullanın.

---

## 10. Örnek Dashboard Yapısı

Başarılı bir dashboard şu şekilde görünebilir:

```
┌─────────────────────────────────────────────────┐
│         OnchainGM Analytics Dashboard           │
├─────────────────────────────────────────────────┤
│                                                 │
│  [Daily GM Deploys - Line Chart]               │
│  [GM Deploys by Chain - Pie Chart]             │
│                                                 │
│  [Top Users - Table]    [Top Referrers - Bar]  │
│                                                 │
│  [Hourly Trends - Line] [Weekly Stats - Line]  │
│                                                 │
└─────────────────────────────────────────────────┘
```

---

## 🎉 Tamamlandı!

Artık OnchainGM için Dune Analytics panosu hazır! Dashboard'unuzu paylaşabilir ve verileri izleyebilirsiniz.

**Sonraki Adımlar:**
- Dashboard'u düzenli olarak kontrol edin
- Yeni chain'ler eklendiğinde sorguları güncelleyin
- Görselleştirmeleri ihtiyacınıza göre özelleştirin

