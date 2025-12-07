# OnchainGM Dune Analytics Dashboard

Bu proje, OnchainGM kontratlarından tüm blockchain ağlarında gönderilen "gm deploy" işlemlerini izleyen ve görselleştiren bir Dune Analytics panosu içerir.

## 📋 İçindekiler

- [Kurulum](#kurulum)
- [Sorgular](#sorgular)
- [Event Signature](#event-signature)
- [Chain Desteği](#chain-desteği)
- [Dashboard Oluşturma](#dashboard-oluşturma)

## 🚀 Kurulum

### 1. Event Signature'ı Hesaplama

OnchainGM kontratında emit edilen event:
```solidity
event OnChainGMEvent(address indexed sender, address indexed referrer, uint256 indexed tokenId);
```

Event signature hash'ini hesaplamak için:

**Yöntem 1: Dune Analytics'te**
```sql
SELECT event_signature('OnChainGMEvent(address,address,uint256)')
```

**Yöntem 2: Online Araçlar**
- https://emn178.github.io/online-tools/keccak_256.html
- Event signature'ı: `OnChainGMEvent(address,address,uint256)`

**Yöntem 3: Python ile**
```bash
pip install eth-utils
python3 calculate_event_signature.py
```

### 2. Ana Sorguyu Oluşturma

1. Dune Analytics'te yeni bir sorgu oluşturun
2. `01_all_gm_deploys.sql` dosyasındaki sorguyu kopyalayın
3. Sorguyu çalıştırın ve Query ID'yi not edin
4. Diğer sorgularda `query_1234567` yerine bu Query ID'yi kullanın

### 3. Chain Desteğini Kontrol Etme

Dune Analytics'te her chain için ayrı tablo olmayabilir. Desteklenen chain'leri kontrol etmek için:

```sql
SHOW TABLES LIKE '%logs%'
```

Desteklenmeyen chain'ler için:
- Chain'in kendi explorer'ından veri çekmeyi düşünün
- Veya Dune'un gelecekteki güncellemelerini bekleyin

## 📊 Sorgular

### 01_all_gm_deploys.sql
**Ana sorgu** - Tüm chain'lerden GM deploy event'lerini birleştirir.

**Özellikler:**
- Tüm desteklenen chain'lerden event'leri toplar
- Sender, referrer ve token ID bilgilerini çıkarır
- Zaman damgası ile sıralanır

**Kullanım:**
- Bu sorguyu önce çalıştırın
- Query ID'yi diğer sorgularda kullanın

### 02_daily_stats.sql
**Günlük İstatistikler** - Her gün için GM deploy sayıları ve kullanıcı istatistikleri.

**Görselleştirme Önerileri:**
- Line chart: Zaman içinde günlük GM deploy sayıları
- Bar chart: Unique users per day
- Table: Detaylı günlük istatistikler

### 03_chain_stats.sql
**Chain İstatistikleri** - Her chain için GM deploy sayıları ve aktivite metrikleri.

**Görselleştirme Önerileri:**
- Pie chart: Chain'lere göre dağılım
- Bar chart: Top chains by GM deploys
- Table: Detaylı chain istatistikleri

### 04_top_users.sql
**En Aktif Kullanıcılar** - En çok GM deploy yapan kullanıcılar.

**Görselleştirme Önerileri:**
- Table: Top 100 users
- Bar chart: Top 20 users

### 05_referral_stats.sql
**Referral İstatistikleri** - En çok referral yapan kullanıcılar.

**Görselleştirme Önerileri:**
- Table: Top referrers
- Bar chart: Top 20 referrers

### 06_hourly_trends.sql
**Saatlik Trendler** - Günün hangi saatlerinde en çok GM deploy yapıldığı.

**Görselleştirme Önerileri:**
- Line chart: Hourly activity
- Bar chart: GM deploys by hour

### 07_weekly_stats.sql
**Haftalık İstatistikler** - Haftalık GM deploy trendleri.

**Görselleştirme Önerileri:**
- Line chart: Weekly trends
- Bar chart: Weekly GM deploys

## 🔗 Event Signature

Event: `OnChainGMEvent(address indexed sender, address indexed referrer, uint256 indexed tokenId)`

**Event Topics:**
- `topic0`: Event signature hash
- `topic1`: sender (indexed address)
- `topic2`: referrer (indexed address, 0x0 if no referrer)
- `topic3`: tokenId (indexed uint256)

## 🌐 Chain Desteği

### Desteklenen Chain'ler (Dune'da tablo mevcut)

Aşağıdaki chain'ler için sorgular hazırlanmıştır:

- ✅ Ethereum (1)
- ✅ Base (8453)
- ✅ Optimism (10)
- ✅ Arbitrum (42161)
- ✅ Arbitrum Nova (42170)
- ✅ Polygon (137)
- ✅ zkSync (324)
- ✅ Linea (59144)
- ✅ Scroll (534352)
- ✅ Blast (81457)
- ✅ Zora (7777777)
- ✅ Mode (34443)
- ✅ Mantle (5000)
- ✅ Celo (42220)
- ✅ Avalanche (43114)
- ✅ BNB Chain (56)
- ✅ Gnosis (100)

### Ek Chain'ler

Aşağıdaki chain'ler için kontrat adresleri mevcut ancak Dune'da tablo olmayabilir:

- Soneium (1868)
- Ink (57073)
- UniChain (130)
- Plume Mainnet (98866)
- Superposition (55244)
- HyperEVM (999)
- Plasma (9745)
- Katana (747474)
- Monad Mainnet (143)
- Lens (232)
- World (480)
- BOB (60808)
- ZERO Network (543210)
- Lisk (1135)
- RARI (1380012617)
- Superseed (5330)
- XRPL EVM (1440000)
- Abstract (2741)
- Morph (2818)
- ve diğerleri...

**Not:** Bu chain'ler için Dune'da tablo yoksa, sorguya ekleyemezsiniz. Dune'un gelecekteki güncellemelerini bekleyin veya alternatif veri kaynakları kullanın.

## 📈 Dashboard Oluşturma

### Adım 1: Ana Sorguyu Oluştur
1. Dune Analytics'te yeni sorgu oluştur
2. `01_all_gm_deploys.sql` içeriğini yapıştır
3. Sorguyu çalıştır ve Query ID'yi kaydet

### Adım 2: İstatistik Sorgularını Oluştur
1. Her bir istatistik sorgusu için yeni sorgu oluştur
2. `query_1234567` yerine ana sorgunun Query ID'sini kullan
3. Sorguları çalıştır ve test et

### Adım 3: Dashboard Oluştur
1. Dune Analytics'te yeni dashboard oluştur
2. Her sorgu için uygun görselleştirmeler ekle:
   - **02_daily_stats**: Line chart (total_gm_deploys over time)
   - **03_chain_stats**: Pie chart (percentage_of_total)
   - **04_top_users**: Table (top 20 users)
   - **05_referral_stats**: Bar chart (top referrers)
   - **06_hourly_trends**: Line chart (hourly activity)
   - **07_weekly_stats**: Line chart (weekly trends)

### Adım 4: Dashboard'u Özelleştir
- Başlık ve açıklamalar ekle
- Renk şemasını ayarla
- Görselleştirmeleri düzenle
- Dashboard'u public yap (isteğe bağlı)

## 📝 Notlar

1. **Event Signature**: Dune Analytics'te `event_signature()` fonksiyonu kullanılabilir. Eğer çalışmazsa, manuel olarak hash'i hesaplayın.

2. **Chain Tabloları**: Her chain için Dune'da `chain_name.logs` formatında tablo olmayabilir. Desteklenen chain'leri kontrol edin.

3. **Performans**: Çok fazla chain birleştirildiğinde sorgu yavaşlayabilir. Gerekirse filtreler ekleyin (örn: son 30 gün).

4. **Güncelleme**: Yeni chain'ler eklendiğinde, `01_all_gm_deploys.sql` dosyasına yeni CTE'ler ekleyin.

## 🔧 Sorun Giderme

### Sorgu çalışmıyor
- Event signature'ın doğru hesaplandığından emin olun
- Kontrat adreslerinin doğru olduğunu kontrol edin
- Chain tablolarının mevcut olduğunu doğrulayın

### Veri görünmüyor
- Kontrat adreslerinin doğru olduğunu kontrol edin
- Event'in gerçekten emit edildiğini doğrulayın
- Block time filtreleri ekleyin (örn: son 7 gün)

### Performans sorunları
- Tarih filtreleri ekleyin
- Gereksiz chain'leri kaldırın
- Index'lenmiş kolonları kullanın

## 📞 Destek

Sorularınız için:
- Dune Analytics Docs: https://docs.dune.com
- Dune Community: https://dune.com/community

## 📄 Lisans

Bu proje MIT lisansı altında lisanslanmıştır.

