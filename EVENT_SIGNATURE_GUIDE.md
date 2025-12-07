# Event Signature Hash Bulma Rehberi

Dune Analytics'te `event_signature()` fonksiyonu çalışmadığı için, event signature hash'ini manuel olarak bulmamız gerekiyor.

## Yöntem 1: Dune'da Test Sorgusu ile Bulma (Önerilen)

### Adım 1: Event Signature Bulma Sorgusunu Çalıştırın

`00_find_event_signature.sql` dosyasındaki sorguyu Dune'da çalıştırın:

```sql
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
```

### Adım 2: En Yaygın Event'i Bulun

Bu sorgu, kontrat adresindeki en yaygın event'leri gösterecektir. `OnChainGMEvent` genellikle en yaygın event olacaktır (en yüksek `event_count` değerine sahip).

### Adım 3: Hash'i Kopyalayın

En yaygın event'in `topic0` değerini (event_signature_hash) kopyalayın. Örnek format: `0x1234567890abcdef...`

### Adım 4: Ana Sorguya Ekleyin

`01_all_gm_deploys.sql` dosyasında tüm `0xEVENT_SIGNATURE_HASH` yerine bu hash'i yazın.

**Örnek:**
```sql
-- Eski:
AND topic0 = 0xEVENT_SIGNATURE_HASH

-- Yeni (örnek hash):
AND topic0 = 0x1234567890abcdef1234567890abcdef1234567890abcdef1234567890abcdef
```

---

## Yöntem 2: Online Araç ile Hesaplama

### Adım 1: Online Araça Gidin

https://emn178.github.io/online-tools/keccak_256.html adresine gidin

### Adım 2: Event Signature'ı Girin

**Text** alanına şunu yazın:
```
OnChainGMEvent(address,address,uint256)
```

### Adım 3: Hash'i Kopyalayın

**Hash** değerini kopyalayın (64 karakterlik hex string)

### Adım 4: 0x Ekleyin

Hash'in başına `0x` ekleyin:
```
0x + [kopyaladığınız hash]
```

### Adım 5: Ana Sorguya Ekleyin

`01_all_gm_deploys.sql` dosyasında tüm `0xEVENT_SIGNATURE_HASH` yerine bu hash'i yazın.

---

## Yöntem 3: Python ile Hesaplama

### Adım 1: Gerekli Paketi Yükleyin

```bash
pip install eth-utils
```

### Adım 2: Python Script Çalıştırın

```python
from eth_utils import keccak, to_hex

event_signature = "OnChainGMEvent(address,address,uint256)"
event_hash = keccak(text=event_signature)
print(f"Event Signature: {event_signature}")
print(f"Event Hash: {to_hex(event_hash)}")
```

### Adım 3: Hash'i Kopyalayın

Çıktıdaki hash değerini kopyalayın (zaten `0x` ile başlayacaktır)

### Adım 4: Ana Sorguya Ekleyin

`01_all_gm_deploys.sql` dosyasında tüm `0xEVENT_SIGNATURE_HASH` yerine bu hash'i yazın.

---

## Tüm Sorgularda Hash'i Güncelleme

Hash'i bulduktan sonra, `01_all_gm_deploys.sql` dosyasında **tüm** `0xEVENT_SIGNATURE_HASH` yerine gerçek hash'i yazın.

**Toplam 16 yerde değiştirme yapmanız gerekiyor** (her chain için bir tane).

### Hızlı Değiştirme (Text Editor'de)

1. Dosyayı açın
2. `Find & Replace` özelliğini kullanın (Ctrl/Cmd + H)
3. **Find:** `0xEVENT_SIGNATURE_HASH`
4. **Replace:** `0x[gerçek_hash_değeriniz]`
5. **Replace All** butonuna tıklayın

---

## Doğrulama

Hash'i ekledikten sonra sorguyu çalıştırın. Eğer veri görünüyorsa, hash doğru demektir.

Eğer veri görünmüyorsa:
1. Hash'in doğru kopyalandığından emin olun
2. Kontrat adreslerinin doğru olduğunu kontrol edin
3. Chain tablolarının mevcut olduğunu kontrol edin
4. Tarih filtresi ekleyin (son 7 gün gibi)

---

## Örnek Hash Formatı

Doğru hash formatı şu şekilde olmalıdır:
```
0x1234567890abcdef1234567890abcdef1234567890abcdef1234567890abcdef
```

- `0x` ile başlamalı
- 66 karakter uzunluğunda olmalı (0x + 64 hex karakter)
- Sadece 0-9 ve a-f karakterlerini içermeli

---

## Sorun Giderme

**Hash bulunamıyor:**
- Kontrat adresinin doğru olduğundan emin olun
- Tarih aralığını genişletin (örn: son 90 gün)
- Farklı chain'lerde test edin

**Hash yanlış görünüyor:**
- Online araçta tekrar hesaplayın
- Event signature'ın doğru yazıldığından emin olun (büyük/küçük harf, boşluk yok)

**Sorgu çalışmıyor:**
- Hash'in başında `0x` olduğundan emin olun
- Tırnak işaretleri olmamalı
- Tüm `0xEVENT_SIGNATURE_HASH` yerlerini değiştirdiğinizden emin olun

