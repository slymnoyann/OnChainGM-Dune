# 🚀 Hızlı Başlangıç - Dune Analytics'e OnchainGM Ekleme

Bu kısa rehber, sorguları Dune Analytics'e hızlıca eklemenizi sağlar.

## ⚡ 5 Dakikada Kurulum

### 1️⃣ Ana Sorguyu Oluştur (2 dakika)

1. **Dune.com'a git** → https://dune.com
2. **"+ New Query"** butonuna tıkla
3. **Sorgu adı:** `OnchainGM - All GM Deploys`
4. `dune_queries/01_all_gm_deploys.sql` dosyasını aç ve içeriği kopyala-yapıştır
5. **Run** butonuna tıkla
6. **Query ID'yi kopyala** (URL'den: `dune.com/queries/1234567`)

### 2️⃣ Event Signature Kontrolü (1 dakika)

Sorgu çalışmıyorsa, event signature'ı kontrol et:

```sql
SELECT event_signature('OnChainGMEvent(address,address,uint256)')
```

Sonucu not et. Eğer çalışmazsa, online araç kullan:
- https://emn178.github.io/online-tools/keccak_256.html
- Text: `OnChainGMEvent(address,address,uint256)`

### 3️⃣ İstatistik Sorgularını Ekle (2 dakika)

Her sorgu için:
1. **"+ New Query"** → Sorgu adını gir
2. İlgili `.sql` dosyasını kopyala-yapıştır
3. **`query_1234567`** yerine ana sorgunun Query ID'sini yaz
4. **Run** → **Save**

**Sorgular:**
- `02_daily_stats.sql` → `OnchainGM - Daily Stats`
- `03_chain_stats.sql` → `OnchainGM - Chain Stats`
- `04_top_users.sql` → `OnchainGM - Top Users`
- `05_referral_stats.sql` → `OnchainGM - Referral Stats`
- `06_hourly_trends.sql` → `OnchainGM - Hourly Trends`
- `07_weekly_stats.sql` → `OnchainGM - Weekly Stats`

### 4️⃣ Dashboard Oluştur (1 dakika)

1. **Dashboards** → **"+ New Dashboard"**
2. **Dashboard adı:** `OnchainGM Analytics`
3. Her sorgu için **"+ Add"** → **"New visualization"**
4. Görselleştirme tipini seç (Line, Pie, Table, Bar)
5. **Save**

## ✅ Kontrol Listesi

- [ ] Ana sorgu çalışıyor mu?
- [ ] Query ID doğru mu?
- [ ] Tüm istatistik sorguları çalışıyor mu?
- [ ] Dashboard'ta görselleştirmeler var mı?

## 🆘 Sorun mu var?

**Sorgu çalışmıyor:**
- Event signature'ı kontrol et
- Chain tablolarının mevcut olduğunu kontrol et
- Hata mesajını oku

**Veri görünmüyor:**
- Kontrat adreslerinin doğru olduğunu kontrol et
- Tarih filtresi ekle: `WHERE block_time >= NOW() - INTERVAL '7' DAY`

**Chain tablosu yok:**
- Dune'da desteklenmeyen chain'leri sorgudan kaldır
- Sadece mevcut chain'leri kullan

## 📚 Detaylı Rehber

Daha detaylı bilgi için `DUNE_SETUP_GUIDE.md` dosyasına bakın.

## 🎯 Örnek Dashboard Yapısı

```
┌─────────────────────────────┐
│  OnchainGM Analytics        │
├─────────────────────────────┤
│  📈 Daily GM Deploys        │
│  🥧 GM Deploys by Chain     │
│  📊 Top Users               │
│  🎯 Top Referrers           │
│  ⏰ Hourly Trends           │
│  📅 Weekly Stats            │
└─────────────────────────────┘
```

## 🔗 Faydalı Linkler

- **Dune Docs:** https://docs.dune.com
- **Dune Community:** https://dune.com/community
- **Event Signature Tool:** https://emn178.github.io/online-tools/keccak_256.html

---

**Hazır!** 🎉 Dashboard'unuz kullanıma hazır.

