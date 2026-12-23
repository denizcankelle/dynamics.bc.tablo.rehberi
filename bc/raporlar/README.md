# Hazır Raporlar

[← Ana sayfa](../../README.md)

| Rapor | Ne gösterir |
|---|---|
| [Müşteri yaşlandırma](01-musteri-yaslandirma.sql) | Açık alacağın vadeye göre 30/60/90 gün dağılımı |
| [Satıcı açık kalemleri](02-satici-acik-kalemler.sql) | Ödenmemiş satıcı kalemleri, vadeleri ve gecikme |
| [Mizan](03-mizan.sql) | Ana hesap bazında devir, borç, alacak ve bakiye |
| [Stok durumu](04-stok-durumu.sql) | Stok ve lokasyon bazında miktar ve maliyet değeri |
| [Açık satış siparişleri](05-acik-satis-siparisleri.sql) | Sevk edilmemiş sipariş miktarı ve tutarı |
| [Açık satınalma siparişleri](06-acik-satinalma-siparisleri.sql) | Gelmemiş sipariş miktarı ve gecikme |
| [Aylık satış](07-aylik-satis.sql) | Ay bazında satış, iade ve net satış |
| [En çok satan ürünler](08-en-cok-satan-urunler.sql) | Net miktar, satış, maliyet ve kâr |
| [Hareketsiz stok](09-hareketsiz-stok.sql) | Uzun süredir satışı veya sarfı olmayan stoklar |
| [Müşteri bakiyeleri](10-musteri-bakiyeleri.sql) | Cari bakiye, kredi limiti ve son tahsilat |
| [Banka bakiyeleri](11-banka-bakiyeleri.sql) | Banka ve kasa hesaplarının güncel bakiyesi |
| [KDV özeti](12-kdv-ozeti.sql) | Ay ve KDV grubu bazında matrah ve KDV |
| [Boyuta göre gelir ve gider](13-boyuta-gore-gider.sql) | Seçilen boyutun değerlerine göre hesap toplamları |
| [Açık üretim emirleri](14-acik-uretim-emirleri.sql) | Kalan üretim miktarı ve gecikme |
| [Bekleyen onaylar](15-bekleyen-onaylar.sql) | Onay kimde, kaç gündür bekliyor |
| [Değişiklik günlüğü](16-degisiklik-gunlugu.sql) | Kartlarda kim neyi ne zaman değiştirdi |
| [Açık servis siparişleri](17-acik-servis-siparisleri.sql) | Bitmemiş servis işleri, öncelik ve garanti |
| [Kalite muayeneleri](18-kalite-muayeneleri.sql) | Stok bazında muayene sayısı ve ret oranı (Quality Management) |
| [Faturalanacak abonelikler](19-faturalanacak-abonelikler.sql) | Faturalama tarihi gelmiş abonelik satırları (Subscription Billing) |
| [İşlenmeyen Shopify siparişleri](20-islenmeyen-shopify-siparisleri.sql) | Satış belgesine dönüşmemiş siparişler (Shopify Connector) |
| [Müşteri kârlılığı](21-musteri-karliligi.sql) | Müşteri bazında net satış, maliyet, kâr ve kâr yüzdesi |
| [Stok devir hızı](22-stok-devir-hizi.sql) | Dönem çıkışının ortalama stoka oranı ve stokta kalma günü |
| [Satınalma performansı](23-satinalma-performansi.sql) | Satıcı bazında zamanında teslim oranı ve ortalama gecikme |
| [KDV kontrolü](24-kdv-kontrolu.sql) | Kayıtlı KDV ile orandan hesaplanan KDV arasındaki farklar |

## Çalıştırmadan önce

- Sorgular **SQL Server (T-SQL)** içindir ve kendi sunucunuzdaki (on-premises) kurulumda çalışır. Bulut (SaaS) sürümünde veritabanına doğrudan SQL ile bağlanılamaz; oradaki yol [API ve OData](../tablolar.md#bulut-saas-sürümünde-veriye-erişim).
- `CRONUS` şirket adıdır, kendinizinkiyle değiştirin. [Arama sayfasında](https://denizcankelle.github.io/dynamics.bc.tablo.rehberi/?g=sorgular) şirket adını yazınca sorgular ona göre değişir.
- `437dbf0e-84ff-417a-965d-ed2bb9650972` Base Application uygulamasının numarasıdır ve her kurulumda aynıdır. NAV'da ve Business Central 14'te tablo adında bu bölüm yoktur. 18, 19 ve 20 numaralı sorgulardaki öbür numaralar ilgili Microsoft eklentisinindir; eklenti kurulu değilse o tablolar yoktur.
- Tarihleri her sorgunun başındaki `P` bölümünden değiştirin.
- Eklentilerin başka tablolara eklediği alanlar bu sorgulara girmez. Yerleri sürüme göre değişir: [tablo adları](../tablolar.md#sqldeki-tablo-ve-alan-adları).
- Detailed Cust. Ledg. Entry ve Detailed Vendor Ledg. Entry tablolarında `Excluded from calculation` sütunu varsa (yeni sürümler) bakiye sorgularına `[Excluded from calculation] = 0` koşulunu ekleyin.
- Sorgular yalnızca okuma yapar. Yoğun saatte büyük tabloları filtresiz okumayın.
- Sorgular gerçek bir Business Central veritabanında değil, uydurma örnek veriyle DuckDB üzerinde sınandı. Sonucu programın kendi raporuyla karşılaştırın: yaşlandırma için Aged Accounts Receivable, mizan için Trial Balance, stok için Inventory Valuation.
