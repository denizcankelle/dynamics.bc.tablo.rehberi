# Servis Modülü

[← Ana sayfa](../README.md) · 73 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`Service Header`](#service-header) | Açık servis belgesi başlıkları: teklif, sipariş, fatura, alacak dekontu | 162 |
| [`Service Item Line`](#service-item-line) | Servis siparişindeki servis ürünleri | 66 |
| [`Service Line`](#service-line) | Servis belgesi satırları (parça, işçilik, masraf) | 166 |
| [`Service Shipment Header`](#service-shipment-header) | Kaydedilmiş servis sevkiyatı başlıkları | 133 |
| [`Service Shipment Item Line`](#service-shipment-item-line) | Kaydedilmiş servis sevkiyatındaki servis ürünleri | 53 |
| [`Service Shipment Line`](#service-shipment-line) | Kaydedilmiş servis sevkiyatı satırları | 109 |
| [`Service Invoice Header`](#service-invoice-header) | Kaydedilmiş servis faturası başlıkları | 152 |
| [`Service Invoice Line`](#service-invoice-line) | Kaydedilmiş servis faturası satırları | 113 |
| [`Service Cr.Memo Header`](#service-crmemo-header) | Kaydedilmiş servis alacak dekontu başlıkları | 142 |
| [`Service Cr.Memo Line`](#service-crmemo-line) | Kaydedilmiş servis alacak dekontu satırları | 106 |
| [`Service Item`](#service-item) | Servis ürünü kartı (müşterideki cihaz) | 82 |
| [`Service Item Component`](#service-item-component) | Servis ürününün bileşenleri | 13 |
| [`Service Item Group`](#service-item-group) | Servis ürünü grupları | 6 |
| [`Service Item Log`](#service-item-log) | Servis ürünü değişiklik günlüğü | 10 |
| [`Service Ledger Entry`](#service-ledger-entry) | Servis hareketleri | 64 |
| [`Warranty Ledger Entry`](#warranty-ledger-entry) | Garanti hareketleri | 42 |
| [`Service Register`](#service-register) | Servis kayıt defteri | 9 |
| [`Service Contract Header`](#service-contract-header) | Servis sözleşmesi ve teklifi başlıkları | 106 |
| [`Service Contract Line`](#service-contract-line) | Servis sözleşmesi satırları | 31 |
| [`Service Contract Template`](#service-contract-template) | Servis sözleşmesi şablonları | 20 |
| [`Contract Change Log`](#contract-change-log) | Servis sözleşmesi değişiklik günlüğü | 13 |
| [`Contract Gain/Loss Entry`](#contract-gainloss-entry) | Sözleşme kazanç ve kayıp kayıtları | 11 |
| [`Contract/Service Discount`](#contractservice-discount) | Sözleşmedeki servis iskontoları | 6 |
| [`Contract Group`](#contract-group) | Sözleşme grupları | 5 |
| [`Service Contract Account Group`](#service-contract-account-group) | Servis sözleşmesi hesap grupları | 4 |
| [`Service Order Allocation`](#service-order-allocation) | Servis siparişine kaynak atamaları | 19 |
| [`Service Order Type`](#service-order-type) | Servis siparişi türleri | 3 |
| [`Service Hour`](#service-hour) | Servis çalışma saatleri | 7 |
| [`Service Zone`](#service-zone) | Servis bölgeleri | 2 |
| [`Service Shelf`](#service-shelf) | Servis rafları | 2 |
| [`Service Cost`](#service-cost) | Servis masrafları (yol, başlangıç ücreti) | 9 |
| [`Service Price Group`](#service-price-group) | Servis fiyat grupları | 2 |
| [`Service Price Adjustment Group`](#service-price-adjustment-group) | Servis fiyat düzeltme grupları | 2 |
| [`Loaner`](#loaner) | Ödünç verilen ürünler | 13 |
| [`Loaner Entry`](#loaner-entry) | Ödünç verme hareketleri | 13 |
| [`Fault Area`](#fault-area) | Arıza bölgeleri | 2 |
| [`Fault Code`](#fault-code) | Arıza kodları | 4 |
| [`Fault Reason Code`](#fault-reason-code) | Arıza nedenleri | 4 |
| [`Symptom Code`](#symptom-code) | Belirti kodları | 2 |
| [`Resolution Code`](#resolution-code) | Çözüm kodları | 2 |
| [`Repair Status`](#repair-status) | Onarım durumları | 18 |
| [`Skill Code`](#skill-code) | Beceri kodları | 2 |
| [`Resource Skill`](#resource-skill) | Kaynak, stok ve servis ürünü becerileri | 6 |
| [`Service Comment Line`](#service-comment-line) | Servis belgelerinin yorumları | 8 |
| [`Service Document Log`](#service-document-log) | Servis belgesi değişiklik günlüğü | 10 |
| [`Service Mgt. Setup`](#service-mgt-setup) | Servis yönetimi kurulumu (tek satır) | 71 |
| [`Troubleshooting Header`](#troubleshooting-header) | Sorun giderme rehberi başlıkları | 3 |
| [`Troubleshooting Line`](#troubleshooting-line) | Sorun giderme rehberi satırları | 3 |
| [`Service Header Archive`](#service-header-archive) | Arşivlenen servis belgesi sürümlerinin başlıkları | 155 |
| [`Service Item Line Archive`](#service-item-line-archive) | Arşivlenen servis belgesindeki servis ürünleri | 51 |
| [`Service Line Archive`](#service-line-archive) | Arşivlenen servis belgesi satırları | 156 |
| [`Service Order Allocat. Archive`](#service-order-allocat-archive) | Arşivlenen servis siparişinin kaynak atamaları | 19 |
| [`Service Comment Line Archive`](#service-comment-line-archive) | Arşivlenen servis belgelerinin yorumları | 10 |
| [`Filed Service Contract Header`](#filed-service-contract-header) | Dosyalanan (eski sürüm) servis sözleşmesi başlıkları | 103 |
| [`Filed Contract Line`](#filed-contract-line) | Dosyalanan servis sözleşmesi satırları | 33 |
| [`Filed Contract/Serv. Discount`](#filed-contractserv-discount) | Dosyalanan sözleşmenin servis iskontoları | 7 |
| [`Filed Contract Service Hour`](#filed-contract-service-hour) | Dosyalanan sözleşmenin servis saatleri | 8 |
| [`Filed Serv. Contract Cmt. Line`](#filed-serv-contract-cmt-line) | Dosyalanan sözleşmenin yorumları | 9 |
| [`Fault Area/Symptom Code`](#fault-areasymptom-code) | Arıza bölgesi ve belirti kodları (IRIS) | 3 |
| [`Fault/Resol. Cod. Relationship`](#faultresol-cod-relationship) | Arıza ve çözüm kodlarının birlikte görülme sıklığı | 8 |
| [`Serv. Price Group Setup`](#serv-price-group-setup) | Servis fiyat grubunun müşteri grubuna göre ayarları | 10 |
| [`Serv. Price Adjustment Detail`](#serv-price-adjustment-detail) | Servis fiyat düzeltmesinin kapsadığı satırlar | 6 |
| [`Service Line Price Adjmt.`](#service-line-price-adjmt) | Servis satırına uygulanacak fiyat düzeltmesi | 25 |
| [`Service Document Register`](#service-document-register) | Sözleşme ve siparişten oluşan servis belgeleri | 9 |
| [`Service Status Priority Setup`](#service-status-priority-setup) | Servis siparişi durumlarının önceliği | 2 |
| [`Standard Service Code`](#standard-service-code) | Tekrar kullanılan servis satırı kümeleri | 3 |
| [`Standard Service Line`](#standard-service-line) | Tekrar kullanılan servis satırları | 12 |
| [`Standard Service Item Gr. Code`](#standard-service-item-gr-code) | Servis ürünü grubuna bağlı standart servis kümeleri | 3 |
| [`Service Email Queue`](#service-email-queue) | Müşteriye gönderilecek servis bildirimleri | 11 |
| [`Resource Location`](#resource-location) | Kaynakların bulunduğu lokasyonlar | 5 |
| [`Resource Service Zone`](#resource-service-zone) | Kaynakların servis bölgeleri | 4 |
| [`Work-Hour Template`](#work-hour-template) | Haftalık çalışma saati şablonları | 10 |
| [`Troubleshooting Setup`](#troubleshooting-setup) | Stok ve servis ürününe bağlı sorun giderme rehberleri | 4 |

## Service Header

Açık servis belgesi başlıkları: teklif, sipariş, fatura, alacak dekontu

> Tablo numarası 5900. SQL adı: Business Central'da `[ŞİRKET ADI$Service Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Service Header]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`; Field Service Integration `$1ba1031e-eae9-4f20-b9d2-d19b6d1e3f29`.

**Birincil anahtar:** `Document Type`, `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document Type` | Enum |  | Belge türü (0 Teklif, 1 Sipariş, 2 Fatura, 3 Alacak dekontu) | 1 |
| `Customer No.` | Code | 20 | Müşteri numarası | 2 |
| `No.` | Code | 20 | Numara | 3 |
| `Bill-to Customer No.` | Code | 20 | Fatura kesilen müşteri numarası | 4 |
| `Bill-to Name` | Text | 100 | Fatura müşterisi: ad | 5 |
| `Bill-to Name 2` | Text | 50 | Fatura müşterisi: adın devamı | 6 |
| `Bill-to Address` | Text | 100 | Fatura müşterisi: adres | 7 |
| `Bill-to Address 2` | Text | 50 | Fatura müşterisi: adresin devamı | 8 |
| `Bill-to City` | Text | 30 | Fatura müşterisi: il/ilçe | 9 |
| `Bill-to Contact` | Text | 100 | Fatura müşterisi: ilgili kişi | 10 |
| `Your Reference` | Text | 35 | Karşı tarafın referansı | 11 |
| `Ship-to Code` | Code | 10 | Sevk adresi kodu | 12 |
| `Ship-to Name` | Text | 100 | Sevk adresi: ad | 13 |
| `Ship-to Name 2` | Text | 50 | Sevk adresi: adın devamı | 14 |
| `Ship-to Address` | Text | 100 | Sevk adresi: adres | 15 |
| `Ship-to Address 2` | Text | 50 | Sevk adresi: adresin devamı | 16 |
| `Ship-to City` | Text | 30 | Sevk adresi: il/ilçe | 17 |
| `Ship-to Contact` | Text | 100 | Sevk adresi: ilgili kişi | 18 |
| `Order Date` | Date |  | Sipariş tarihi | 19 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 20 |
| `Posting Description` | Text | 100 | Kayıt açıklaması | 22 |
| `Payment Terms Code` | Code | 10 | Ödeme koşulu kodu | 23 |
| `Due Date` | Date |  | Vade tarihi | 24 |
| `Payment Discount %` | Decimal |  | Peşin ödeme iskontosu (%) | 25 |
| `Pmt. Discount Date` | Date |  | Peşin ödeme iskontosu tarihi | 26 |
| `Shipment Method Code` | Code | 10 | Teslim şekli kodu | 27 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 28 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 29 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 30 |
| `Customer Posting Group` | Code | 20 | Müşteri muhasebe grubu | 31 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 32 |
| `Currency Factor` | Decimal |  | Kur çarpanı (döviz tutarı / yerel tutar) | 33 |
| `Customer Price Group` | Code | 10 | Müşteri fiyat grubu | 34 |
| `Prices Including VAT` | Boolean |  | Fiyatlar KDV dahil | 35 |
| `Invoice Disc. Code` | Code | 20 | Fatura iskontosu kodu | 37 |
| `Customer Disc. Group` | Code | 20 | Müşteri iskonto grubu | 40 |
| `Language Code` | Code | 10 | Dil kodu | 41 |
| `Format Region` | Text | 80 | Sayı ve tarih biçimi bölgesi | 42 |
| `Salesperson Code` | Code | 20 | Satış temsilcisi kodu | 43 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Service Comment Line | 46 |
| `No. Printed` | Integer |  | Yazdırılma sayısı | 47 |
| `Applies-to Doc. Type` | Enum |  | Kapatılacak belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 52 |
| `Applies-to Doc. No.` | Code | 20 | Kapatılacak belge numarası | 53 |
| `Bal. Account No.` | Code | 20 | Karşı hesap numarası | 55 |
| `Amount` | Decimal |  | Tutar; FlowField, SQL'de yok, kaynağı Service Line | 60 |
| `Amount Including VAT` | Decimal |  | KDV dahil tutar; FlowField, SQL'de yok, kaynağı Service Line | 61 |
| `Shipping No.` | Code | 20 | Oluşacak sevkiyat numarası | 62 |
| `Posting No.` | Code | 20 | Oluşacak kayıtlı belge numarası | 63 |
| `Last Shipping No.` | Code | 20 | Son sevkiyat numarası | 64 |
| `Last Posting No.` | Code | 20 | Son kayıtlı belge numarası | 65 |
| `VAT Registration No.` | Text | 20 | Vergi kimlik numarası (KDV sicil no) | 70 |
| `Combine Shipments` | Boolean |  | Sevkiyatlar tek faturada birleştirilsin | 71 |
| `Reason Code` | Code | 10 | Neden kodu | 73 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 74 |
| `EU 3-Party Trade` | Boolean |  | AB üçlü ticareti | 75 |
| `Transaction Type` | Code | 10 | İşlem türü (Intrastat) | 76 |
| `Transport Method` | Code | 10 | Taşıma yöntemi (Intrastat) | 77 |
| `VAT Country/Region Code` | Code | 10 | KDV ülke/bölge kodu | 78 |
| `Name` | Text | 100 | Ad | 79 |
| `Name 2` | Text | 50 | Adın devamı | 80 |
| `Address` | Text | 100 | Adres | 81 |
| `Address 2` | Text | 50 | Adresin devamı | 82 |
| `City` | Text | 30 | İl/ilçe | 83 |
| `Contact Name` | Text | 100 | İlgili kişi adı | 84 |
| `Bill-to Post Code` | Code | 20 | Fatura müşterisi: posta kodu | 85 |
| `Bill-to County` | Text | 30 | Fatura müşterisi: bölge/eyalet | 86 |
| `Bill-to Country/Region Code` | Code | 10 | Fatura müşterisi: ülke/bölge kodu | 87 |
| `Post Code` | Code | 20 | Posta kodu | 88 |
| `County` | Text | 30 | Bölge/eyalet | 89 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 90 |
| `Ship-to Post Code` | Code | 20 | Sevk adresi: posta kodu | 91 |
| `Ship-to County` | Text | 30 | Sevk adresi: bölge/eyalet | 92 |
| `Ship-to Country/Region Code` | Code | 10 | Sevk adresi: ülke/bölge kodu | 93 |
| `Bal. Account Type` | Enum |  | Karşı hesap türü (0 Ana hesap, 1 Banka hesabı) | 94 |
| `Exit Point` | Code | 10 | Çıkış noktası | 97 |
| `Correction` | Boolean |  | Düzeltme kaydı (borç/alacak eksi tutarla) | 98 |
| `Document Date` | Date |  | Belge tarihi | 99 |
| `External Document No.` | Code | 35 | Dış belge numarası | 100 |
| `Area` | Code | 10 | Alan (Intrastat) | 101 |
| `Transaction Specification` | Code | 10 | İşlem ayrıntısı (Intrastat) | 102 |
| `Payment Method Code` | Code | 10 | Ödeme yöntemi kodu | 104 |
| `Shipping Agent Code` | Code | 10 | Nakliyeci kodu | 105 |
| `No. Series` | Code | 20 | Numara serisi | 107 |
| `Posting No. Series` | Code | 20 | Kayıt numara serisi | 108 |
| `Shipping No. Series` | Code | 20 | Sevkiyat numara serisi | 109 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 114 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi | 115 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 116 |
| `Reserve` | Enum |  | Rezervasyon ayarı (0 Hiçbir zaman, 1 İsteğe bağlı, 2 Her zaman) | 117 |
| `Applies-to ID` | Code | 50 | Kapama işareti (aynı değeri taşıyan kayıtlar birlikte kapatılır) | 118 |
| `VAT Base Discount %` | Decimal |  | KDV matrahı iskontosu (%) | 119 |
| `Status` | Enum |  | Durum (0 Bekliyor, 1 İşlemde, 2 Bitti, 3 Beklemede) | 120 |
| `Invoice Discount Calculation` | Option |  | Fatura iskontosu hesaplama türü (0 Yok, 1 Yüzde, 2 Tutar) | 121 |
| `Invoice Discount Value` | Decimal |  | Fatura iskontosu değeri | 122 |
| `Company Bank Account Code` | Code | 20 | Şirketin banka hesabı kodu | 129 |
| `Release Status` | Enum |  | Serbest bırakma durumu (0 Açık, 1 Sevke hazır) | 130 |
| `VAT Reporting Date` | Date |  | KDV raporlama tarihi | 131 |
| `Incoming Document Entry No.` | Integer |  | Gelen belge kayıt numarası | 165 |
| `Tax System Type` | Enum |  | Vergi sistemi (0 KDV, 1 Satış vergisi) | 176 |
| `Journal Templ. Name` | Code | 10 | Günlük şablonu adı | 178 |
| `Work Description` | Blob |  | İş açıklaması | 200 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Direct Debit Mandate ID` | Code | 35 | Otomatik tahsilat talimatı numarası | 1200 |
| `No. of Archived Versions` | Integer |  | Arşivlenen sürüm sayısı; FlowField, SQL'de yok, kaynağı Service Header Archive | 5043 |
| `Doc. No. Occurrence` | Integer |  | Belge numarasının kaçıncı kullanımı | 5048 |
| `Contact No.` | Code | 20 | İlgili kişi numarası | 5052 |
| `Bill-to Contact No.` | Code | 20 | Fatura kesilen ilgili kişi numarası | 5053 |
| `Responsibility Center` | Code | 10 | Sorumluluk merkezi | 5700 |
| `Shipping Advice` | Enum |  | Sevk şekli (0 Kısmi, 1 Tam) | 5750 |
| `Completely Shipped` | Boolean |  | Tamamı sevk edildi; FlowField, SQL'de yok, kaynağı Service Line | 5752 |
| `Location Filter` | Code | 10 | Lokasyon süzgeci; FlowFilter, SQL'de yok | 5754 |
| `Shipping Time` | DateFormula |  | Nakliye süresi | 5792 |
| `Shipping Agent Service Code` | Code | 10 | Nakliyeci hizmet kodu | 5794 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 5796 |
| `Description` | Text | 100 | Açıklama | 5902 |
| `Service Order Type` | Code | 10 | Servis siparişi türü | 5904 |
| `Link Service to Service Item` | Boolean |  | Servisi servis ürününe bağla | 5905 |
| `Priority` | Enum |  | Öncelik (0 Düşük, 1 Orta, 2 Yüksek) | 5907 |
| `Allocated Hours` | Decimal |  | Ayrılan saat; FlowField, SQL'de yok, kaynağı Service Order Allocation | 5911 |
| `Phone No.` | Text | 30 | Telefon | 5915 |
| `E-Mail` | Text | 80 | E-posta | 5916 |
| `Phone No. 2` | Text | 30 | İkinci telefon | 5917 |
| `Fax No.` | Text | 30 | Faks | 5918 |
| `No. of Unallocated Items` | Integer |  | Atanmamış ürün sayısı; FlowField, SQL'de yok, kaynağı Service Item Line | 5921 |
| `Order Time` | Time |  | Sipariş saati | 5923 |
| `Default Response Time (Hours)` | Decimal |  | Varsayılan yanıt süresi (saat) | 5924 |
| `Actual Response Time (Hours)` | Decimal |  | Gerçekleşen yanıt süresi (saat) | 5925 |
| `Service Time (Hours)` | Decimal |  | Servis süresi (saat) | 5926 |
| `Response Date` | Date |  | Yanıt tarihi | 5927 |
| `Response Time` | Time |  | Yanıt saati | 5928 |
| `Starting Date` | Date |  | Başlangıç tarihi | 5929 |
| `Starting Time` | Time |  | Başlangıç saati | 5930 |
| `Finishing Date` | Date |  | Bitiş tarihi | 5931 |
| `Finishing Time` | Time |  | Bitiş saati | 5932 |
| `Contract Serv. Hours Exist` | Boolean |  | Sözleşmede servis saati var; FlowField, SQL'de yok, kaynağı Service Hour | 5933 |
| `Reallocation Needed` | Boolean |  | Yeniden atama gerekli; FlowField, SQL'de yok, kaynağı Service Order Allocation | 5934 |
| `Notify Customer` | Option |  | Müşteri bilgilendirme yolu (0 Hayır, 1 1. telefonla, 2 2. telefonla, 3 Faksla, 4 E-postayla) | 5936 |
| `Max. Labor Unit Price` | Decimal |  | En yüksek işçilik birim fiyatı | 5937 |
| `Warning Status` | Option |  | Uyarı durumu (0 boş, 1 Birinci uyarı, 2 İkinci uyarı, 3 Üçüncü uyarı) | 5938 |
| `No. of Allocations` | Integer |  | Atama sayısı; FlowField, SQL'de yok, kaynağı Service Order Allocation | 5939 |
| `Contract No.` | Code | 20 | Sözleşme numarası | 5940 |
| `Type Filter` | Option |  | Tür süzgeci (0 boş, 1 Kaynak, 2 Stok, 3 Servis maliyeti, 4 Servis sözleşmesi); FlowFilter, SQL'de yok | 5951 |
| `Customer Filter` | Code | 20 | Müşteri süzgeci; FlowFilter, SQL'de yok | 5952 |
| `Resource Filter` | Code | 20 | Kaynak süzgeci; FlowFilter, SQL'de yok | 5953 |
| `Contract Filter` | Code | 20 | Sözleşme süzgeci; FlowFilter, SQL'de yok | 5954 |
| `Ship-to Fax No.` | Text | 30 | Sevk adresi: faks | 5955 |
| `Ship-to E-Mail` | Text | 80 | Sevk adresi: e-posta | 5956 |
| `Resource Group Filter` | Code | 20 | Kaynak grubu süzgeci; FlowFilter, SQL'de yok | 5957 |
| `Ship-to Phone` | Text | 30 | Sevk adresi: telefon | 5958 |
| `Ship-to Phone 2` | Text | 30 | Sevk adresi: ikinci telefon | 5959 |
| `Service Zone Filter` | Code | 10 | Servis bölgesi süzgeci; FlowFilter, SQL'de yok | 5966 |
| `Service Zone Code` | Code | 10 | Servis bölgesi kodu | 5968 |
| `Expected Finishing Date` | Date |  | Beklenen bitiş tarihi | 5981 |
| `Price Calculation Method` | Enum |  | Fiyat hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7000 |
| `Allow Line Disc.` | Boolean |  | Satır iskontosuna izin ver | 7001 |
| `Assigned User ID` | Code | 50 | Atanan kullanıcı | 9000 |
| `Quote No.` | Code | 20 | Teklif numarası | 9001 |
| `Sustainability Lines Exist` | Boolean |  | Sürdürülebilirlik satırı var; FlowField, SQL'de yok, kaynağı Service Line; Sustainability eklentisi | 6210 |
| `Total CO2e` | Decimal |  | Toplam CO2 eşdeğeri; FlowField, SQL'de yok, kaynağı Service Line; Sustainability eklentisi | 6211 |
| `Posted Total CO2e` | Decimal |  | Kaydedilmiş toplam CO2 eşdeğeri; FlowField, SQL'de yok, kaynağı Service Line; Sustainability eklentisi | 6212 |
| `Applicable For Serv. Decl.` | Boolean |  | Hizmet beyanına girer; Service Declaration eklentisi | 5010 |
| `Coupled to FS` | Boolean |  | Field Service kaydıyla eşlendi; FlowField, SQL'de yok, kaynağı CRM Integration Record; Field Service Integration eklentisi | 12001 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Bill-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Bill-to Country/Region Code = '' iken |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Code ile eşleşir; Customer No. = Customer No. |
| `Ship-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Ship-to Country/Region Code = '' iken |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Code ile eşleşir |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Code ile eşleşir |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Customer Posting Group` | [`Customer Posting Group`](02-musteri.md#customer-posting-group) | Code ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Code ile eşleşir |
| `Customer Disc. Group` | [`Customer Discount Group`](07-fiyat.md#customer-discount-group) | Code ile eşleşir |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |
| `Salesperson Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Code ile eşleşir |
| `Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Bal. Account Type = G/L Account iken |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Bal. Account Type = Bank Account iken |
| `Last Shipping No.` | [`Service Shipment Header`](#service-shipment-header) | No. ile eşleşir |
| `Last Posting No.` | [`Service Invoice Header`](#service-invoice-header) | No. ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Code ile eşleşir |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Code ile eşleşir |
| `VAT Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Country/Region Code = '' iken |
| `Bill-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir; Bill-to Country/Region Code = '' iken |
| `Bill-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir; Country/Region Code = '' iken |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Ship-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir; Ship-to Country/Region Code = '' iken |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Code ile eşleşir |
| `Area` | [`Area`](20-genel.md#area) | Code ile eşleşir |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Code ile eşleşir |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Code ile eşleşir |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Shipping No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `Company Bank Account Code` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Currency Code = Currency Code |
| `Incoming Document Entry No.` | [`Incoming Document`](21-sistem.md#incoming-document) | Entry No. ile eşleşir |
| `Journal Templ. Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Name ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Direct Debit Mandate ID` | [`SEPA Direct Debit Mandate`](04-banka-odeme.md#sepa-direct-debit-mandate) | ID ile eşleşir; Customer No. = Bill-to Customer No. |
| `Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Bill-to Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Code ile eşleşir; Shipping Agent Code = Shipping Agent Code |
| `Service Order Type` | [`Service Order Type`](#service-order-type) | Code ile eşleşir |
| `Contract No.` | [`Service Contract Header`](#service-contract-header) | Contract No. ile eşleşir; Customer No. = Customer No.; Ship-to Code = Ship-to Code; Bill-to Customer No. = Bill-to Customer No. |
| `Service Zone Code` | [`Service Zone`](#service-zone) | Code ile eşleşir |
| `Assigned User ID` | [`User Setup`](21-sistem.md#user-setup) | User ID ile eşleşir |

## Service Item Line

Servis siparişindeki servis ürünleri

> Tablo numarası 5901. SQL adı: Business Central'da `[ŞİRKET ADI$Service Item Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Service Item Line]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Field Service Integration `$1ba1031e-eae9-4f20-b9d2-d19b6d1e3f29`.

**Birincil anahtar:** `Document Type`, `Document No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document No.` | Code | 20 | Belge numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Service Item No.` | Code | 20 | Servis ürünü numarası | 3 |
| `Service Item Group Code` | Code | 10 | Servis ürünü grubu kodu | 4 |
| `Item No.` | Code | 20 | Stok numarası | 5 |
| `Serial No.` | Code | 50 | Seri numarası | 6 |
| `Description` | Text | 100 | Açıklama | 7 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 8 |
| `Repair Status Code` | Code | 10 | Onarım durumu kodu | 9 |
| `Priority` | Enum |  | Öncelik (0 Düşük, 1 Orta, 2 Yüksek) | 10 |
| `Response Time (Hours)` | Decimal |  | Yanıt süresi (saat) | 11 |
| `Response Date` | Date |  | Yanıt tarihi | 12 |
| `Response Time` | Time |  | Yanıt saati | 13 |
| `Starting Date` | Date |  | Başlangıç tarihi | 14 |
| `Starting Time` | Time |  | Başlangıç saati | 15 |
| `Finishing Date` | Date |  | Bitiş tarihi | 16 |
| `Finishing Time` | Time |  | Bitiş saati | 17 |
| `Service Shelf No.` | Code | 10 | Servis rafı numarası | 18 |
| `Warranty Starting Date (Parts)` | Date |  | Parça garantisi başlangıcı | 19 |
| `Warranty Ending Date (Parts)` | Date |  | Parça garantisi bitişi | 20 |
| `Warranty` | Boolean |  | Garanti | 21 |
| `Warranty % (Parts)` | Decimal |  | Parça garantisi oranı (%) | 22 |
| `Warranty % (Labor)` | Decimal |  | İşçilik garantisi oranı (%) | 23 |
| `Warranty Starting Date (Labor)` | Date |  | İşçilik garantisi başlangıcı | 24 |
| `Warranty Ending Date (Labor)` | Date |  | İşçilik garantisi bitişi | 25 |
| `Contract No.` | Code | 20 | Sözleşme numarası | 26 |
| `Location of Service Item` | Text | 30 | Servis ürününün bulunduğu yer; FlowField, SQL'de yok, kaynağı Service Item | 27 |
| `Loaner No.` | Code | 20 | Ödünç ürün numarası | 28 |
| `Vendor No.` | Code | 20 | Satıcı numarası | 29 |
| `Vendor Item No.` | Text | 50 | Satıcının ürün numarası | 30 |
| `Fault Reason Code` | Code | 10 | Arıza nedeni kodu | 31 |
| `Service Price Group Code` | Code | 10 | Servis fiyat grubu kodu | 32 |
| `Fault Area Code` | Code | 10 | Arıza bölgesi kodu | 33 |
| `Symptom Code` | Code | 10 | Belirti kodu | 34 |
| `Fault Code` | Code | 10 | Arıza kodu | 35 |
| `Resolution Code` | Code | 10 | Çözüm kodu | 36 |
| `Fault Comment` | Boolean |  | Arıza yorumu var; FlowField, SQL'de yok, kaynağı Service Comment Line | 37 |
| `Resolution Comment` | Boolean |  | Çözüm yorumu var; FlowField, SQL'de yok, kaynağı Service Comment Line | 38 |
| `Variant Code` | Code | 10 | Varyant kodu | 40 |
| `Service Item Loaner Comment` | Boolean |  | Ödünç ürün yorumu var; FlowField, SQL'de yok, kaynağı Service Comment Line | 41 |
| `Actual Response Time (Hours)` | Decimal |  | Gerçekleşen yanıt süresi (saat) | 42 |
| `Document Type` | Enum |  | Belge türü (0 Teklif, 1 Sipariş, 2 Fatura, 3 Alacak dekontu) | 43 |
| `Serv. Price Adjmt. Gr. Code` | Code | 10 | Servis fiyat düzeltme grubu kodu | 44 |
| `Adjustment Type` | Option |  | Fiyat düzeltme türü (0 Sabit, 1 En çok, 2 En az) | 45 |
| `Base Amount to Adjust` | Decimal |  | Düzeltilecek matrah | 46 |
| `No. of Active/Finished Allocs` | Integer |  | Etkin veya biten atama sayısı; FlowField, SQL'de yok, kaynağı Service Order Allocation | 60 |
| `No. of Allocations` | Integer |  | Atama sayısı; FlowField, SQL'de yok, kaynağı Service Order Allocation | 61 |
| `No. of Previous Services` | Integer |  | Önceki servis sayısı; FlowField, SQL'de yok, kaynağı Service Shipment Item Line | 62 |
| `Contract Line No.` | Integer |  | Sözleşme satır numarası | 63 |
| `Ship-to Code` | Code | 10 | Sevk adresi kodu | 64 |
| `Customer No.` | Code | 20 | Müşteri numarası | 65 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 91 |
| `Resource Filter` | Code | 20 | Kaynak süzgeci; FlowFilter, SQL'de yok | 92 |
| `Allocation Date Filter` | Date |  | Atama tarihi süzgeci; FlowFilter, SQL'de yok | 93 |
| `Repair Status Code Filter` | Code | 10 | Onarım durumu kodu süzgeci; FlowFilter, SQL'de yok | 94 |
| `Allocation Status Filter` | Option |  | Atama durumu süzgeci (0 Etkin değil, 1 Etkin, 2 Bitti, 3 İptal edildi, 4 Yeniden atama gerekli); FlowFilter, SQL'de yok | 96 |
| `Responsibility Center` | Code | 10 | Sorumluluk merkezi | 97 |
| `Service Order Filter` | Code | 20 | Servis siparişi süzgeci; FlowFilter, SQL'de yok | 98 |
| `Resource Group Filter` | Code | 20 | Kaynak grubu süzgeci; FlowFilter, SQL'de yok | 99 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 100 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 101 |
| `Release Status` | Enum |  | Serbest bırakma durumu (0 Açık, 1 Sevke hazır) | 130 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Total CO2e` | Decimal |  | Toplam CO2 eşdeğeri; FlowField, SQL'de yok, kaynağı Service Line; Sustainability eklentisi | 6210 |
| `Coupled to FS` | Boolean |  | Field Service kaydıyla eşlendi; FlowField, SQL'de yok, kaynağı CRM Integration Record; Field Service Integration eklentisi | 12000 |
| `FS Bookings` | Boolean |  | Field Service rezervasyonları; Field Service Integration eklentisi | 12001 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Document No.` | [`Service Header`](#service-header) | No. ile eşleşir; Document Type = Document Type |
| `Service Item No.` | [`Service Item`](#service-item) | No. ile eşleşir; Document Type ≠ Credit Memo iken |
| `Service Item Group Code` | [`Service Item Group`](#service-item-group) | Code ile eşleşir |
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Document Type ≠ Credit Memo iken |
| `Repair Status Code` | [`Repair Status`](#repair-status) | Code ile eşleşir |
| `Service Shelf No.` | [`Service Shelf`](#service-shelf) | No. ile eşleşir |
| `Contract No.` | [`Service Contract Header`](#service-contract-header) | Contract No. ile eşleşir |
| `Loaner No.` | [`Loaner`](#loaner) | No. ile eşleşir |
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Fault Reason Code` | [`Fault Reason Code`](#fault-reason-code) | Code ile eşleşir |
| `Service Price Group Code` | [`Service Price Group`](#service-price-group) | Code ile eşleşir |
| `Fault Area Code` | [`Fault Area`](#fault-area) | Code ile eşleşir |
| `Symptom Code` | [`Symptom Code`](#symptom-code) | Code ile eşleşir |
| `Fault Code` | [`Fault Code`](#fault-code) | Code ile eşleşir; Fault Area Code = Fault Area Code; Symptom Code = Symptom Code |
| `Resolution Code` | [`Resolution Code`](#resolution-code) | Code ile eşleşir |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Item No.; Document Type ≠ Credit Memo iken |
| `Serv. Price Adjmt. Gr. Code` | [`Service Price Adjustment Group`](#service-price-adjustment-group) | Code ile eşleşir |
| `Contract Line No.` | [`Service Contract Line`](#service-contract-line) | Line No. ile eşleşir; Contract No. = Contract No. |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Code ile eşleşir; Customer No. = Customer No. |
| `Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |

## Service Line

Servis belgesi satırları (parça, işçilik, masraf)

> Tablo numarası 5902. SQL adı: Business Central'da `[ŞİRKET ADI$Service Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Service Line]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`; Field Service Integration `$1ba1031e-eae9-4f20-b9d2-d19b6d1e3f29`.

**Birincil anahtar:** `Document Type`, `Document No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document Type` | Enum |  | Belge türü (0 Teklif, 1 Sipariş, 2 Fatura, 3 Alacak dekontu) | 1 |
| `Customer No.` | Code | 20 | Müşteri numarası | 2 |
| `Document No.` | Code | 20 | Belge numarası | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Type` | Enum |  | Tür (0 boş, 1 Stok, 2 Kaynak, 3 Maliyet, 4 Ana hesap) | 5 |
| `No.` | Code | 20 | Numara | 6 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 7 |
| `Posting Group` | Code | 20 | Muhasebe grubu | 8 |
| `Description` | Text | 100 | Açıklama | 11 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 12 |
| `Unit of Measure` | Text | 50 | Ölçü birimi | 13 |
| `Quantity` | Decimal |  | Miktar | 15 |
| `Outstanding Quantity` | Decimal |  | Açık (bekleyen) miktar | 16 |
| `Qty. to Invoice` | Decimal |  | Faturalanacak miktar | 17 |
| `Qty. to Ship` | Decimal |  | Sevk edilecek miktar | 18 |
| `Unit Price` | Decimal |  | Birim satış fiyatı | 22 |
| `Unit Cost (LCY)` | Decimal |  | Birim maliyet, yerel para biriminde | 23 |
| `VAT %` | Decimal |  | KDV oranı (%) | 25 |
| `Line Discount %` | Decimal |  | Satır iskontosu (%) | 27 |
| `Line Discount Amount` | Decimal |  | Satır iskontosu tutarı | 28 |
| `Amount` | Decimal |  | Tutar | 29 |
| `Amount Including VAT` | Decimal |  | KDV dahil tutar | 30 |
| `Allow Invoice Disc.` | Boolean |  | Fatura iskontosuna izin ver | 32 |
| `Gross Weight` | Decimal |  | Brüt ağırlık | 34 |
| `Net Weight` | Decimal |  | Net ağırlık | 35 |
| `Units per Parcel` | Decimal |  | Koli başına birim | 36 |
| `Unit Volume` | Decimal |  | Birim hacim | 37 |
| `Appl.-to Item Entry` | Integer |  | Kapatılacak stok hareketi numarası | 38 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 40 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 41 |
| `Customer Price Group` | Code | 10 | Müşteri fiyat grubu | 42 |
| `Job No.` | Code | 20 | Proje numarası | 45 |
| `Job Task No.` | Code | 20 | Proje görevi numarası | 46 |
| `Job Line Type` | Enum |  | Proje satır türü (0 boş, 1 Bütçe, 2 Faturalanabilir, 3 Bütçe ve faturalanabilir) | 47 |
| `Work Type Code` | Code | 10 | İş türü kodu | 52 |
| `Outstanding Amount` | Decimal |  | Açık (bekleyen) tutar | 57 |
| `Qty. Shipped Not Invoiced` | Decimal |  | Sevk edilip faturalanmayan miktar | 58 |
| `Shipped Not Invoiced` | Decimal |  | Sevk edilip faturalanmayan tutar | 59 |
| `Quantity Shipped` | Decimal |  | Sevk edilen miktar | 60 |
| `Quantity Invoiced` | Decimal |  | Faturalanan miktar | 61 |
| `Shipment No.` | Code | 20 | Sevkiyat numarası | 63 |
| `Shipment Line No.` | Integer |  | Sevkiyat satır numarası | 64 |
| `Order No.` | Code | 20 | Sipariş numarası | 65 |
| `Bill-to Customer No.` | Code | 20 | Fatura kesilen müşteri numarası | 68 |
| `Inv. Discount Amount` | Decimal |  | Fatura iskontosu tutarı | 69 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 74 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 75 |
| `VAT Calculation Type` | Enum |  | KDV hesaplama türü (0 Normal KDV, 1 Sorumlu sıfatıyla KDV, 2 Tamamı KDV, 3 Satış vergisi, 4 KDV'ye tabi değil) | 77 |
| `Transaction Type` | Code | 10 | İşlem türü (Intrastat) | 78 |
| `Transport Method` | Code | 10 | Taşıma yöntemi (Intrastat) | 79 |
| `Attached to Line No.` | Integer |  | Bağlı olduğu satır numarası | 80 |
| `Exit Point` | Code | 10 | Çıkış noktası | 81 |
| `Area` | Code | 10 | Alan (Intrastat) | 82 |
| `Transaction Specification` | Code | 10 | İşlem ayrıntısı (Intrastat) | 83 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 85 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi | 86 |
| `Tax Group Code` | Code | 20 | Satış vergisi grubu kodu | 87 |
| `VAT Clause Code` | Code | 20 | KDV açıklama maddesi kodu | 88 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 89 |
| `VAT Prod. Posting Group` | Code | 20 | KDV ürün muhasebe grubu | 90 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 91 |
| `Outstanding Amount (LCY)` | Decimal |  | Açık (bekleyen) tutar, yerel para biriminde | 92 |
| `Shipped Not Invoiced (LCY)` | Decimal |  | Sevk edilip faturalanmayan tutar, yerel para biriminde | 93 |
| `Reserved Quantity` | Decimal |  | Rezerve miktar; FlowField, SQL'de yok, kaynağı Reservation Entry | 95 |
| `Reserve` | Enum |  | Rezervasyon ayarı (0 Hiçbir zaman, 1 İsteğe bağlı, 2 Her zaman) | 96 |
| `VAT Base Amount` | Decimal |  | KDV matrahı | 99 |
| `Unit Cost` | Decimal |  | Birim maliyet | 100 |
| `System-Created Entry` | Boolean |  | Sistem tarafından oluşturuldu | 101 |
| `Line Amount` | Decimal |  | Satır tutarı | 103 |
| `VAT Difference` | Decimal |  | KDV farkı | 104 |
| `Inv. Disc. Amount to Invoice` | Decimal |  | Faturalanacak fatura iskontosu tutarı | 105 |
| `VAT Identifier` | Code | 20 | KDV tanımlayıcısı | 106 |
| `Pmt. Discount Amount` | Decimal |  | Peşin iskontosu tutarı | 145 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Time Sheet No.` | Code | 20 | Zaman çizelgesi numarası | 950 |
| `Time Sheet Line No.` | Integer |  | Zaman çizelgesi satır numarası | 951 |
| `Time Sheet Date` | Date |  | Zaman çizelgesi tarihi | 952 |
| `Job Planning Line No.` | Integer |  | Proje planlama satırı numarası | 1019 |
| `Job Remaining Qty.` | Decimal |  | Projede kalan miktar | 1030 |
| `Job Remaining Qty. (Base)` | Decimal |  | Projede kalan miktar (temel birimde) | 1031 |
| `Job Remaining Total Cost` | Decimal |  | Projede kalan toplam maliyet | 1032 |
| `Job Remaining Total Cost (LCY)` | Decimal |  | Projede kalan toplam maliyet, yerel para biriminde | 1033 |
| `Job Remaining Line Amount` | Decimal |  | Projede kalan satır tutarı | 1034 |
| `Variant Code` | Code | 10 | Varyant kodu | 5402 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 5403 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 5404 |
| `Planned` | Boolean |  | Planlandı | 5405 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 5407 |
| `Qty. Rounding Precision` | Decimal |  | Miktar yuvarlama hassasiyeti | 5408 |
| `Qty. Rounding Precision (Base)` | Decimal |  | Miktar yuvarlama hassasiyeti (temel birimde) | 5409 |
| `Quantity (Base)` | Decimal |  | Miktar (temel birimde) | 5415 |
| `Outstanding Qty. (Base)` | Decimal |  | Açık (bekleyen) miktar (temel birimde) | 5416 |
| `Qty. to Invoice (Base)` | Decimal |  | Faturalanacak miktar (temel birimde) | 5417 |
| `Qty. to Ship (Base)` | Decimal |  | Sevk edilecek miktar (temel birimde) | 5418 |
| `Qty. Shipped Not Invd. (Base)` | Decimal |  | Sevk edilip faturalanmayan miktar (temel birimde) | 5458 |
| `Qty. Shipped (Base)` | Decimal |  | Sevk edilen miktar (temel birimde) | 5460 |
| `Qty. Invoiced (Base)` | Decimal |  | Faturalanan miktar (temel birimde) | 5461 |
| `Reserved Qty. (Base)` | Decimal |  | Rezerve miktar (temel birimde); FlowField, SQL'de yok, kaynağı Reservation Entry | 5495 |
| `Responsibility Center` | Code | 10 | Sorumluluk merkezi | 5700 |
| `Substitution Available` | Boolean |  | İkamesi var; FlowField, SQL'de yok, kaynağı Item Substitution | 5702 |
| `Item Category Code` | Code | 20 | Stok kategorisi kodu | 5709 |
| `Nonstock` | Boolean |  | Katalog ürünü | 5710 |
| `Whse. Outstanding Qty. (Base)` | Decimal |  | Depo belgesinde bekleyen miktar (temel birimde); FlowField, SQL'de yok, kaynağı Warehouse Shipment Line | 5750 |
| `Item Reference No.` | Code | 50 | Ürün referans numarası | 5725 |
| `Item Reference Unit of Measure` | Code | 10 | Ürün referansının ölçü birimi | 5726 |
| `Item Reference Type` | Enum |  | Ürün referansı türü (0 boş, 1 Müşteri, 2 Satıcı, 3 Barkod) | 5727 |
| `Item Reference Type No.` | Code | 30 | Ürün referansı türünün numarası | 5728 |
| `Completely Shipped` | Boolean |  | Tamamı sevk edildi | 5752 |
| `Requested Delivery Date` | Date |  | İstenen teslim tarihi | 5790 |
| `Promised Delivery Date` | Date |  | Söz verilen teslim tarihi | 5791 |
| `Shipping Time` | DateFormula |  | Nakliye süresi | 5792 |
| `Planned Delivery Date` | Date |  | Planlanan teslim tarihi | 5794 |
| `Shipping Agent Code` | Code | 10 | Nakliyeci kodu | 5796 |
| `Shipping Agent Service Code` | Code | 10 | Nakliyeci hizmet kodu | 5797 |
| `Appl.-from Item Entry` | Integer |  | Kaynak stok hareketi numarası (iadede maliyet için) | 5811 |
| `Service Item No.` | Code | 20 | Servis ürünü numarası | 5902 |
| `Appl.-to Service Entry` | Integer |  | Kapatılacak servis hareketi numarası | 5903 |
| `Service Item Line No.` | Integer |  | Servis ürünü satır numarası | 5904 |
| `Service Item Serial No.` | Code | 50 | Servis ürününün seri numarası | 5905 |
| `Service Item Line Description` | Text | 100 | Servis ürünü satırının açıklaması; FlowField, SQL'de yok, kaynağı Service Item Line | 5906 |
| `Serv. Price Adjmt. Gr. Code` | Code | 10 | Servis fiyat düzeltme grubu kodu | 5907 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 5908 |
| `Order Date` | Date |  | Sipariş tarihi | 5909 |
| `Needed by Date` | Date |  | İhtiyaç tarihi | 5910 |
| `Ship-to Code` | Code | 10 | Sevk adresi kodu | 5916 |
| `Qty. to Consume` | Decimal |  | Tüketilecek miktar | 5917 |
| `Quantity Consumed` | Decimal |  | Tüketilen miktar | 5918 |
| `Qty. to Consume (Base)` | Decimal |  | Tüketilecek miktar (temel birimde) | 5919 |
| `Qty. Consumed (Base)` | Decimal |  | Tüketilen miktar (temel birimde) | 5920 |
| `Service Price Group Code` | Code | 10 | Servis fiyat grubu kodu | 5928 |
| `Fault Area Code` | Code | 10 | Arıza bölgesi kodu | 5929 |
| `Symptom Code` | Code | 10 | Belirti kodu | 5930 |
| `Fault Code` | Code | 10 | Arıza kodu | 5931 |
| `Resolution Code` | Code | 10 | Çözüm kodu | 5932 |
| `Exclude Warranty` | Boolean |  | Garanti dışı | 5933 |
| `Warranty` | Boolean |  | Garanti | 5934 |
| `Contract No.` | Code | 20 | Sözleşme numarası | 5936 |
| `Contract Disc. %` | Decimal |  | Sözleşme iskontosu (%) | 5938 |
| `Warranty Disc. %` | Decimal |  | Garanti iskontosu (%) | 5939 |
| `Component Line No.` | Integer |  | Bileşen satır numarası | 5965 |
| `Spare Part Action` | Option |  | Yedek parça işlemi (0 boş, 1 Kalıcı, 2 Geçici, 3 Bileşen değiştirildi, 4 Bileşen takıldı) | 5966 |
| `Fault Reason Code` | Code | 10 | Arıza nedeni kodu | 5967 |
| `Replaced Item No.` | Code | 20 | Değiştirilen parça numarası | 5968 |
| `Exclude Contract Discount` | Boolean |  | Sözleşme iskontosu uygulanmasın | 5969 |
| `Replaced Item Type` | Enum |  | Değiştirilen parça türü (0 boş, 1 Servis ürünü, 2 Stok) | 5970 |
| `Price Adjmt. Status` | Option |  | Fiyat düzeltme durumu (0 boş, 1 Düzeltildi, 2 Değiştirildi) | 5994 |
| `Line Discount Type` | Enum |  | Satır iskontosu türü (0 boş, 1 Garanti iskontosu, 2 Sözleşme iskontosu, 3 Satır iskontosu, 4 Elle) | 5997 |
| `Copy Components From` | Option |  | Bileşenlerin kopyalandığı kaynak (0 Yok, 1 Stok ürün ağacı, 2 Eski servis ürünü, 3 Seri numarasız eski servis ürünü) | 5999 |
| `Return Reason Code` | Code | 10 | İade nedeni kodu | 6608 |
| `Price Calculation Method` | Enum |  | Fiyat hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7000 |
| `Allow Line Disc.` | Boolean |  | Satır iskontosuna izin ver | 7001 |
| `Customer Disc. Group` | Code | 20 | Müşteri iskonto grubu | 7002 |
| `Qty. Picked` | Decimal |  | Toplanan miktar | 7300 |
| `Qty. Picked (Base)` | Decimal |  | Toplanan miktar (temel birimde) | 7301 |
| `Completely Picked` | Boolean |  | Tamamı toplandı | 7302 |
| `Pick Qty. (Base)` | Decimal |  | Toplama miktarı (temel birimde) | 7303 |
| `Sust. Account No.` | Code | 20 | Sürdürülebilirlik hesabı numarası; Sustainability eklentisi | 6210 |
| `Sust. Account Name` | Text | 100 | Sürdürülebilirlik hesabı adı; Sustainability eklentisi | 6211 |
| `Sust. Account Category` | Code | 20 | Sürdürülebilirlik hesabı kategorisi; Sustainability eklentisi | 6212 |
| `Sust. Account Subcategory` | Code | 20 | Sürdürülebilirlik hesabı alt kategorisi; Sustainability eklentisi | 6213 |
| `CO2e per Unit` | Decimal |  | Birim başına CO2 eşdeğeri; Sustainability eklentisi | 6214 |
| `Total CO2e` | Decimal |  | Toplam CO2 eşdeğeri; Sustainability eklentisi | 6215 |
| `Posted Total CO2e` | Decimal |  | Kaydedilmiş toplam CO2 eşdeğeri; Sustainability eklentisi | 6216 |
| `Service Transaction Type Code` | Code | 20 | Hizmet işlem türü kodu; Service Declaration eklentisi | 5010 |
| `Applicable For Serv. Decl.` | Boolean |  | Hizmet beyanına girer; Service Declaration eklentisi | 5011 |
| `Coupled to FS` | Boolean |  | Field Service kaydıyla eşlendi; FlowField, SQL'de yok, kaynağı CRM Integration Record; Field Service Integration eklentisi | 12001 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Document No.` | [`Service Header`](#service-header) | No. ile eşleşir; Document Type = Document Type |
| `No.` | [`Standard Text`](20-genel.md#standard-text) | Code ile eşleşir; Type = boş iken |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Type = G/L Account iken |
| `No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Type = Item iken; Document Type ≠ Credit Memo iken |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir; Type = Resource iken |
| `No.` | [`Service Cost`](#service-cost) | Code ile eşleşir; Type = Cost iken |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Posting Group` | [`Inventory Posting Group`](08-stok.md#inventory-posting-group) | Code ile eşleşir; Type = Item iken |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Code ile eşleşir |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | No. ile eşleşir |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Job Task No. ile eşleşir; Job No. = Job No. |
| `Work Type Code` | [`Work Type`](12-proje-kaynak.md#work-type) | Code ile eşleşir |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Code ile eşleşir |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Code ile eşleşir |
| `Attached to Line No.` | [`Service Line`](#service-line) | Line No. ile eşleşir; Document Type = Document Type; Document No. = Document No. |
| `Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Code ile eşleşir |
| `Area` | [`Area`](20-genel.md#area) | Code ile eşleşir |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Code ile eşleşir |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Code ile eşleşir |
| `VAT Clause Code` | [`VAT Clause`](17-kdv-vergi.md#vat-clause) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Code ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Time Sheet No.` | [`Time Sheet Header`](12-proje-kaynak.md#time-sheet-header) | No. ile eşleşir |
| `Time Sheet Line No.` | [`Time Sheet Line`](12-proje-kaynak.md#time-sheet-line) | Line No. ile eşleşir; Time Sheet No. = Time Sheet No. |
| `Time Sheet Date` | [`Time Sheet Detail`](12-proje-kaynak.md#time-sheet-detail) | Date ile eşleşir; Time Sheet No. = Time Sheet No.; Time Sheet Line No. = Time Sheet Line No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = No.; Type = Item iken; Document Type ≠ Credit Memo iken |
| `Bin Code` | [`Bin Content`](09-depo.md#bin-content) | Bin Code ile eşleşir; Location Code = Location Code; Item No. = No.; Variant Code = Variant Code; Document Type = Order | Invoice iken; Location Code ≠ '' iken; Type = Item iken |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code; Document Type = Credit Memo iken; Location Code ≠ '' iken; Type = Item iken |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Unit of Measure Code` | [`Resource Unit of Measure`](12-proje-kaynak.md#resource-unit-of-measure) | Code ile eşleşir; Resource No. = No.; Type = Resource iken |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Item Category Code` | [`Item Category`](08-stok.md#item-category) | Code ile eşleşir |
| `Item Reference Unit of Measure` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Code ile eşleşir |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Code ile eşleşir; Shipping Agent Code = Shipping Agent Code |
| `Service Item No.` | [`Service Item`](#service-item) | No. ile eşleşir; Document Type ≠ Credit Memo iken |
| `Service Item Line No.` | [`Service Item Line`](#service-item-line) | Line No. ile eşleşir; Document Type = Document Type; Document No. = Document No. |
| `Serv. Price Adjmt. Gr. Code` | [`Service Price Adjustment Group`](#service-price-adjustment-group) | Code ile eşleşir |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Code ile eşleşir; Customer No. = Customer No. |
| `Service Price Group Code` | [`Service Price Group`](#service-price-group) | Code ile eşleşir |
| `Fault Area Code` | [`Fault Area`](#fault-area) | Code ile eşleşir |
| `Symptom Code` | [`Symptom Code`](#symptom-code) | Code ile eşleşir |
| `Fault Code` | [`Fault Code`](#fault-code) | Code ile eşleşir; Fault Area Code = Fault Area Code; Symptom Code = Symptom Code |
| `Resolution Code` | [`Resolution Code`](#resolution-code) | Code ile eşleşir |
| `Contract No.` | [`Service Contract Header`](#service-contract-header) | Contract No. ile eşleşir |
| `Fault Reason Code` | [`Fault Reason Code`](#fault-reason-code) | Code ile eşleşir |
| `Replaced Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Replaced Item Type = Item iken |
| `Replaced Item No.` | [`Service Item`](#service-item) | No. ile eşleşir; Replaced Item Type = Service Item iken |
| `Return Reason Code` | [`Return Reason`](20-genel.md#return-reason) | Code ile eşleşir |
| `Customer Disc. Group` | [`Customer Discount Group`](07-fiyat.md#customer-discount-group) | Code ile eşleşir |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | No. ile eşleşir |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Code ile eşleşir |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Code ile eşleşir; Category Code = Sust. Account Category |
| `Service Transaction Type Code` | [`Service Transaction Type`](29-diger-eklentiler.md#service-transaction-type) | Code ile eşleşir |

## Service Shipment Header

Kaydedilmiş servis sevkiyatı başlıkları

> Tablo numarası 5990. SQL adı: Business Central'da `[ŞİRKET ADI$Service Shipment Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Service Shipment Header]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Customer No.` | Code | 20 | Müşteri numarası | 2 |
| `No.` | Code | 20 | Numara | 3 |
| `Bill-to Customer No.` | Code | 20 | Fatura kesilen müşteri numarası | 4 |
| `Bill-to Name` | Text | 100 | Fatura müşterisi: ad | 5 |
| `Bill-to Name 2` | Text | 50 | Fatura müşterisi: adın devamı | 6 |
| `Bill-to Address` | Text | 100 | Fatura müşterisi: adres | 7 |
| `Bill-to Address 2` | Text | 50 | Fatura müşterisi: adresin devamı | 8 |
| `Bill-to City` | Text | 30 | Fatura müşterisi: il/ilçe | 9 |
| `Bill-to Contact` | Text | 100 | Fatura müşterisi: ilgili kişi | 10 |
| `Your Reference` | Text | 35 | Karşı tarafın referansı | 11 |
| `Ship-to Code` | Code | 10 | Sevk adresi kodu | 12 |
| `Ship-to Name` | Text | 100 | Sevk adresi: ad | 13 |
| `Ship-to Name 2` | Text | 50 | Sevk adresi: adın devamı | 14 |
| `Ship-to Address` | Text | 100 | Sevk adresi: adres | 15 |
| `Ship-to Address 2` | Text | 50 | Sevk adresi: adresin devamı | 16 |
| `Ship-to City` | Text | 30 | Sevk adresi: il/ilçe | 17 |
| `Ship-to Contact` | Text | 100 | Sevk adresi: ilgili kişi | 18 |
| `Order Date` | Date |  | Sipariş tarihi | 19 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 20 |
| `Posting Description` | Text | 100 | Kayıt açıklaması | 22 |
| `Payment Terms Code` | Code | 10 | Ödeme koşulu kodu | 23 |
| `Due Date` | Date |  | Vade tarihi | 24 |
| `Payment Discount %` | Decimal |  | Peşin ödeme iskontosu (%) | 25 |
| `Pmt. Discount Date` | Date |  | Peşin ödeme iskontosu tarihi | 26 |
| `Shipment Method Code` | Code | 10 | Teslim şekli kodu | 27 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 28 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 29 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 30 |
| `Customer Posting Group` | Code | 20 | Müşteri muhasebe grubu | 31 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 32 |
| `Currency Factor` | Decimal |  | Kur çarpanı (döviz tutarı / yerel tutar) | 33 |
| `Customer Price Group` | Code | 10 | Müşteri fiyat grubu | 34 |
| `Prices Including VAT` | Boolean |  | Fiyatlar KDV dahil | 35 |
| `Invoice Disc. Code` | Code | 20 | Fatura iskontosu kodu | 37 |
| `Customer Disc. Group` | Code | 20 | Müşteri iskonto grubu | 40 |
| `Language Code` | Code | 10 | Dil kodu | 41 |
| `Format Region` | Text | 80 | Sayı ve tarih biçimi bölgesi | 42 |
| `Salesperson Code` | Code | 20 | Satış temsilcisi kodu | 43 |
| `Order No.` | Code | 20 | Sipariş numarası | 44 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Service Comment Line | 46 |
| `No. Printed` | Integer |  | Yazdırılma sayısı | 47 |
| `Applies-to Doc. Type` | Enum |  | Kapatılacak belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 52 |
| `Applies-to Doc. No.` | Code | 20 | Kapatılacak belge numarası | 53 |
| `Bal. Account No.` | Code | 20 | Karşı hesap numarası | 55 |
| `VAT Registration No.` | Text | 20 | Vergi kimlik numarası (KDV sicil no) | 70 |
| `Reason Code` | Code | 10 | Neden kodu | 73 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 74 |
| `EU 3-Party Trade` | Boolean |  | AB üçlü ticareti | 75 |
| `Transaction Type` | Code | 10 | İşlem türü (Intrastat) | 76 |
| `Transport Method` | Code | 10 | Taşıma yöntemi (Intrastat) | 77 |
| `VAT Country/Region Code` | Code | 10 | KDV ülke/bölge kodu | 78 |
| `Name` | Text | 100 | Ad | 79 |
| `Name 2` | Text | 50 | Adın devamı | 80 |
| `Address` | Text | 100 | Adres | 81 |
| `Address 2` | Text | 50 | Adresin devamı | 82 |
| `City` | Text | 30 | İl/ilçe | 83 |
| `Contact Name` | Text | 100 | İlgili kişi adı | 84 |
| `Bill-to Post Code` | Code | 20 | Fatura müşterisi: posta kodu | 85 |
| `Bill-to County` | Text | 30 | Fatura müşterisi: bölge/eyalet | 86 |
| `Bill-to Country/Region Code` | Code | 10 | Fatura müşterisi: ülke/bölge kodu | 87 |
| `Post Code` | Code | 20 | Posta kodu | 88 |
| `County` | Text | 30 | Bölge/eyalet | 89 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 90 |
| `Ship-to Post Code` | Code | 20 | Sevk adresi: posta kodu | 91 |
| `Ship-to County` | Text | 30 | Sevk adresi: bölge/eyalet | 92 |
| `Ship-to Country/Region Code` | Code | 10 | Sevk adresi: ülke/bölge kodu | 93 |
| `Bal. Account Type` | Enum |  | Karşı hesap türü (0 Ana hesap, 1 Banka hesabı) | 94 |
| `Exit Point` | Code | 10 | Çıkış noktası | 97 |
| `Correction` | Boolean |  | Düzeltme kaydı (borç/alacak eksi tutarla) | 98 |
| `Document Date` | Date |  | Belge tarihi | 99 |
| `External Document No.` | Code | 35 | Dış belge numarası | 100 |
| `Area` | Code | 10 | Alan (Intrastat) | 101 |
| `Transaction Specification` | Code | 10 | İşlem ayrıntısı (Intrastat) | 102 |
| `Payment Method Code` | Code | 10 | Ödeme yöntemi kodu | 104 |
| `Shipping Agent Code` | Code | 10 | Nakliyeci kodu | 105 |
| `No. Series` | Code | 20 | Numara serisi | 109 |
| `Order No. Series` | Code | 20 | Sipariş numara serisi | 110 |
| `User ID` | Code | 50 | Kullanıcı | 112 |
| `Source Code` | Code | 10 | Kaynak kodu | 113 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 114 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi | 115 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 116 |
| `VAT Base Discount %` | Decimal |  | KDV matrahı iskontosu (%) | 119 |
| `Company Bank Account Code` | Code | 20 | Şirketin banka hesabı kodu | 129 |
| `Work Description` | Blob |  | İş açıklaması | 200 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Contact No.` | Code | 20 | İlgili kişi numarası | 5052 |
| `Bill-to Contact No.` | Code | 20 | Fatura kesilen ilgili kişi numarası | 5053 |
| `Responsibility Center` | Code | 10 | Sorumluluk merkezi | 5700 |
| `Shipping Agent Service Code` | Code | 10 | Nakliyeci hizmet kodu | 5794 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 5796 |
| `Description` | Text | 100 | Açıklama | 5902 |
| `Service Order Type` | Code | 10 | Servis siparişi türü | 5904 |
| `Link Service to Service Item` | Boolean |  | Servisi servis ürününe bağla | 5905 |
| `Priority` | Option |  | Öncelik (0 Düşük, 1 Orta, 2 Yüksek) | 5907 |
| `Allocated Hours` | Decimal |  | Ayrılan saat; FlowField, SQL'de yok, kaynağı Service Order Allocation | 5911 |
| `Phone No.` | Text | 30 | Telefon | 5915 |
| `E-Mail` | Text | 80 | E-posta | 5916 |
| `Phone No. 2` | Text | 30 | İkinci telefon | 5917 |
| `Fax No.` | Text | 30 | Faks | 5918 |
| `No. of Unallocated Items` | Integer |  | Atanmamış ürün sayısı; FlowField, SQL'de yok, kaynağı Service Item Line | 5921 |
| `Order Time` | Time |  | Sipariş saati | 5923 |
| `Default Response Time (Hours)` | Decimal |  | Varsayılan yanıt süresi (saat) | 5924 |
| `Actual Response Time (Hours)` | Decimal |  | Gerçekleşen yanıt süresi (saat) | 5925 |
| `Service Time (Hours)` | Decimal |  | Servis süresi (saat) | 5926 |
| `Response Date` | Date |  | Yanıt tarihi | 5927 |
| `Response Time` | Time |  | Yanıt saati | 5928 |
| `Starting Date` | Date |  | Başlangıç tarihi | 5929 |
| `Starting Time` | Time |  | Başlangıç saati | 5930 |
| `Finishing Date` | Date |  | Bitiş tarihi | 5931 |
| `Finishing Time` | Time |  | Bitiş saati | 5932 |
| `Contract Serv. Hours Exist` | Boolean |  | Sözleşmede servis saati var; FlowField, SQL'de yok, kaynağı Service Hour | 5933 |
| `Reallocation Needed` | Boolean |  | Yeniden atama gerekli; FlowField, SQL'de yok, kaynağı Service Order Allocation | 5934 |
| `Notify Customer` | Option |  | Müşteri bilgilendirme yolu (0 Hayır, 1 1. telefonla, 2 2. telefonla, 3 Faksla, 4 E-postayla) | 5936 |
| `Max. Labor Unit Price` | Decimal |  | En yüksek işçilik birim fiyatı | 5937 |
| `Warning Status` | Option |  | Uyarı durumu (0 boş, 1 Birinci uyarı, 2 İkinci uyarı, 3 Üçüncü uyarı) | 5938 |
| `No. of Allocations` | Integer |  | Atama sayısı; FlowField, SQL'de yok, kaynağı Service Order Allocation | 5939 |
| `Contract No.` | Code | 20 | Sözleşme numarası | 5940 |
| `Type Filter` | Option |  | Tür süzgeci (0 boş, 1 Kaynak, 2 Stok, 3 Servis maliyeti, 4 Servis sözleşmesi); FlowFilter, SQL'de yok | 5951 |
| `Customer Filter` | Code | 20 | Müşteri süzgeci; FlowFilter, SQL'de yok | 5952 |
| `Resource Filter` | Code | 20 | Kaynak süzgeci; FlowFilter, SQL'de yok | 5953 |
| `Contract Filter` | Code | 20 | Sözleşme süzgeci; FlowFilter, SQL'de yok | 5954 |
| `Ship-to Fax No.` | Text | 30 | Sevk adresi: faks | 5955 |
| `Ship-to E-Mail` | Text | 80 | Sevk adresi: e-posta | 5956 |
| `Resource Group Filter` | Code | 20 | Kaynak grubu süzgeci; FlowFilter, SQL'de yok | 5957 |
| `Ship-to Phone` | Text | 30 | Sevk adresi: telefon | 5958 |
| `Ship-to Phone 2` | Text | 30 | Sevk adresi: ikinci telefon | 5959 |
| `Service Zone Filter` | Code | 10 | Servis bölgesi süzgeci; FlowFilter, SQL'de yok | 5966 |
| `Service Zone Code` | Code | 10 | Servis bölgesi kodu | 5968 |
| `Expected Finishing Date` | Date |  | Beklenen bitiş tarihi | 5981 |
| `Price Calculation Method` | Enum |  | Fiyat hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7000 |
| `Allow Line Disc.` | Boolean |  | Satır iskontosuna izin ver | 7001 |
| `Quote No.` | Code | 20 | Teklif numarası | 9001 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Bill-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Code ile eşleşir; Customer No. = Customer No. |
| `Ship-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Code ile eşleşir |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Code ile eşleşir |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Customer Posting Group` | [`Customer Posting Group`](02-musteri.md#customer-posting-group) | Code ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Code ile eşleşir |
| `Customer Disc. Group` | [`Customer Discount Group`](07-fiyat.md#customer-discount-group) | Code ile eşleşir |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |
| `Salesperson Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Code ile eşleşir |
| `Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Bal. Account Type = G/L Account iken |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Bal. Account Type = Bank Account iken |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Code ile eşleşir |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Code ile eşleşir |
| `VAT Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir |
| `Bill-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir |
| `Bill-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Ship-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Code ile eşleşir |
| `Area` | [`Area`](20-genel.md#area) | Code ile eşleşir |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Code ile eşleşir |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Code ile eşleşir |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Order No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `Company Bank Account Code` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Currency Code = Currency Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Bill-to Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Code ile eşleşir; Shipping Agent Code = Shipping Agent Code |
| `Service Order Type` | [`Service Order Type`](#service-order-type) | Code ile eşleşir |
| `Contract No.` | [`Service Contract Header`](#service-contract-header) | Contract No. ile eşleşir; Customer No. = Customer No.; Ship-to Code = Ship-to Code; Bill-to Customer No. = Bill-to Customer No. |
| `Service Zone Code` | [`Service Zone`](#service-zone) | Code ile eşleşir |

## Service Shipment Item Line

Kaydedilmiş servis sevkiyatındaki servis ürünleri

> Tablo numarası 5989. SQL adı: Business Central'da `[ŞİRKET ADI$Service Shipment Item Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Service Shipment Item Line]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`.

**Birincil anahtar:** `No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Service Item No.` | Code | 20 | Servis ürünü numarası | 3 |
| `Service Item Group Code` | Code | 10 | Servis ürünü grubu kodu | 4 |
| `Item No.` | Code | 20 | Stok numarası | 5 |
| `Serial No.` | Code | 50 | Seri numarası | 6 |
| `Description` | Text | 100 | Açıklama | 7 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 8 |
| `Priority` | Option |  | Öncelik (0 Düşük, 1 Orta, 2 Yüksek) | 10 |
| `Response Time (Hours)` | Decimal |  | Yanıt süresi (saat) | 11 |
| `Response Date` | Date |  | Yanıt tarihi | 12 |
| `Response Time` | Time |  | Yanıt saati | 13 |
| `Starting Date` | Date |  | Başlangıç tarihi | 14 |
| `Starting Time` | Time |  | Başlangıç saati | 15 |
| `Finishing Date` | Date |  | Bitiş tarihi | 16 |
| `Finishing Time` | Time |  | Bitiş saati | 17 |
| `Service Shelf No.` | Code | 10 | Servis rafı numarası | 18 |
| `Warranty Starting Date (Parts)` | Date |  | Parça garantisi başlangıcı | 19 |
| `Warranty Ending Date (Parts)` | Date |  | Parça garantisi bitişi | 20 |
| `Warranty` | Boolean |  | Garanti | 21 |
| `Warranty % (Parts)` | Decimal |  | Parça garantisi oranı (%) | 22 |
| `Warranty % (Labor)` | Decimal |  | İşçilik garantisi oranı (%) | 23 |
| `Warranty Starting Date (Labor)` | Date |  | İşçilik garantisi başlangıcı | 24 |
| `Warranty Ending Date (Labor)` | Date |  | İşçilik garantisi bitişi | 25 |
| `Contract No.` | Code | 20 | Sözleşme numarası | 26 |
| `Location of Service Item` | Text | 30 | Servis ürününün bulunduğu yer; FlowField, SQL'de yok, kaynağı Service Item | 27 |
| `Loaner No.` | Code | 20 | Ödünç ürün numarası | 28 |
| `Vendor No.` | Code | 20 | Satıcı numarası | 29 |
| `Vendor Item No.` | Text | 50 | Satıcının ürün numarası | 30 |
| `Fault Reason Code` | Code | 10 | Arıza nedeni kodu | 31 |
| `Service Price Group Code` | Code | 10 | Servis fiyat grubu kodu | 32 |
| `Fault Area Code` | Code | 10 | Arıza bölgesi kodu | 33 |
| `Symptom Code` | Code | 10 | Belirti kodu | 34 |
| `Fault Code` | Code | 10 | Arıza kodu | 35 |
| `Resolution Code` | Code | 10 | Çözüm kodu | 36 |
| `Fault Comment` | Boolean |  | Arıza yorumu var; FlowField, SQL'de yok, kaynağı Service Comment Line | 37 |
| `Resolution Comment` | Boolean |  | Çözüm yorumu var; FlowField, SQL'de yok, kaynağı Service Comment Line | 38 |
| `Accessory Comment` | Boolean |  | Aksesuar yorumu var; FlowField, SQL'de yok, kaynağı Service Comment Line | 39 |
| `Variant Code` | Code | 10 | Varyant kodu | 40 |
| `Actual Response Time (Hours)` | Decimal |  | Gerçekleşen yanıt süresi (saat) | 42 |
| `Service Price Adjmt. Gr. Code` | Code | 10 | Servis fiyat düzeltme grubu kodu | 44 |
| `Adjustment Type` | Option |  | Fiyat düzeltme türü (0 Sabit, 1 En çok, 2 En az) | 45 |
| `Base Amount to Adjust` | Decimal |  | Düzeltilecek matrah | 46 |
| `No. of Active/Finished Allocs` | Integer |  | Etkin veya biten atama sayısı; FlowField, SQL'de yok, kaynağı Service Order Allocation | 60 |
| `Ship-to Code` | Code | 10 | Sevk adresi kodu | 64 |
| `Customer No.` | Code | 20 | Müşteri numarası | 65 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 91 |
| `Resource Filter` | Code | 20 | Kaynak süzgeci; FlowFilter, SQL'de yok | 92 |
| `Allocation Date Filter` | Date |  | Atama tarihi süzgeci; FlowFilter, SQL'de yok | 93 |
| `Resource Group Filter` | Code | 20 | Kaynak grubu süzgeci; FlowFilter, SQL'de yok | 95 |
| `Responsibility Center` | Code | 10 | Sorumluluk merkezi | 97 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Total CO2e` | Decimal |  | Toplam CO2 eşdeğeri; FlowField, SQL'de yok, kaynağı Service Shipment Line; Sustainability eklentisi | 6210 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `No.` | [`Service Shipment Header`](#service-shipment-header) | No. ile eşleşir |
| `Service Item No.` | [`Service Item`](#service-item) | No. ile eşleşir |
| `Service Item Group Code` | [`Service Item Group`](#service-item-group) | Code ile eşleşir |
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Service Shelf No.` | [`Service Shelf`](#service-shelf) | No. ile eşleşir |
| `Contract No.` | [`Service Contract Header`](#service-contract-header) | Contract No. ile eşleşir |
| `Loaner No.` | [`Loaner`](#loaner) | No. ile eşleşir |
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Fault Reason Code` | [`Fault Reason Code`](#fault-reason-code) | Code ile eşleşir |
| `Service Price Group Code` | [`Service Price Group`](#service-price-group) | Code ile eşleşir |
| `Fault Area Code` | [`Fault Area`](#fault-area) | Code ile eşleşir |
| `Symptom Code` | [`Symptom Code`](#symptom-code) | Code ile eşleşir |
| `Fault Code` | [`Fault Code`](#fault-code) | Code ile eşleşir; Fault Area Code = Fault Area Code; Symptom Code = Symptom Code |
| `Resolution Code` | [`Resolution Code`](#resolution-code) | Code ile eşleşir |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Service Price Adjmt. Gr. Code` | [`Service Price Adjustment Group`](#service-price-adjustment-group) | Code ile eşleşir |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Code ile eşleşir |
| `Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |

## Service Shipment Line

Kaydedilmiş servis sevkiyatı satırları

> Tablo numarası 5991. SQL adı: Business Central'da `[ŞİRKET ADI$Service Shipment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Service Shipment Line]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`.

**Birincil anahtar:** `Document No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Customer No.` | Code | 20 | Müşteri numarası | 2 |
| `Document No.` | Code | 20 | Belge numarası | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Type` | Enum |  | Tür (0 boş, 1 Stok, 2 Kaynak, 3 Maliyet, 4 Ana hesap) | 5 |
| `No.` | Code | 20 | Numara | 6 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 7 |
| `Posting Group` | Code | 20 | Muhasebe grubu | 8 |
| `Description` | Text | 100 | Açıklama | 11 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 12 |
| `Unit of Measure` | Text | 50 | Ölçü birimi | 13 |
| `Quantity` | Decimal |  | Miktar | 15 |
| `Unit Price` | Decimal |  | Birim satış fiyatı | 22 |
| `Unit Cost (LCY)` | Decimal |  | Birim maliyet, yerel para biriminde | 23 |
| `VAT %` | Decimal |  | KDV oranı (%) | 25 |
| `Line Discount %` | Decimal |  | Satır iskontosu (%) | 27 |
| `Allow Invoice Disc.` | Boolean |  | Fatura iskontosuna izin ver | 32 |
| `Gross Weight` | Decimal |  | Brüt ağırlık | 34 |
| `Net Weight` | Decimal |  | Net ağırlık | 35 |
| `Units per Parcel` | Decimal |  | Koli başına birim | 36 |
| `Unit Volume` | Decimal |  | Birim hacim | 37 |
| `Appl.-to Item Entry` | Integer |  | Kapatılacak stok hareketi numarası | 38 |
| `Item Shpt. Entry No.` | Integer |  | Sevkiyatın stok hareketi numarası | 39 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 40 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 41 |
| `Customer Price Group` | Code | 10 | Müşteri fiyat grubu | 42 |
| `Job No.` | Code | 20 | Proje numarası | 45 |
| `Job Task No.` | Code | 20 | Proje görevi numarası | 46 |
| `Work Type Code` | Code | 10 | İş türü kodu | 52 |
| `Qty. Shipped Not Invoiced` | Decimal |  | Sevk edilip faturalanmayan miktar | 58 |
| `Quantity Invoiced` | Decimal |  | Faturalanan miktar | 61 |
| `Order No.` | Code | 20 | Sipariş numarası | 65 |
| `Order Line No.` | Integer |  | Sipariş satır numarası | 66 |
| `Bill-to Customer No.` | Code | 20 | Fatura kesilen müşteri numarası | 68 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 74 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 75 |
| `VAT Calculation Type` | Enum |  | KDV hesaplama türü (0 Normal KDV, 1 Sorumlu sıfatıyla KDV, 2 Tamamı KDV, 3 Satış vergisi, 4 KDV'ye tabi değil) | 77 |
| `Transaction Type` | Code | 10 | İşlem türü (Intrastat) | 78 |
| `Transport Method` | Code | 10 | Taşıma yöntemi (Intrastat) | 79 |
| `Attached to Line No.` | Integer |  | Bağlı olduğu satır numarası | 80 |
| `Exit Point` | Code | 10 | Çıkış noktası | 81 |
| `Area` | Code | 10 | Alan (Intrastat) | 82 |
| `Transaction Specification` | Code | 10 | İşlem ayrıntısı (Intrastat) | 83 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 85 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi | 86 |
| `Tax Group Code` | Code | 20 | Satış vergisi grubu kodu | 87 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 89 |
| `VAT Prod. Posting Group` | Code | 20 | KDV ürün muhasebe grubu | 90 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 91 |
| `VAT Base Amount` | Decimal |  | KDV matrahı | 99 |
| `Unit Cost` | Decimal |  | Birim maliyet | 100 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Time Sheet No.` | Code | 20 | Zaman çizelgesi numarası | 950 |
| `Time Sheet Line No.` | Integer |  | Zaman çizelgesi satır numarası | 951 |
| `Time Sheet Date` | Date |  | Zaman çizelgesi tarihi | 952 |
| `Job Planning Line No.` | Integer |  | Proje planlama satırı numarası | 1019 |
| `Variant Code` | Code | 10 | Varyant kodu | 5402 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 5403 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 5404 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 5407 |
| `Quantity (Base)` | Decimal |  | Miktar (temel birimde) | 5415 |
| `Qty. Shipped Not Invd. (Base)` | Decimal |  | Sevk edilip faturalanmayan miktar (temel birimde) | 5458 |
| `Qty. Invoiced (Base)` | Decimal |  | Faturalanan miktar (temel birimde) | 5461 |
| `Responsibility Center` | Code | 10 | Sorumluluk merkezi | 5700 |
| `Item Category Code` | Code | 20 | Stok kategorisi kodu | 5709 |
| `Nonstock` | Boolean |  | Katalog ürünü | 5710 |
| `External Document No.` | Code | 35 | Dış belge numarası | 5798 |
| `Your Reference` | Text | 35 | Karşı tarafın referansı | 5799 |
| `Correction` | Boolean |  | Düzeltme kaydı (borç/alacak eksi tutarla) | 5817 |
| `Appl.-to Warranty Entry` | Integer |  | Kapatılacak garanti hareketi numarası | 5901 |
| `Service Item No.` | Code | 20 | Servis ürünü numarası | 5902 |
| `Appl.-to Service Entry` | Integer |  | Kapatılacak servis hareketi numarası | 5903 |
| `Service Item Line No.` | Integer |  | Servis ürünü satır numarası | 5904 |
| `Service Item Serial No.` | Code | 50 | Servis ürününün seri numarası | 5905 |
| `Service Item Line Description` | Text | 100 | Servis ürünü satırının açıklaması | 5906 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 5908 |
| `Order Date` | Date |  | Sipariş tarihi | 5909 |
| `Needed by Date` | Date |  | İhtiyaç tarihi | 5910 |
| `Ship-to Code` | Code | 10 | Sevk adresi kodu | 5916 |
| `Quantity Consumed` | Decimal |  | Tüketilen miktar | 5918 |
| `Qty. Consumed (Base)` | Decimal |  | Tüketilen miktar (temel birimde) | 5920 |
| `Service Price Group Code` | Code | 10 | Servis fiyat grubu kodu | 5928 |
| `Fault Area Code` | Code | 10 | Arıza bölgesi kodu | 5929 |
| `Symptom Code` | Code | 10 | Belirti kodu | 5930 |
| `Fault Code` | Code | 10 | Arıza kodu | 5931 |
| `Resolution Code` | Code | 10 | Çözüm kodu | 5932 |
| `Exclude Warranty` | Boolean |  | Garanti dışı | 5933 |
| `Warranty` | Boolean |  | Garanti | 5934 |
| `Contract No.` | Code | 20 | Sözleşme numarası | 5936 |
| `Contract Disc. %` | Decimal |  | Sözleşme iskontosu (%) | 5938 |
| `Warranty Disc. %` | Decimal |  | Garanti iskontosu (%) | 5939 |
| `Component Line No.` | Integer |  | Bileşen satır numarası | 5965 |
| `Spare Part Action` | Option |  | Yedek parça işlemi (0 boş, 1 Kalıcı, 2 Geçici, 3 Bileşen değiştirildi, 4 Bileşen takıldı) | 5966 |
| `Fault Reason Code` | Code | 10 | Arıza nedeni kodu | 5967 |
| `Replaced Item No.` | Code | 20 | Değiştirilen parça numarası | 5968 |
| `Exclude Contract Discount` | Boolean |  | Sözleşme iskontosu uygulanmasın | 5969 |
| `Replaced Item Type` | Option |  | Değiştirilen parça türü (0 boş, 1 Servis ürünü, 2 Stok) | 5970 |
| `Price Adjmt. Status` | Option |  | Fiyat düzeltme durumu (0 boş, 1 Düzeltildi, 2 Değiştirildi) | 5994 |
| `Line Discount Type` | Option |  | Satır iskontosu türü (0 boş, 1 Garanti iskontosu, 2 Sözleşme iskontosu, 3 Satır iskontosu, 4 Elle) | 5997 |
| `Copy Components From` | Option |  | Bileşenlerin kopyalandığı kaynak (0 Yok, 1 Stok ürün ağacı, 2 Eski servis ürünü, 3 Seri numarasız eski servis ürünü) | 5999 |
| `Return Reason Code` | Code | 10 | İade nedeni kodu | 6608 |
| `Price Calculation Method` | Enum |  | Fiyat hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7000 |
| `Allow Line Disc.` | Boolean |  | Satır iskontosuna izin ver | 7001 |
| `Customer Disc. Group` | Code | 20 | Müşteri iskonto grubu | 7002 |
| `Sust. Account No.` | Code | 20 | Sürdürülebilirlik hesabı numarası; Sustainability eklentisi | 6210 |
| `Sust. Account Name` | Text | 100 | Sürdürülebilirlik hesabı adı; Sustainability eklentisi | 6211 |
| `Sust. Account Category` | Code | 20 | Sürdürülebilirlik hesabı kategorisi; Sustainability eklentisi | 6212 |
| `Sust. Account Subcategory` | Code | 20 | Sürdürülebilirlik hesabı alt kategorisi; Sustainability eklentisi | 6213 |
| `CO2e per Unit` | Decimal |  | Birim başına CO2 eşdeğeri; Sustainability eklentisi | 6214 |
| `Total CO2e` | Decimal |  | Toplam CO2 eşdeğeri; Sustainability eklentisi | 6215 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Document No.` | [`Service Shipment Header`](#service-shipment-header) | No. ile eşleşir |
| `No.` | [`Standard Text`](20-genel.md#standard-text) | Code ile eşleşir; Type = boş iken |
| `No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Type = Item iken |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir; Type = Resource iken |
| `No.` | [`Service Cost`](#service-cost) | Code ile eşleşir; Type = Cost iken |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Type = G/L Account iken |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Posting Group` | [`Inventory Posting Group`](08-stok.md#inventory-posting-group) | Code ile eşleşir; Type = Item iken |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Code ile eşleşir |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | No. ile eşleşir |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Job Task No. ile eşleşir; Job No. = Job No. |
| `Work Type Code` | [`Work Type`](12-proje-kaynak.md#work-type) | Code ile eşleşir |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Code ile eşleşir |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Code ile eşleşir |
| `Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Code ile eşleşir |
| `Area` | [`Area`](20-genel.md#area) | Code ile eşleşir |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Code ile eşleşir |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Code ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Time Sheet No.` | [`Time Sheet Header`](12-proje-kaynak.md#time-sheet-header) | No. ile eşleşir |
| `Time Sheet Line No.` | [`Time Sheet Line`](12-proje-kaynak.md#time-sheet-line) | Line No. ile eşleşir; Time Sheet No. = Time Sheet No. |
| `Time Sheet Date` | [`Time Sheet Detail`](12-proje-kaynak.md#time-sheet-detail) | Date ile eşleşir; Time Sheet No. = Time Sheet No.; Time Sheet Line No. = Time Sheet Line No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Item Category Code` | [`Item Category`](08-stok.md#item-category) | Code ile eşleşir |
| `Service Item No.` | [`Service Item`](#service-item) | No. ile eşleşir |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Code ile eşleşir; Customer No. = Customer No. |
| `Service Price Group Code` | [`Service Price Group`](#service-price-group) | Code ile eşleşir |
| `Fault Area Code` | [`Fault Area`](#fault-area) | Code ile eşleşir |
| `Symptom Code` | [`Symptom Code`](#symptom-code) | Code ile eşleşir |
| `Fault Code` | [`Fault Code`](#fault-code) | Code ile eşleşir; Fault Area Code = Fault Area Code; Symptom Code = Symptom Code |
| `Resolution Code` | [`Resolution Code`](#resolution-code) | Code ile eşleşir |
| `Contract No.` | [`Service Contract Header`](#service-contract-header) | Contract No. ile eşleşir |
| `Fault Reason Code` | [`Fault Reason Code`](#fault-reason-code) | Code ile eşleşir |
| `Replaced Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Replaced Item Type = Item iken |
| `Replaced Item No.` | [`Service Item`](#service-item) | No. ile eşleşir; Replaced Item Type = Service Item iken |
| `Return Reason Code` | [`Return Reason`](20-genel.md#return-reason) | Code ile eşleşir |
| `Customer Disc. Group` | [`Customer Discount Group`](07-fiyat.md#customer-discount-group) | Code ile eşleşir |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | No. ile eşleşir |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Code ile eşleşir |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Code ile eşleşir; Category Code = Sust. Account Category |

## Service Invoice Header

Kaydedilmiş servis faturası başlıkları

> Tablo numarası 5992. SQL adı: Business Central'da `[ŞİRKET ADI$Service Invoice Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Service Invoice Header]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: E-Document Core `$e1d97edc-c239-46b4-8d84-6368bdf67c8b`; Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Customer No.` | Code | 20 | Müşteri numarası | 2 |
| `No.` | Code | 20 | Numara | 3 |
| `Bill-to Customer No.` | Code | 20 | Fatura kesilen müşteri numarası | 4 |
| `Bill-to Name` | Text | 100 | Fatura müşterisi: ad | 5 |
| `Bill-to Name 2` | Text | 50 | Fatura müşterisi: adın devamı | 6 |
| `Bill-to Address` | Text | 100 | Fatura müşterisi: adres | 7 |
| `Bill-to Address 2` | Text | 50 | Fatura müşterisi: adresin devamı | 8 |
| `Bill-to City` | Text | 30 | Fatura müşterisi: il/ilçe | 9 |
| `Bill-to Contact` | Text | 100 | Fatura müşterisi: ilgili kişi | 10 |
| `Your Reference` | Text | 35 | Karşı tarafın referansı | 11 |
| `Ship-to Code` | Code | 10 | Sevk adresi kodu | 12 |
| `Ship-to Name` | Text | 100 | Sevk adresi: ad | 13 |
| `Ship-to Name 2` | Text | 50 | Sevk adresi: adın devamı | 14 |
| `Ship-to Address` | Text | 100 | Sevk adresi: adres | 15 |
| `Ship-to Address 2` | Text | 50 | Sevk adresi: adresin devamı | 16 |
| `Ship-to City` | Text | 30 | Sevk adresi: il/ilçe | 17 |
| `Ship-to Contact` | Text | 100 | Sevk adresi: ilgili kişi | 18 |
| `Order Date` | Date |  | Sipariş tarihi | 19 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 20 |
| `Posting Description` | Text | 100 | Kayıt açıklaması | 22 |
| `Payment Terms Code` | Code | 10 | Ödeme koşulu kodu | 23 |
| `Due Date` | Date |  | Vade tarihi | 24 |
| `Payment Discount %` | Decimal |  | Peşin ödeme iskontosu (%) | 25 |
| `Pmt. Discount Date` | Date |  | Peşin ödeme iskontosu tarihi | 26 |
| `Shipment Method Code` | Code | 10 | Teslim şekli kodu | 27 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 28 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 29 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 30 |
| `Customer Posting Group` | Code | 20 | Müşteri muhasebe grubu | 31 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 32 |
| `Currency Factor` | Decimal |  | Kur çarpanı (döviz tutarı / yerel tutar) | 33 |
| `Customer Price Group` | Code | 10 | Müşteri fiyat grubu | 34 |
| `Prices Including VAT` | Boolean |  | Fiyatlar KDV dahil | 35 |
| `Invoice Disc. Code` | Code | 20 | Fatura iskontosu kodu | 37 |
| `Customer Disc. Group` | Code | 20 | Müşteri iskonto grubu | 40 |
| `Language Code` | Code | 10 | Dil kodu | 41 |
| `Format Region` | Text | 80 | Sayı ve tarih biçimi bölgesi | 42 |
| `Salesperson Code` | Code | 20 | Satış temsilcisi kodu | 43 |
| `Order No.` | Code | 20 | Sipariş numarası | 44 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Service Comment Line | 46 |
| `No. Printed` | Integer |  | Yazdırılma sayısı | 47 |
| `Applies-to Doc. Type` | Enum |  | Kapatılacak belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 52 |
| `Applies-to Doc. No.` | Code | 20 | Kapatılacak belge numarası | 53 |
| `Bal. Account No.` | Code | 20 | Karşı hesap numarası | 55 |
| `Amount` | Decimal |  | Tutar; FlowField, SQL'de yok, kaynağı Service Invoice Line | 60 |
| `Amount Including VAT` | Decimal |  | KDV dahil tutar; FlowField, SQL'de yok, kaynağı Service Invoice Line | 61 |
| `Shipping No.` | Code | 20 | Oluşacak sevkiyat numarası | 62 |
| `Posting No.` | Code | 20 | Oluşacak kayıtlı belge numarası | 63 |
| `Last Shipping No.` | Code | 20 | Son sevkiyat numarası | 64 |
| `Last Posting No.` | Code | 20 | Son kayıtlı belge numarası | 65 |
| `VAT Registration No.` | Text | 20 | Vergi kimlik numarası (KDV sicil no) | 70 |
| `Reason Code` | Code | 10 | Neden kodu | 73 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 74 |
| `EU 3-Party Trade` | Boolean |  | AB üçlü ticareti | 75 |
| `Transaction Type` | Code | 10 | İşlem türü (Intrastat) | 76 |
| `Transport Method` | Code | 10 | Taşıma yöntemi (Intrastat) | 77 |
| `VAT Country/Region Code` | Code | 10 | KDV ülke/bölge kodu | 78 |
| `Name` | Text | 100 | Ad | 79 |
| `Name 2` | Text | 50 | Adın devamı | 80 |
| `Address` | Text | 100 | Adres | 81 |
| `Address 2` | Text | 50 | Adresin devamı | 82 |
| `City` | Text | 30 | İl/ilçe | 83 |
| `Contact Name` | Text | 100 | İlgili kişi adı | 84 |
| `Bill-to Post Code` | Code | 20 | Fatura müşterisi: posta kodu | 85 |
| `Bill-to County` | Text | 30 | Fatura müşterisi: bölge/eyalet | 86 |
| `Bill-to Country/Region Code` | Code | 10 | Fatura müşterisi: ülke/bölge kodu | 87 |
| `Post Code` | Code | 20 | Posta kodu | 88 |
| `County` | Text | 30 | Bölge/eyalet | 89 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 90 |
| `Ship-to Post Code` | Code | 20 | Sevk adresi: posta kodu | 91 |
| `Ship-to County` | Text | 30 | Sevk adresi: bölge/eyalet | 92 |
| `Ship-to Country/Region Code` | Code | 10 | Sevk adresi: ülke/bölge kodu | 93 |
| `Bal. Account Type` | Enum |  | Karşı hesap türü (0 Ana hesap, 1 Banka hesabı) | 94 |
| `Exit Point` | Code | 10 | Çıkış noktası | 97 |
| `Correction` | Boolean |  | Düzeltme kaydı (borç/alacak eksi tutarla) | 98 |
| `Document Date` | Date |  | Belge tarihi | 99 |
| `External Document No.` | Code | 35 | Dış belge numarası | 100 |
| `Area` | Code | 10 | Alan (Intrastat) | 101 |
| `Transaction Specification` | Code | 10 | İşlem ayrıntısı (Intrastat) | 102 |
| `Payment Method Code` | Code | 10 | Ödeme yöntemi kodu | 104 |
| `Shipping Agent Code` | Code | 10 | Nakliyeci kodu | 105 |
| `Pre-Assigned No. Series` | Code | 20 | Taslak belgenin numara serisi | 107 |
| `No. Series` | Code | 20 | Numara serisi | 108 |
| `Shipping No. Series` | Code | 20 | Sevkiyat numara serisi | 109 |
| `Order No. Series` | Code | 20 | Sipariş numara serisi | 110 |
| `Pre-Assigned No.` | Code | 20 | Taslak belge numarası | 111 |
| `User ID` | Code | 50 | Kullanıcı | 112 |
| `Source Code` | Code | 10 | Kaynak kodu | 113 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 114 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi | 115 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 116 |
| `VAT Base Discount %` | Decimal |  | KDV matrahı iskontosu (%) | 119 |
| `Company Bank Account Code` | Code | 20 | Şirketin banka hesabı kodu | 129 |
| `VAT Reporting Date` | Date |  | KDV raporlama tarihi | 131 |
| `Payment Reference` | Code | 50 | Ödeme referansı | 180 |
| `Work Description` | Blob |  | İş açıklaması | 200 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Document Exchange Identifier` | Text | 50 | Belge alışverişi tanımlayıcısı | 710 |
| `Document Exchange Status` | Enum |  | Belge alışverişi durumu (0 Gönderilmedi, 1 Belge alışverişi hizmetine gönderildi, 2 Alıcıya teslim edildi, 3 Teslim edilemedi, 4 Alıcı bağlantısı bekliyor) | 711 |
| `Doc. Exch. Original Identifier` | Text | 50 | Belge alışverişi özgün tanımlayıcısı | 712 |
| `Direct Debit Mandate ID` | Code | 35 | Otomatik tahsilat talimatı numarası | 1200 |
| `Contact No.` | Code | 20 | İlgili kişi numarası | 5052 |
| `Bill-to Contact No.` | Code | 20 | Fatura kesilen ilgili kişi numarası | 5053 |
| `Responsibility Center` | Code | 10 | Sorumluluk merkezi | 5700 |
| `Shipping Agent Service Code` | Code | 10 | Nakliyeci hizmet kodu | 5794 |
| `Description` | Text | 100 | Açıklama | 5902 |
| `Service Order Type` | Code | 10 | Servis siparişi türü | 5904 |
| `Link Service to Service Item` | Boolean |  | Servisi servis ürününe bağla | 5905 |
| `Priority` | Option |  | Öncelik (0 Düşük, 1 Orta, 2 Yüksek) | 5907 |
| `Allocated Hours` | Decimal |  | Ayrılan saat; FlowField, SQL'de yok, kaynağı Service Order Allocation | 5911 |
| `Phone No.` | Text | 30 | Telefon | 5915 |
| `E-Mail` | Text | 80 | E-posta | 5916 |
| `Phone No. 2` | Text | 30 | İkinci telefon | 5917 |
| `Fax No.` | Text | 30 | Faks | 5918 |
| `No. of Unallocated Items` | Integer |  | Atanmamış ürün sayısı; FlowField, SQL'de yok, kaynağı Service Item Line | 5921 |
| `Order Time` | Time |  | Sipariş saati | 5923 |
| `Default Response Time (Hours)` | Decimal |  | Varsayılan yanıt süresi (saat) | 5924 |
| `Actual Response Time (Hours)` | Decimal |  | Gerçekleşen yanıt süresi (saat) | 5925 |
| `Service Time (Hours)` | Decimal |  | Servis süresi (saat) | 5926 |
| `Response Date` | Date |  | Yanıt tarihi | 5927 |
| `Response Time` | Time |  | Yanıt saati | 5928 |
| `Starting Date` | Date |  | Başlangıç tarihi | 5929 |
| `Starting Time` | Time |  | Başlangıç saati | 5930 |
| `Finishing Date` | Date |  | Bitiş tarihi | 5931 |
| `Finishing Time` | Time |  | Bitiş saati | 5932 |
| `Contract Serv. Hours Exist` | Boolean |  | Sözleşmede servis saati var; FlowField, SQL'de yok, kaynağı Service Hour | 5933 |
| `Reallocation Needed` | Boolean |  | Yeniden atama gerekli; FlowField, SQL'de yok, kaynağı Service Order Allocation | 5934 |
| `Notify Customer` | Option |  | Müşteri bilgilendirme yolu (0 Hayır, 1 1. telefonla, 2 2. telefonla, 3 Faksla, 4 E-postayla) | 5936 |
| `Max. Labor Unit Price` | Decimal |  | En yüksek işçilik birim fiyatı | 5937 |
| `Warning Status` | Option |  | Uyarı durumu (0 boş, 1 Birinci uyarı, 2 İkinci uyarı, 3 Üçüncü uyarı) | 5938 |
| `No. of Allocations` | Integer |  | Atama sayısı; FlowField, SQL'de yok, kaynağı Service Order Allocation | 5939 |
| `Contract No.` | Code | 20 | Sözleşme numarası | 5940 |
| `Type Filter` | Option |  | Tür süzgeci (0 boş, 1 Kaynak, 2 Stok, 3 Servis maliyeti, 4 Servis sözleşmesi); FlowFilter, SQL'de yok | 5951 |
| `Customer Filter` | Code | 20 | Müşteri süzgeci; FlowFilter, SQL'de yok | 5952 |
| `Resource Filter` | Code | 20 | Kaynak süzgeci; FlowFilter, SQL'de yok | 5953 |
| `Contract Filter` | Code | 20 | Sözleşme süzgeci; FlowFilter, SQL'de yok | 5954 |
| `Ship-to Fax No.` | Text | 30 | Sevk adresi: faks | 5955 |
| `Ship-to E-Mail` | Text | 80 | Sevk adresi: e-posta | 5956 |
| `Resource Group Filter` | Code | 20 | Kaynak grubu süzgeci; FlowFilter, SQL'de yok | 5957 |
| `Ship-to Phone` | Text | 30 | Sevk adresi: telefon | 5958 |
| `Ship-to Phone 2` | Text | 30 | Sevk adresi: ikinci telefon | 5959 |
| `Service Zone Filter` | Code | 10 | Servis bölgesi süzgeci; FlowFilter, SQL'de yok | 5966 |
| `Service Zone Code` | Code | 10 | Servis bölgesi kodu | 5968 |
| `Expected Finishing Date` | Date |  | Beklenen bitiş tarihi | 5981 |
| `Price Calculation Method` | Enum |  | Fiyat hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7000 |
| `Allow Line Disc.` | Boolean |  | Satır iskontosuna izin ver | 7001 |
| `Quote No.` | Code | 20 | Teklif numarası | 9001 |
| `QR Code Image` | MediaSet |  | Karekod resmi; E-Document Core eklentisi | 6165 |
| `QR Code Base64` | Blob |  | Karekod (Base64 metin); E-Document Core eklentisi | 6166 |
| `Sustainability Lines Exist` | Boolean |  | Sürdürülebilirlik satırı var; FlowField, SQL'de yok, kaynağı Service Invoice Line; Sustainability eklentisi | 6210 |
| `Total CO2e` | Decimal |  | Toplam CO2 eşdeğeri; FlowField, SQL'de yok, kaynağı Sustainability Value Entry; Sustainability eklentisi | 6211 |
| `Applicable For Serv. Decl.` | Boolean |  | Hizmet beyanına girer; Service Declaration eklentisi | 5010 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Bill-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Code ile eşleşir; Customer No. = Customer No. |
| `Ship-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Code ile eşleşir |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Code ile eşleşir |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Customer Posting Group` | [`Customer Posting Group`](02-musteri.md#customer-posting-group) | Code ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Code ile eşleşir |
| `Customer Disc. Group` | [`Customer Discount Group`](07-fiyat.md#customer-discount-group) | Code ile eşleşir |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |
| `Salesperson Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Code ile eşleşir |
| `Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Bal. Account Type = G/L Account iken |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Bal. Account Type = Bank Account iken |
| `Last Shipping No.` | [`Sales Shipment Header`](05-satis.md#sales-shipment-header) | No. ile eşleşir |
| `Last Posting No.` | [`Sales Invoice Header`](05-satis.md#sales-invoice-header) | No. ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Code ile eşleşir |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Code ile eşleşir |
| `VAT Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir |
| `Bill-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir |
| `Bill-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Ship-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Code ile eşleşir |
| `Area` | [`Area`](20-genel.md#area) | Code ile eşleşir |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Code ile eşleşir |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Code ile eşleşir |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Code ile eşleşir |
| `Pre-Assigned No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Shipping No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Order No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `Company Bank Account Code` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Currency Code = Currency Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Direct Debit Mandate ID` | [`SEPA Direct Debit Mandate`](04-banka-odeme.md#sepa-direct-debit-mandate) | ID ile eşleşir; Customer No. = Bill-to Customer No. |
| `Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Bill-to Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Code ile eşleşir; Shipping Agent Code = Shipping Agent Code |
| `Service Order Type` | [`Service Order Type`](#service-order-type) | Code ile eşleşir |
| `Contract No.` | [`Service Contract Header`](#service-contract-header) | Contract No. ile eşleşir; Customer No. = Customer No.; Ship-to Code = Ship-to Code; Bill-to Customer No. = Bill-to Customer No. |
| `Service Zone Code` | [`Service Zone`](#service-zone) | Code ile eşleşir |

## Service Invoice Line

Kaydedilmiş servis faturası satırları

> Tablo numarası 5993. SQL adı: Business Central'da `[ŞİRKET ADI$Service Invoice Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Service Invoice Line]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`.

**Birincil anahtar:** `Document No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Customer No.` | Code | 20 | Müşteri numarası | 2 |
| `Document No.` | Code | 20 | Belge numarası | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Type` | Enum |  | Tür (0 boş, 1 Stok, 2 Kaynak, 3 Maliyet, 4 Ana hesap) | 5 |
| `No.` | Code | 20 | Numara | 6 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 7 |
| `Posting Group` | Code | 20 | Muhasebe grubu | 8 |
| `Description` | Text | 100 | Açıklama | 11 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 12 |
| `Unit of Measure` | Text | 50 | Ölçü birimi | 13 |
| `Quantity` | Decimal |  | Miktar | 15 |
| `Unit Price` | Decimal |  | Birim satış fiyatı | 22 |
| `Unit Cost (LCY)` | Decimal |  | Birim maliyet, yerel para biriminde | 23 |
| `VAT %` | Decimal |  | KDV oranı (%) | 25 |
| `Line Discount %` | Decimal |  | Satır iskontosu (%) | 27 |
| `Line Discount Amount` | Decimal |  | Satır iskontosu tutarı | 28 |
| `Amount` | Decimal |  | Tutar | 29 |
| `Amount Including VAT` | Decimal |  | KDV dahil tutar | 30 |
| `Allow Invoice Disc.` | Boolean |  | Fatura iskontosuna izin ver | 32 |
| `Gross Weight` | Decimal |  | Brüt ağırlık | 34 |
| `Net Weight` | Decimal |  | Net ağırlık | 35 |
| `Units per Parcel` | Decimal |  | Koli başına birim | 36 |
| `Unit Volume` | Decimal |  | Birim hacim | 37 |
| `Appl.-to Item Entry` | Integer |  | Kapatılacak stok hareketi numarası | 38 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 40 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 41 |
| `Customer Price Group` | Code | 10 | Müşteri fiyat grubu | 42 |
| `Job No.` | Code | 20 | Proje numarası | 45 |
| `Job Task No.` | Code | 20 | Proje görevi numarası | 46 |
| `Work Type Code` | Code | 10 | İş türü kodu | 52 |
| `Shipment No.` | Code | 20 | Sevkiyat numarası | 63 |
| `Shipment Line No.` | Integer |  | Sevkiyat satır numarası | 64 |
| `Order No.` | Code | 20 | Sipariş numarası | 65 |
| `Bill-to Customer No.` | Code | 20 | Fatura kesilen müşteri numarası | 68 |
| `Inv. Discount Amount` | Decimal |  | Fatura iskontosu tutarı | 69 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 74 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 75 |
| `VAT Calculation Type` | Enum |  | KDV hesaplama türü (0 Normal KDV, 1 Sorumlu sıfatıyla KDV, 2 Tamamı KDV, 3 Satış vergisi, 4 KDV'ye tabi değil) | 77 |
| `Transaction Type` | Code | 10 | İşlem türü (Intrastat) | 78 |
| `Transport Method` | Code | 10 | Taşıma yöntemi (Intrastat) | 79 |
| `Attached to Line No.` | Integer |  | Bağlı olduğu satır numarası | 80 |
| `Exit Point` | Code | 10 | Çıkış noktası | 81 |
| `Area` | Code | 10 | Alan (Intrastat) | 82 |
| `Transaction Specification` | Code | 10 | İşlem ayrıntısı (Intrastat) | 83 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 85 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi | 86 |
| `Tax Group Code` | Code | 20 | Satış vergisi grubu kodu | 87 |
| `VAT Clause Code` | Code | 20 | KDV açıklama maddesi kodu | 88 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 89 |
| `VAT Prod. Posting Group` | Code | 20 | KDV ürün muhasebe grubu | 90 |
| `VAT Base Amount` | Decimal |  | KDV matrahı | 99 |
| `System-Created Entry` | Boolean |  | Sistem tarafından oluşturuldu | 101 |
| `Line Amount` | Decimal |  | Satır tutarı | 103 |
| `VAT Difference` | Decimal |  | KDV farkı | 104 |
| `VAT Identifier` | Code | 20 | KDV tanımlayıcısı | 106 |
| `Pmt. Discount Amount` | Decimal |  | Peşin iskontosu tutarı | 145 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Job Planning Line No.` | Integer |  | Proje planlama satırı numarası | 1019 |
| `Variant Code` | Code | 10 | Varyant kodu | 5402 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 5403 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 5404 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 5407 |
| `Quantity (Base)` | Decimal |  | Miktar (temel birimde) | 5415 |
| `Responsibility Center` | Code | 10 | Sorumluluk merkezi | 5700 |
| `Substitution Available` | Boolean |  | İkamesi var | 5702 |
| `Item Category Code` | Code | 20 | Stok kategorisi kodu | 5709 |
| `Nonstock` | Boolean |  | Katalog ürünü | 5710 |
| `Item Reference No.` | Code | 50 | Ürün referans numarası | 5725 |
| `Item Reference Unit of Measure` | Code | 10 | Ürün referansının ölçü birimi | 5726 |
| `Item Reference Type` | Enum |  | Ürün referansı türü (0 boş, 1 Müşteri, 2 Satıcı, 3 Barkod) | 5727 |
| `Item Reference Type No.` | Code | 30 | Ürün referansı türünün numarası | 5728 |
| `Service Item No.` | Code | 20 | Servis ürünü numarası | 5902 |
| `Appl.-to Service Entry` | Integer |  | Kapatılacak servis hareketi numarası | 5903 |
| `Service Item Line No.` | Integer |  | Servis ürünü satır numarası | 5904 |
| `Service Item Serial No.` | Code | 50 | Servis ürününün seri numarası | 5905 |
| `Service Item Line Description` | Text | 100 | Servis ürünü satırının açıklaması | 5906 |
| `Serv. Price Adjmt. Gr. Code` | Code | 10 | Servis fiyat düzeltme grubu kodu | 5907 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 5908 |
| `Needed by Date` | Date |  | İhtiyaç tarihi | 5910 |
| `Ship-to Code` | Code | 10 | Sevk adresi kodu | 5916 |
| `Quantity Consumed` | Decimal |  | Tüketilen miktar | 5918 |
| `Qty. Consumed (Base)` | Decimal |  | Tüketilen miktar (temel birimde) | 5920 |
| `Service Price Group Code` | Code | 10 | Servis fiyat grubu kodu | 5928 |
| `Fault Area Code` | Code | 10 | Arıza bölgesi kodu | 5929 |
| `Symptom Code` | Code | 10 | Belirti kodu | 5930 |
| `Fault Code` | Code | 10 | Arıza kodu | 5931 |
| `Resolution Code` | Code | 10 | Çözüm kodu | 5932 |
| `Exclude Warranty` | Boolean |  | Garanti dışı | 5933 |
| `Warranty` | Boolean |  | Garanti | 5934 |
| `Contract No.` | Code | 20 | Sözleşme numarası | 5936 |
| `Contract Disc. %` | Decimal |  | Sözleşme iskontosu (%) | 5938 |
| `Warranty Disc. %` | Decimal |  | Garanti iskontosu (%) | 5939 |
| `Component Line No.` | Integer |  | Bileşen satır numarası | 5965 |
| `Spare Part Action` | Option |  | Yedek parça işlemi (0 boş, 1 Kalıcı, 2 Geçici, 3 Bileşen değiştirildi, 4 Bileşen takıldı) | 5966 |
| `Fault Reason Code` | Code | 10 | Arıza nedeni kodu | 5967 |
| `Replaced Item No.` | Code | 20 | Değiştirilen parça numarası | 5968 |
| `Exclude Contract Discount` | Boolean |  | Sözleşme iskontosu uygulanmasın | 5969 |
| `Replaced Item Type` | Option |  | Değiştirilen parça türü (0 boş, 1 Servis ürünü, 2 Stok) | 5970 |
| `Price Adjmt. Status` | Option |  | Fiyat düzeltme durumu (0 boş, 1 Düzeltildi, 2 Değiştirildi) | 5994 |
| `Line Discount Type` | Option |  | Satır iskontosu türü (0 boş, 1 Garanti iskontosu, 2 Sözleşme iskontosu, 3 Satır iskontosu, 4 Elle) | 5997 |
| `Copy Components From` | Option |  | Bileşenlerin kopyalandığı kaynak (0 Yok, 1 Stok ürün ağacı, 2 Eski servis ürünü, 3 Seri numarasız eski servis ürünü) | 5999 |
| `Return Reason Code` | Code | 10 | İade nedeni kodu | 6608 |
| `Price Calculation Method` | Enum |  | Fiyat hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7000 |
| `Allow Line Disc.` | Boolean |  | Satır iskontosuna izin ver | 7001 |
| `Customer Disc. Group` | Code | 20 | Müşteri iskonto grubu | 7002 |
| `Sust. Account No.` | Code | 20 | Sürdürülebilirlik hesabı numarası; Sustainability eklentisi | 6210 |
| `Sust. Account Name` | Text | 100 | Sürdürülebilirlik hesabı adı; Sustainability eklentisi | 6211 |
| `Sust. Account Category` | Code | 20 | Sürdürülebilirlik hesabı kategorisi; Sustainability eklentisi | 6212 |
| `Sust. Account Subcategory` | Code | 20 | Sürdürülebilirlik hesabı alt kategorisi; Sustainability eklentisi | 6213 |
| `CO2e per Unit` | Decimal |  | Birim başına CO2 eşdeğeri; Sustainability eklentisi | 6214 |
| `Total CO2e` | Decimal |  | Toplam CO2 eşdeğeri; Sustainability eklentisi | 6215 |
| `Service Transaction Type Code` | Code | 20 | Hizmet işlem türü kodu; Service Declaration eklentisi | 5010 |
| `Applicable For Serv. Decl.` | Boolean |  | Hizmet beyanına girer; Service Declaration eklentisi | 5011 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Document No.` | [`Service Invoice Header`](#service-invoice-header) | No. ile eşleşir |
| `No.` | [`Standard Text`](20-genel.md#standard-text) | Code ile eşleşir; Type = boş iken |
| `No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Type = Item iken |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir; Type = Resource iken |
| `No.` | [`Service Cost`](#service-cost) | Code ile eşleşir; Type = Cost iken |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Type = G/L Account iken |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Posting Group` | [`Inventory Posting Group`](08-stok.md#inventory-posting-group) | Code ile eşleşir; Type = Item iken |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Code ile eşleşir |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | No. ile eşleşir |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Job Task No. ile eşleşir; Job No. = Job No. |
| `Work Type Code` | [`Work Type`](12-proje-kaynak.md#work-type) | Code ile eşleşir |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Code ile eşleşir |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Code ile eşleşir |
| `Attached to Line No.` | [`Service Invoice Line`](#service-invoice-line) | Line No. ile eşleşir; Document No. = Document No. |
| `Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Code ile eşleşir |
| `Area` | [`Area`](20-genel.md#area) | Code ile eşleşir |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Code ile eşleşir |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Code ile eşleşir |
| `VAT Clause Code` | [`VAT Clause`](17-kdv-vergi.md#vat-clause) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Item Category Code` | [`Item Category`](08-stok.md#item-category) | Code ile eşleşir |
| `Item Reference Unit of Measure` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Service Item No.` | [`Service Item`](#service-item) | No. ile eşleşir |
| `Serv. Price Adjmt. Gr. Code` | [`Service Price Adjustment Group`](#service-price-adjustment-group) | Code ile eşleşir |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Code ile eşleşir; Customer No. = Customer No. |
| `Service Price Group Code` | [`Service Price Group`](#service-price-group) | Code ile eşleşir |
| `Fault Area Code` | [`Fault Area`](#fault-area) | Code ile eşleşir |
| `Symptom Code` | [`Symptom Code`](#symptom-code) | Code ile eşleşir |
| `Fault Code` | [`Fault Code`](#fault-code) | Code ile eşleşir; Fault Area Code = Fault Area Code; Symptom Code = Symptom Code |
| `Resolution Code` | [`Resolution Code`](#resolution-code) | Code ile eşleşir |
| `Contract No.` | [`Service Contract Header`](#service-contract-header) | Contract No. ile eşleşir |
| `Fault Reason Code` | [`Fault Reason Code`](#fault-reason-code) | Code ile eşleşir |
| `Replaced Item No.` | [`Service Item`](#service-item) | No. ile eşleşir; Replaced Item Type = Service Item iken |
| `Replaced Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Replaced Item Type = Item iken |
| `Return Reason Code` | [`Return Reason`](20-genel.md#return-reason) | Code ile eşleşir |
| `Customer Disc. Group` | [`Customer Discount Group`](07-fiyat.md#customer-discount-group) | Code ile eşleşir |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | No. ile eşleşir |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Code ile eşleşir |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Code ile eşleşir; Category Code = Sust. Account Category |
| `Service Transaction Type Code` | [`Service Transaction Type`](29-diger-eklentiler.md#service-transaction-type) | Code ile eşleşir |

## Service Cr.Memo Header

Kaydedilmiş servis alacak dekontu başlıkları

> Tablo numarası 5994. SQL adı: Business Central'da `[ŞİRKET ADI$Service Cr_Memo Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Service Cr_Memo Header]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: E-Document Core `$e1d97edc-c239-46b4-8d84-6368bdf67c8b`; Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Customer No.` | Code | 20 | Müşteri numarası | 2 |
| `No.` | Code | 20 | Numara | 3 |
| `Bill-to Customer No.` | Code | 20 | Fatura kesilen müşteri numarası | 4 |
| `Bill-to Name` | Text | 100 | Fatura müşterisi: ad | 5 |
| `Bill-to Name 2` | Text | 50 | Fatura müşterisi: adın devamı | 6 |
| `Bill-to Address` | Text | 100 | Fatura müşterisi: adres | 7 |
| `Bill-to Address 2` | Text | 50 | Fatura müşterisi: adresin devamı | 8 |
| `Bill-to City` | Text | 30 | Fatura müşterisi: il/ilçe | 9 |
| `Bill-to Contact` | Text | 100 | Fatura müşterisi: ilgili kişi | 10 |
| `Your Reference` | Text | 35 | Karşı tarafın referansı | 11 |
| `Ship-to Code` | Code | 10 | Sevk adresi kodu | 12 |
| `Ship-to Name` | Text | 100 | Sevk adresi: ad | 13 |
| `Ship-to Name 2` | Text | 50 | Sevk adresi: adın devamı | 14 |
| `Ship-to Address` | Text | 100 | Sevk adresi: adres | 15 |
| `Ship-to Address 2` | Text | 50 | Sevk adresi: adresin devamı | 16 |
| `Ship-to City` | Text | 30 | Sevk adresi: il/ilçe | 17 |
| `Ship-to Contact` | Text | 100 | Sevk adresi: ilgili kişi | 18 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 20 |
| `Posting Description` | Text | 100 | Kayıt açıklaması | 22 |
| `Payment Terms Code` | Code | 10 | Ödeme koşulu kodu | 23 |
| `Due Date` | Date |  | Vade tarihi | 24 |
| `Payment Discount %` | Decimal |  | Peşin ödeme iskontosu (%) | 25 |
| `Pmt. Discount Date` | Date |  | Peşin ödeme iskontosu tarihi | 26 |
| `Shipment Method Code` | Code | 10 | Teslim şekli kodu | 27 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 28 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 29 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 30 |
| `Customer Posting Group` | Code | 20 | Müşteri muhasebe grubu | 31 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 32 |
| `Currency Factor` | Decimal |  | Kur çarpanı (döviz tutarı / yerel tutar) | 33 |
| `Customer Price Group` | Code | 10 | Müşteri fiyat grubu | 34 |
| `Prices Including VAT` | Boolean |  | Fiyatlar KDV dahil | 35 |
| `Invoice Disc. Code` | Code | 20 | Fatura iskontosu kodu | 37 |
| `Customer Disc. Group` | Code | 20 | Müşteri iskonto grubu | 40 |
| `Language Code` | Code | 10 | Dil kodu | 41 |
| `Format Region` | Text | 80 | Sayı ve tarih biçimi bölgesi | 42 |
| `Salesperson Code` | Code | 20 | Satış temsilcisi kodu | 43 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Service Comment Line | 46 |
| `No. Printed` | Integer |  | Yazdırılma sayısı | 47 |
| `Applies-to Doc. Type` | Enum |  | Kapatılacak belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 52 |
| `Applies-to Doc. No.` | Code | 20 | Kapatılacak belge numarası | 53 |
| `Bal. Account No.` | Code | 20 | Karşı hesap numarası | 55 |
| `Amount` | Decimal |  | Tutar; FlowField, SQL'de yok, kaynağı Service Cr.Memo Line | 60 |
| `Amount Including VAT` | Decimal |  | KDV dahil tutar; FlowField, SQL'de yok, kaynağı Service Cr.Memo Line | 61 |
| `VAT Registration No.` | Text | 20 | Vergi kimlik numarası (KDV sicil no) | 70 |
| `Reason Code` | Code | 10 | Neden kodu | 73 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 74 |
| `EU 3-Party Trade` | Boolean |  | AB üçlü ticareti | 75 |
| `Transaction Type` | Code | 10 | İşlem türü (Intrastat) | 76 |
| `Transport Method` | Code | 10 | Taşıma yöntemi (Intrastat) | 77 |
| `VAT Country/Region Code` | Code | 10 | KDV ülke/bölge kodu | 78 |
| `Name` | Text | 100 | Ad | 79 |
| `Name 2` | Text | 50 | Adın devamı | 80 |
| `Address` | Text | 100 | Adres | 81 |
| `Address 2` | Text | 50 | Adresin devamı | 82 |
| `City` | Text | 30 | İl/ilçe | 83 |
| `Contact Name` | Text | 100 | İlgili kişi adı | 84 |
| `Bill-to Post Code` | Code | 20 | Fatura müşterisi: posta kodu | 85 |
| `Bill-to County` | Text | 30 | Fatura müşterisi: bölge/eyalet | 86 |
| `Bill-to Country/Region Code` | Code | 10 | Fatura müşterisi: ülke/bölge kodu | 87 |
| `Post Code` | Code | 20 | Posta kodu | 88 |
| `County` | Text | 30 | Bölge/eyalet | 89 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 90 |
| `Ship-to Post Code` | Code | 20 | Sevk adresi: posta kodu | 91 |
| `Ship-to County` | Text | 30 | Sevk adresi: bölge/eyalet | 92 |
| `Ship-to Country/Region Code` | Code | 10 | Sevk adresi: ülke/bölge kodu | 93 |
| `Bal. Account Type` | Enum |  | Karşı hesap türü (0 Ana hesap, 1 Banka hesabı) | 94 |
| `Exit Point` | Code | 10 | Çıkış noktası | 97 |
| `Correction` | Boolean |  | Düzeltme kaydı (borç/alacak eksi tutarla) | 98 |
| `Document Date` | Date |  | Belge tarihi | 99 |
| `External Document No.` | Code | 35 | Dış belge numarası | 100 |
| `Area` | Code | 10 | Alan (Intrastat) | 101 |
| `Transaction Specification` | Code | 10 | İşlem ayrıntısı (Intrastat) | 102 |
| `Payment Method Code` | Code | 10 | Ödeme yöntemi kodu | 104 |
| `Shipping Agent Code` | Code | 10 | Nakliyeci kodu | 105 |
| `Pre-Assigned No. Series` | Code | 20 | Taslak belgenin numara serisi | 107 |
| `No. Series` | Code | 20 | Numara serisi | 108 |
| `Pre-Assigned No.` | Code | 20 | Taslak belge numarası | 111 |
| `User ID` | Code | 50 | Kullanıcı | 112 |
| `Source Code` | Code | 10 | Kaynak kodu | 113 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 114 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi | 115 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 116 |
| `VAT Base Discount %` | Decimal |  | KDV matrahı iskontosu (%) | 119 |
| `Company Bank Account Code` | Code | 20 | Şirketin banka hesabı kodu | 129 |
| `VAT Reporting Date` | Date |  | KDV raporlama tarihi | 131 |
| `Work Description` | Blob |  | İş açıklaması | 200 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Document Exchange Identifier` | Text | 50 | Belge alışverişi tanımlayıcısı | 710 |
| `Document Exchange Status` | Enum |  | Belge alışverişi durumu (0 Gönderilmedi, 1 Belge alışverişi hizmetine gönderildi, 2 Alıcıya teslim edildi, 3 Teslim edilemedi, 4 Alıcı bağlantısı bekliyor) | 711 |
| `Doc. Exch. Original Identifier` | Text | 50 | Belge alışverişi özgün tanımlayıcısı | 712 |
| `Contact No.` | Code | 20 | İlgili kişi numarası | 5052 |
| `Bill-to Contact No.` | Code | 20 | Fatura kesilen ilgili kişi numarası | 5053 |
| `Responsibility Center` | Code | 10 | Sorumluluk merkezi | 5700 |
| `Shipping Agent Service Code` | Code | 10 | Nakliyeci hizmet kodu | 5794 |
| `Description` | Text | 100 | Açıklama | 5902 |
| `Service Order Type` | Code | 10 | Servis siparişi türü | 5904 |
| `Link Service to Service Item` | Boolean |  | Servisi servis ürününe bağla | 5905 |
| `Priority` | Option |  | Öncelik (0 Düşük, 1 Orta, 2 Yüksek) | 5907 |
| `Allocated Hours` | Decimal |  | Ayrılan saat; FlowField, SQL'de yok, kaynağı Service Order Allocation | 5911 |
| `Phone No.` | Text | 30 | Telefon | 5915 |
| `E-Mail` | Text | 80 | E-posta | 5916 |
| `Phone No. 2` | Text | 30 | İkinci telefon | 5917 |
| `Fax No.` | Text | 30 | Faks | 5918 |
| `No. of Unallocated Items` | Integer |  | Atanmamış ürün sayısı; FlowField, SQL'de yok, kaynağı Service Item Line | 5921 |
| `Order Time` | Time |  | Sipariş saati | 5923 |
| `Default Response Time (Hours)` | Decimal |  | Varsayılan yanıt süresi (saat) | 5924 |
| `Actual Response Time (Hours)` | Decimal |  | Gerçekleşen yanıt süresi (saat) | 5925 |
| `Service Time (Hours)` | Decimal |  | Servis süresi (saat) | 5926 |
| `Response Date` | Date |  | Yanıt tarihi | 5927 |
| `Response Time` | Time |  | Yanıt saati | 5928 |
| `Starting Date` | Date |  | Başlangıç tarihi | 5929 |
| `Starting Time` | Time |  | Başlangıç saati | 5930 |
| `Finishing Date` | Date |  | Bitiş tarihi | 5931 |
| `Finishing Time` | Time |  | Bitiş saati | 5932 |
| `Contract Serv. Hours Exist` | Boolean |  | Sözleşmede servis saati var; FlowField, SQL'de yok, kaynağı Service Hour | 5933 |
| `Reallocation Needed` | Boolean |  | Yeniden atama gerekli; FlowField, SQL'de yok, kaynağı Service Order Allocation | 5934 |
| `Notify Customer` | Option |  | Müşteri bilgilendirme yolu (0 Hayır, 1 1. telefonla, 2 2. telefonla, 3 Faksla, 4 E-postayla) | 5936 |
| `Max. Labor Unit Price` | Decimal |  | En yüksek işçilik birim fiyatı | 5937 |
| `Warning Status` | Option |  | Uyarı durumu (0 boş, 1 Birinci uyarı, 2 İkinci uyarı, 3 Üçüncü uyarı) | 5938 |
| `No. of Allocations` | Integer |  | Atama sayısı; FlowField, SQL'de yok, kaynağı Service Order Allocation | 5939 |
| `Contract No.` | Code | 20 | Sözleşme numarası | 5940 |
| `Type Filter` | Option |  | Tür süzgeci (0 boş, 1 Kaynak, 2 Stok, 3 Servis maliyeti, 4 Servis sözleşmesi); FlowFilter, SQL'de yok | 5951 |
| `Customer Filter` | Code | 20 | Müşteri süzgeci; FlowFilter, SQL'de yok | 5952 |
| `Resource Filter` | Code | 20 | Kaynak süzgeci; FlowFilter, SQL'de yok | 5953 |
| `Contract Filter` | Code | 20 | Sözleşme süzgeci; FlowFilter, SQL'de yok | 5954 |
| `Ship-to Fax No.` | Text | 30 | Sevk adresi: faks | 5955 |
| `Ship-to E-Mail` | Text | 80 | Sevk adresi: e-posta | 5956 |
| `Resource Group Filter` | Code | 20 | Kaynak grubu süzgeci; FlowFilter, SQL'de yok | 5957 |
| `Ship-to Phone` | Text | 30 | Sevk adresi: telefon | 5958 |
| `Ship-to Phone 2` | Text | 30 | Sevk adresi: ikinci telefon | 5959 |
| `Service Zone Filter` | Code | 10 | Servis bölgesi süzgeci; FlowFilter, SQL'de yok | 5966 |
| `Service Zone Code` | Code | 10 | Servis bölgesi kodu | 5968 |
| `Expected Finishing Date` | Date |  | Beklenen bitiş tarihi | 5981 |
| `Price Calculation Method` | Enum |  | Fiyat hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7000 |
| `Allow Line Disc.` | Boolean |  | Satır iskontosuna izin ver | 7001 |
| `Quote No.` | Code | 20 | Teklif numarası | 9001 |
| `QR Code Image` | MediaSet |  | Karekod resmi; E-Document Core eklentisi | 6165 |
| `QR Code Base64` | Blob |  | Karekod (Base64 metin); E-Document Core eklentisi | 6166 |
| `Sustainability Lines Exist` | Boolean |  | Sürdürülebilirlik satırı var; FlowField, SQL'de yok, kaynağı Service Cr.Memo Line; Sustainability eklentisi | 6210 |
| `Total CO2e` | Decimal |  | Toplam CO2 eşdeğeri; FlowField, SQL'de yok, kaynağı Sustainability Value Entry; Sustainability eklentisi | 6211 |
| `Applicable For Serv. Decl.` | Boolean |  | Hizmet beyanına girer; Service Declaration eklentisi | 5010 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Bill-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Code ile eşleşir; Customer No. = Customer No. |
| `Ship-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Code ile eşleşir |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Code ile eşleşir |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Customer Posting Group` | [`Customer Posting Group`](02-musteri.md#customer-posting-group) | Code ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Code ile eşleşir |
| `Customer Disc. Group` | [`Customer Discount Group`](07-fiyat.md#customer-discount-group) | Code ile eşleşir |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |
| `Salesperson Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Code ile eşleşir |
| `Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Bal. Account Type = G/L Account iken |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Bal. Account Type = Bank Account iken |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Code ile eşleşir |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Code ile eşleşir |
| `VAT Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir |
| `Bill-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir |
| `Bill-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Ship-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Code ile eşleşir |
| `Area` | [`Area`](20-genel.md#area) | Code ile eşleşir |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Code ile eşleşir |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Code ile eşleşir |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Code ile eşleşir |
| `Pre-Assigned No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `Company Bank Account Code` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Currency Code = Currency Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Bill-to Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Code ile eşleşir; Shipping Agent Code = Shipping Agent Code |
| `Service Order Type` | [`Service Order Type`](#service-order-type) | Code ile eşleşir |
| `Contract No.` | [`Service Contract Header`](#service-contract-header) | Contract No. ile eşleşir; Customer No. = Customer No.; Ship-to Code = Ship-to Code; Bill-to Customer No. = Bill-to Customer No. |
| `Service Zone Code` | [`Service Zone`](#service-zone) | Code ile eşleşir |

## Service Cr.Memo Line

Kaydedilmiş servis alacak dekontu satırları

> Tablo numarası 5995. SQL adı: Business Central'da `[ŞİRKET ADI$Service Cr_Memo Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Service Cr_Memo Line]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`.

**Birincil anahtar:** `Document No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Customer No.` | Code | 20 | Müşteri numarası | 2 |
| `Document No.` | Code | 20 | Belge numarası | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Type` | Enum |  | Tür (0 boş, 1 Stok, 2 Kaynak, 3 Maliyet, 4 Ana hesap) | 5 |
| `No.` | Code | 20 | Numara | 6 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 7 |
| `Posting Group` | Code | 20 | Muhasebe grubu | 8 |
| `Description` | Text | 100 | Açıklama | 11 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 12 |
| `Unit of Measure` | Text | 50 | Ölçü birimi | 13 |
| `Quantity` | Decimal |  | Miktar | 15 |
| `Unit Price` | Decimal |  | Birim satış fiyatı | 22 |
| `Unit Cost (LCY)` | Decimal |  | Birim maliyet, yerel para biriminde | 23 |
| `VAT %` | Decimal |  | KDV oranı (%) | 25 |
| `Line Discount %` | Decimal |  | Satır iskontosu (%) | 27 |
| `Line Discount Amount` | Decimal |  | Satır iskontosu tutarı | 28 |
| `Amount` | Decimal |  | Tutar | 29 |
| `Amount Including VAT` | Decimal |  | KDV dahil tutar | 30 |
| `Allow Invoice Disc.` | Boolean |  | Fatura iskontosuna izin ver | 32 |
| `Gross Weight` | Decimal |  | Brüt ağırlık | 34 |
| `Net Weight` | Decimal |  | Net ağırlık | 35 |
| `Units per Parcel` | Decimal |  | Koli başına birim | 36 |
| `Unit Volume` | Decimal |  | Birim hacim | 37 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 40 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 41 |
| `Customer Price Group` | Code | 10 | Müşteri fiyat grubu | 42 |
| `Job No.` | Code | 20 | Proje numarası | 45 |
| `Job Task No.` | Code | 20 | Proje görevi numarası | 46 |
| `Work Type Code` | Code | 10 | İş türü kodu | 52 |
| `Shipment No.` | Code | 20 | Sevkiyat numarası | 63 |
| `Bill-to Customer No.` | Code | 20 | Fatura kesilen müşteri numarası | 68 |
| `Inv. Discount Amount` | Decimal |  | Fatura iskontosu tutarı | 69 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 74 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 75 |
| `VAT Calculation Type` | Enum |  | KDV hesaplama türü (0 Normal KDV, 1 Sorumlu sıfatıyla KDV, 2 Tamamı KDV, 3 Satış vergisi, 4 KDV'ye tabi değil) | 77 |
| `Transaction Type` | Code | 10 | İşlem türü (Intrastat) | 78 |
| `Transport Method` | Code | 10 | Taşıma yöntemi (Intrastat) | 79 |
| `Attached to Line No.` | Integer |  | Bağlı olduğu satır numarası | 80 |
| `Exit Point` | Code | 10 | Çıkış noktası | 81 |
| `Area` | Code | 10 | Alan (Intrastat) | 82 |
| `Transaction Specification` | Code | 10 | İşlem ayrıntısı (Intrastat) | 83 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 85 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi | 86 |
| `Tax Group Code` | Code | 20 | Satış vergisi grubu kodu | 87 |
| `VAT Clause Code` | Code | 20 | KDV açıklama maddesi kodu | 88 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 89 |
| `VAT Prod. Posting Group` | Code | 20 | KDV ürün muhasebe grubu | 90 |
| `VAT Base Amount` | Decimal |  | KDV matrahı | 99 |
| `Unit Cost` | Decimal |  | Birim maliyet | 100 |
| `System-Created Entry` | Boolean |  | Sistem tarafından oluşturuldu | 101 |
| `Line Amount` | Decimal |  | Satır tutarı | 103 |
| `VAT Difference` | Decimal |  | KDV farkı | 104 |
| `VAT Identifier` | Code | 20 | KDV tanımlayıcısı | 106 |
| `Pmt. Discount Amount` | Decimal |  | Peşin iskontosu tutarı | 145 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Job Planning Line No.` | Integer |  | Proje planlama satırı numarası | 1019 |
| `Variant Code` | Code | 10 | Varyant kodu | 5402 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 5403 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 5404 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 5407 |
| `Quantity (Base)` | Decimal |  | Miktar (temel birimde) | 5415 |
| `Responsibility Center` | Code | 10 | Sorumluluk merkezi | 5700 |
| `Item Category Code` | Code | 20 | Stok kategorisi kodu | 5709 |
| `Nonstock` | Boolean |  | Katalog ürünü | 5710 |
| `Item Reference No.` | Code | 50 | Ürün referans numarası | 5725 |
| `Item Reference Unit of Measure` | Code | 10 | Ürün referansının ölçü birimi | 5726 |
| `Item Reference Type` | Enum |  | Ürün referansı türü (0 boş, 1 Müşteri, 2 Satıcı, 3 Barkod) | 5727 |
| `Item Reference Type No.` | Code | 30 | Ürün referansı türünün numarası | 5728 |
| `Appl.-from Item Entry` | Integer |  | Kaynak stok hareketi numarası (iadede maliyet için) | 5811 |
| `Service Item No.` | Code | 20 | Servis ürünü numarası | 5902 |
| `Appl.-to Service Entry` | Integer |  | Kapatılacak servis hareketi numarası | 5903 |
| `Service Item Serial No.` | Code | 50 | Servis ürününün seri numarası | 5905 |
| `Service Item Line Description` | Text | 100 | Servis ürünü satırının açıklaması | 5906 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 5908 |
| `Needed by Date` | Date |  | İhtiyaç tarihi | 5910 |
| `Ship-to Code` | Code | 10 | Sevk adresi kodu | 5916 |
| `Service Price Group Code` | Code | 10 | Servis fiyat grubu kodu | 5928 |
| `Fault Area Code` | Code | 10 | Arıza bölgesi kodu | 5929 |
| `Symptom Code` | Code | 10 | Belirti kodu | 5930 |
| `Fault Code` | Code | 10 | Arıza kodu | 5931 |
| `Resolution Code` | Code | 10 | Çözüm kodu | 5932 |
| `Exclude Warranty` | Boolean |  | Garanti dışı | 5933 |
| `Warranty` | Boolean |  | Garanti | 5934 |
| `Contract No.` | Code | 20 | Sözleşme numarası | 5936 |
| `Contract Disc. %` | Decimal |  | Sözleşme iskontosu (%) | 5938 |
| `Warranty Disc. %` | Decimal |  | Garanti iskontosu (%) | 5939 |
| `Component Line No.` | Integer |  | Bileşen satır numarası | 5965 |
| `Spare Part Action` | Option |  | Yedek parça işlemi (0 boş, 1 Kalıcı, 2 Geçici, 3 Bileşen değiştirildi, 4 Bileşen takıldı) | 5966 |
| `Fault Reason Code` | Code | 10 | Arıza nedeni kodu | 5967 |
| `Replaced Item No.` | Code | 20 | Değiştirilen parça numarası | 5968 |
| `Exclude Contract Discount` | Boolean |  | Sözleşme iskontosu uygulanmasın | 5969 |
| `Price Adjmt. Status` | Option |  | Fiyat düzeltme durumu (0 boş, 1 Düzeltildi, 2 Değiştirildi) | 5994 |
| `Line Discount Type` | Option |  | Satır iskontosu türü (0 boş, 1 Garanti iskontosu, 2 Sözleşme iskontosu, 3 Satır iskontosu, 4 Elle) | 5997 |
| `Copy Components From` | Option |  | Bileşenlerin kopyalandığı kaynak (0 Yok, 1 Stok ürün ağacı, 2 Eski servis ürünü, 3 Seri numarasız eski servis ürünü) | 5999 |
| `Return Reason Code` | Code | 10 | İade nedeni kodu | 6608 |
| `Price Calculation Method` | Enum |  | Fiyat hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7000 |
| `Allow Line Disc.` | Boolean |  | Satır iskontosuna izin ver | 7001 |
| `Customer Disc. Group` | Code | 20 | Müşteri iskonto grubu | 7002 |
| `Sust. Account No.` | Code | 20 | Sürdürülebilirlik hesabı numarası; Sustainability eklentisi | 6210 |
| `Sust. Account Name` | Text | 100 | Sürdürülebilirlik hesabı adı; Sustainability eklentisi | 6211 |
| `Sust. Account Category` | Code | 20 | Sürdürülebilirlik hesabı kategorisi; Sustainability eklentisi | 6212 |
| `Sust. Account Subcategory` | Code | 20 | Sürdürülebilirlik hesabı alt kategorisi; Sustainability eklentisi | 6213 |
| `CO2e per Unit` | Decimal |  | Birim başına CO2 eşdeğeri; Sustainability eklentisi | 6214 |
| `Total CO2e` | Decimal |  | Toplam CO2 eşdeğeri; Sustainability eklentisi | 6215 |
| `Service Transaction Type Code` | Code | 20 | Hizmet işlem türü kodu; Service Declaration eklentisi | 5010 |
| `Applicable For Serv. Decl.` | Boolean |  | Hizmet beyanına girer; Service Declaration eklentisi | 5011 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Document No.` | [`Service Cr.Memo Header`](#service-crmemo-header) | No. ile eşleşir |
| `No.` | [`Standard Text`](20-genel.md#standard-text) | Code ile eşleşir; Type = boş iken |
| `No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Type = Item iken |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir; Type = Resource iken |
| `No.` | [`Service Cost`](#service-cost) | Code ile eşleşir; Type = Cost iken |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Type = G/L Account iken |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Posting Group` | [`Inventory Posting Group`](08-stok.md#inventory-posting-group) | Code ile eşleşir; Type = Item iken |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Code ile eşleşir |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | No. ile eşleşir |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Job Task No. ile eşleşir; Job No. = Job No. |
| `Work Type Code` | [`Work Type`](12-proje-kaynak.md#work-type) | Code ile eşleşir |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Code ile eşleşir |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Code ile eşleşir |
| `Attached to Line No.` | [`Service Cr.Memo Line`](#service-crmemo-line) | Line No. ile eşleşir; Document No. = Document No. |
| `Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Code ile eşleşir |
| `Area` | [`Area`](20-genel.md#area) | Code ile eşleşir |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Code ile eşleşir |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Code ile eşleşir |
| `VAT Clause Code` | [`VAT Clause`](17-kdv-vergi.md#vat-clause) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Item Category Code` | [`Item Category`](08-stok.md#item-category) | Code ile eşleşir |
| `Item Reference Unit of Measure` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Service Item No.` | [`Service Item`](#service-item) | No. ile eşleşir |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Code ile eşleşir; Customer No. = Customer No. |
| `Service Price Group Code` | [`Service Price Group`](#service-price-group) | Code ile eşleşir |
| `Fault Area Code` | [`Fault Area`](#fault-area) | Code ile eşleşir |
| `Symptom Code` | [`Symptom Code`](#symptom-code) | Code ile eşleşir |
| `Fault Code` | [`Fault Code`](#fault-code) | Code ile eşleşir; Fault Area Code = Fault Area Code; Symptom Code = Symptom Code |
| `Resolution Code` | [`Resolution Code`](#resolution-code) | Code ile eşleşir |
| `Contract No.` | [`Service Contract Header`](#service-contract-header) | Contract No. ile eşleşir |
| `Fault Reason Code` | [`Fault Reason Code`](#fault-reason-code) | Code ile eşleşir |
| `Replaced Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Return Reason Code` | [`Return Reason`](20-genel.md#return-reason) | Code ile eşleşir |
| `Customer Disc. Group` | [`Customer Discount Group`](07-fiyat.md#customer-discount-group) | Code ile eşleşir |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | No. ile eşleşir |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Code ile eşleşir |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Code ile eşleşir; Category Code = Sust. Account Category |
| `Service Transaction Type Code` | [`Service Transaction Type`](29-diger-eklentiler.md#service-transaction-type) | Code ile eşleşir |

## Service Item

Servis ürünü kartı (müşterideki cihaz)

> Tablo numarası 5940. SQL adı: Business Central'da `[ŞİRKET ADI$Service Item$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Service Item]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Field Service Integration `$1ba1031e-eae9-4f20-b9d2-d19b6d1e3f29`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Servis ürünü numarası | 1 |
| `Serial No.` | Code | 50 | Seri numarası | 2 |
| `Service Item Group Code` | Code | 10 | Servis ürünü grubu kodu | 3 |
| `Description` | Text | 100 | Açıklama | 4 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 5 |
| `Status` | Enum |  | Durum (0 boş, 1 Kendi servis ürünümüz, 2 Takılı, 3 Geçici takılı, 4 Arızalı) | 6 |
| `Priority` | Enum |  | Öncelik (0 Düşük, 1 Orta, 2 Yüksek) | 7 |
| `Customer No.` | Code | 20 | Müşteri numarası | 8 |
| `Ship-to Code` | Code | 10 | Sevk adresi kodu | 9 |
| `Item No.` | Code | 20 | Stok numarası | 10 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 11 |
| `Location of Service Item` | Text | 30 | Servis ürününün bulunduğu yer | 12 |
| `Sales Unit Price` | Decimal |  | Birim satış fiyatı | 13 |
| `Sales Unit Cost` | Decimal |  | Satıştaki birim maliyet | 14 |
| `Warranty Starting Date (Labor)` | Date |  | İşçilik garantisi başlangıcı | 15 |
| `Warranty Ending Date (Labor)` | Date |  | İşçilik garantisi bitişi | 16 |
| `Warranty Starting Date (Parts)` | Date |  | Parça garantisi başlangıcı | 17 |
| `Warranty Ending Date (Parts)` | Date |  | Parça garantisi bitişi | 18 |
| `Warranty % (Parts)` | Decimal |  | Parça garantisi oranı (%) | 19 |
| `Warranty % (Labor)` | Decimal |  | İşçilik garantisi oranı (%) | 20 |
| `Response Time (Hours)` | Decimal |  | Yanıt süresi (saat) | 21 |
| `Installation Date` | Date |  | Kurulum tarihi | 22 |
| `Sales Date` | Date |  | Satış tarihi | 23 |
| `Last Service Date` | Date |  | Son servis tarihi | 24 |
| `Default Contract Value` | Decimal |  | Varsayılan sözleşme değeri | 25 |
| `Default Contract Discount %` | Decimal |  | Varsayılan sözleşme iskontosu (%) | 26 |
| `No. of Active Contracts` | Integer |  | Etkin sözleşme sayısı; FlowField, SQL'de yok, kaynağı Service Contract Line | 28 |
| `Vendor No.` | Code | 20 | Satıcı numarası | 33 |
| `Vendor Item No.` | Code | 50 | Satıcının ürün numarası | 34 |
| `Blocked` | Enum |  | Bloke (0 boş, 10 Servis sözleşmesi, 20 Hepsi) | 40 |
| `No. Series` | Code | 20 | Numara serisi | 47 |
| `Item Description` | Text | 100 | Stok açıklaması; FlowField, SQL'de yok, kaynağı Item | 48 |
| `Name` | Text | 100 | Ad; FlowField, SQL'de yok, kaynağı Customer | 49 |
| `Address` | Text | 100 | Adres; FlowField, SQL'de yok, kaynağı Customer | 50 |
| `Address 2` | Text | 50 | Adresin devamı; FlowField, SQL'de yok, kaynağı Customer | 51 |
| `Post Code` | Code | 20 | Posta kodu; FlowField, SQL'de yok, kaynağı Customer | 52 |
| `City` | Text | 30 | İl/ilçe; FlowField, SQL'de yok, kaynağı Customer | 53 |
| `Contact` | Text | 100 | İlgili kişi; FlowField, SQL'de yok, kaynağı Customer | 54 |
| `Phone No.` | Text | 30 | Telefon; FlowField, SQL'de yok, kaynağı Customer | 55 |
| `Ship-to Name` | Text | 100 | Sevk adresi: ad; FlowField, SQL'de yok, kaynağı Ship-to Address | 56 |
| `Ship-to Address` | Text | 100 | Sevk adresi: adres; FlowField, SQL'de yok, kaynağı Ship-to Address | 57 |
| `Ship-to Address 2` | Text | 50 | Sevk adresi: adresin devamı; FlowField, SQL'de yok, kaynağı Ship-to Address | 58 |
| `Ship-to Post Code` | Code | 20 | Sevk adresi: posta kodu; FlowField, SQL'de yok, kaynağı Ship-to Address | 59 |
| `Ship-to City` | Text | 30 | Sevk adresi: il/ilçe; FlowField, SQL'de yok, kaynağı Ship-to Address | 60 |
| `Ship-to Contact` | Text | 100 | Sevk adresi: ilgili kişi; FlowField, SQL'de yok, kaynağı Ship-to Address | 61 |
| `Ship-to Phone No.` | Text | 30 | Sevk adresi: telefon; FlowField, SQL'de yok, kaynağı Ship-to Address | 62 |
| `Usage (Cost)` | Decimal |  | Kullanım maliyeti; FlowField, SQL'de yok, kaynağı Service Ledger Entry | 63 |
| `Usage (Amount)` | Decimal |  | Kullanım tutarı; FlowField, SQL'de yok, kaynağı Service Ledger Entry | 64 |
| `Invoiced Amount` | Decimal |  | Faturalanan tutar; FlowField, SQL'de yok, kaynağı Service Ledger Entry | 65 |
| `Total Quantity` | Decimal |  | Toplam miktar; FlowField, SQL'de yok, kaynağı Service Ledger Entry | 66 |
| `Total Qty. Invoiced` | Decimal |  | Faturalanan toplam miktar; FlowField, SQL'de yok, kaynağı Service Ledger Entry | 67 |
| `Resources Used` | Decimal |  | Kullanılan kaynak tutarı; FlowField, SQL'de yok, kaynağı Service Ledger Entry | 68 |
| `Parts Used` | Decimal |  | Kullanılan parça tutarı; FlowField, SQL'de yok, kaynağı Service Ledger Entry | 69 |
| `Cost Used` | Decimal |  | Kullanılan masraf tutarı; FlowField, SQL'de yok, kaynağı Service Ledger Entry | 70 |
| `Vendor Name` | Text | 100 | Satıcı adı; FlowField, SQL'de yok, kaynağı Vendor | 71 |
| `Vendor Item Name` | Text | 100 | Satıcının ürün adı | 72 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Service Comment Line | 73 |
| `Service Item Components` | Boolean |  | Servis ürününün bileşeni var; FlowField, SQL'de yok, kaynağı Service Item Component | 74 |
| `Preferred Resource` | Code | 20 | Tercih edilen kaynak | 75 |
| `Variant Code` | Code | 10 | Varyant kodu | 76 |
| `County` | Text | 30 | Bölge/eyalet; FlowField, SQL'de yok, kaynağı Customer | 77 |
| `Ship-to County` | Text | 30 | Sevk adresi: bölge/eyalet; FlowField, SQL'de yok, kaynağı Ship-to Address | 78 |
| `Contract Cost` | Decimal |  | Sözleşme maliyeti; FlowField, SQL'de yok, kaynağı Service Ledger Entry | 79 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu; FlowField, SQL'de yok, kaynağı Customer | 81 |
| `Ship-to Country/Region Code` | Code | 10 | Sevk adresi: ülke/bölge kodu; FlowField, SQL'de yok, kaynağı Ship-to Address | 82 |
| `Name 2` | Text | 50 | Adın devamı; FlowField, SQL'de yok, kaynağı Customer | 83 |
| `Ship-to Name 2` | Text | 50 | Sevk adresi: adın devamı; FlowField, SQL'de yok, kaynağı Ship-to Address | 84 |
| `Service Price Group Code` | Code | 10 | Servis fiyat grubu kodu | 85 |
| `Default Contract Cost` | Decimal |  | Varsayılan sözleşme maliyeti | 86 |
| `Prepaid Amount` | Decimal |  | Peşin alınan tutar; FlowField, SQL'de yok, kaynağı Service Ledger Entry | 87 |
| `Search Description` | Code | 100 | Arama açıklaması | 88 |
| `Service Contracts` | Boolean |  | Servis sözleşmesi var; FlowField, SQL'de yok, kaynağı Service Contract Line | 89 |
| `Total Qty. Consumed` | Decimal |  | Tüketilen toplam miktar; FlowField, SQL'de yok, kaynağı Service Ledger Entry | 90 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 100 |
| `Type Filter` | Enum |  | Tür süzgeci (0 boş, 1 Kaynak, 2 Stok, 3 Servis maliyeti, 4 Servis sözleşmesi, 5 Ana hesap); FlowFilter, SQL'de yok | 101 |
| `Contract Filter` | Code | 20 | Sözleşme süzgeci; FlowFilter, SQL'de yok | 102 |
| `Service Order Filter` | Code | 20 | Servis siparişi süzgeci; FlowFilter, SQL'de yok | 103 |
| `Sales/Serv. Shpt. Document No.` | Code | 20 | Satış/servis sevkiyatı belge numarası | 104 |
| `Sales/Serv. Shpt. Line No.` | Integer |  | Satış/servis sevkiyatı satır numarası | 105 |
| `Shipment Type` | Enum |  | Sevkiyat türü (0 Satış, 1 Servis) | 106 |
| `Ship-to E-Mail` | Text | 80 | Sevk adresi: e-posta; FlowField, SQL'de yok, kaynağı Ship-to Address | 211 |
| `Coupled to FS` | Boolean |  | Field Service kaydıyla eşlendi; FlowField, SQL'de yok, kaynağı CRM Integration Record; Field Service Integration eklentisi | 12000 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Service Item Group Code` | [`Service Item Group`](#service-item-group) | Code ile eşleşir |
| `Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Code ile eşleşir; Customer No. = Customer No. |
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No.; Item No. ≠ '' iken |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Preferred Resource` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Service Price Group Code` | [`Service Price Group`](#service-price-group) | Code ile eşleşir |
| `Sales/Serv. Shpt. Document No.` | [`Sales Shipment Line`](05-satis.md#sales-shipment-line) | Document No. ile eşleşir; Shipment Type = Sales iken |
| `Sales/Serv. Shpt. Document No.` | [`Service Shipment Line`](#service-shipment-line) | Document No. ile eşleşir; Shipment Type = Service iken |
| `Sales/Serv. Shpt. Line No.` | [`Sales Shipment Line`](05-satis.md#sales-shipment-line) | Line No. ile eşleşir; Document No. = Sales/Serv. Shpt. Document No.; Shipment Type = Sales iken |
| `Sales/Serv. Shpt. Line No.` | [`Service Shipment Line`](#service-shipment-line) | Line No. ile eşleşir; Document No. = Sales/Serv. Shpt. Document No.; Shipment Type = Service iken |

## Service Item Component

Servis ürününün bileşenleri

> Tablo numarası 5941. SQL adı: Business Central'da `[ŞİRKET ADI$Service Item Component$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Service Item Component]`.

**Birincil anahtar:** `Active`, `Parent Service Item No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Parent Service Item No.` | Code | 20 | Üst servis ürünü numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Active` | Boolean |  | Etkin | 4 |
| `Type` | Enum |  | Tür (0 Servis ürünü, 1 Stok) | 5 |
| `No.` | Code | 20 | Numara | 6 |
| `Date Installed` | Date |  | Takılma tarihi | 7 |
| `Variant Code` | Code | 10 | Varyant kodu | 8 |
| `Serial No.` | Code | 50 | Seri numarası | 11 |
| `Description` | Text | 100 | Açıklama | 12 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 13 |
| `Service Order No.` | Code | 20 | Servis siparişi numarası | 15 |
| `From Line No.` | Integer |  | Kaynak satır numarası | 16 |
| `Last Date Modified` | Date |  | Son değişiklik tarihi | 17 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Parent Service Item No.` | [`Service Item`](#service-item) | No. ile eşleşir |
| `No.` | [`Service Item`](#service-item) | No. ile eşleşir; Type = Service Item iken |
| `No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Type = Item iken |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = No.; Type = Item iken |

## Service Item Group

Servis ürünü grupları

> Tablo numarası 5904. SQL adı: Business Central'da `[ŞİRKET ADI$Service Item Group$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Service Item Group]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Create Service Item` | Boolean |  | Satışta servis ürünü oluştur | 3 |
| `Default Contract Discount %` | Decimal |  | Varsayılan sözleşme iskontosu (%) | 4 |
| `Default Serv. Price Group Code` | Code | 10 | Varsayılan servis fiyat grubu kodu | 5 |
| `Default Response Time (Hours)` | Decimal |  | Varsayılan yanıt süresi (saat) | 6 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Default Serv. Price Group Code` | [`Service Price Group`](#service-price-group) | Code ile eşleşir |

## Service Item Log

Servis ürünü değişiklik günlüğü

> Tablo numarası 5942. SQL adı: Business Central'da `[ŞİRKET ADI$Service Item Log$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Service Item Log]`.

**Birincil anahtar:** `Service Item No.`, `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Service Item No.` | Code | 20 | Servis ürünü numarası | 1 |
| `Entry No.` | Integer |  | Kayıt numarası | 2 |
| `Event No.` | Integer |  | Olay numarası | 3 |
| `Document No.` | Code | 20 | Belge numarası | 4 |
| `After` | Text | 50 | Sonraki değer | 5 |
| `Before` | Text | 50 | Önceki değer | 6 |
| `Change Date` | Date |  | Değişiklik tarihi | 7 |
| `Change Time` | Time |  | Değişiklik saati | 8 |
| `User ID` | Code | 50 | Kullanıcı | 9 |
| `Document Type` | Option |  | Belge türü (0 boş, 1 Teklif, 2 Sipariş, 3 Sözleşme) | 10 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Service Item No.` | [`Service Item`](#service-item) | No. ile eşleşir |
| `Document No.` | [`Service Header`](#service-header) | No. ile eşleşir; Document Type = Quote iken |
| `Document No.` | [`Service Contract Header`](#service-contract-header) | Contract No. ile eşleşir; Document Type = Contract iken |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |

## Service Ledger Entry

Servis hareketleri

> Tablo numarası 5907. SQL adı: Business Central'da `[ŞİRKET ADI$Service Ledger Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Service Ledger Entry]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Service Contract No.` | Code | 20 | Servis sözleşmesi numarası | 2 |
| `Document Type` | Enum |  | Belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme, 7 Sevkiyat) | 3 |
| `Document No.` | Code | 20 | Belge numarası | 4 |
| `Serv. Contract Acc. Gr. Code` | Code | 10 | Servis sözleşmesi hesap grubu kodu | 5 |
| `Document Line No.` | Integer |  | Belge satır numarası | 6 |
| `Moved from Prepaid Acc.` | Boolean |  | Peşin alınanlar hesabından aktarıldı | 8 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 9 |
| `Amount (LCY)` | Decimal |  | Tutar, yerel para biriminde | 11 |
| `Customer No.` | Code | 20 | Müşteri numarası | 12 |
| `Ship-to Code` | Code | 10 | Sevk adresi kodu | 13 |
| `Item No. (Serviced)` | Code | 20 | Servis verilen stok numarası | 14 |
| `Serial No. (Serviced)` | Code | 50 | Servis verilen ürünün seri numarası | 15 |
| `User ID` | Code | 50 | Kullanıcı | 16 |
| `Contract Invoice Period` | Text | 30 | Sözleşme fatura dönemi | 17 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 18 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 19 |
| `Service Item No. (Serviced)` | Code | 20 | Servis verilen servis ürünü numarası | 20 |
| `Variant Code (Serviced)` | Code | 10 | Servis verilen ürünün varyantı | 21 |
| `Contract Group Code` | Code | 10 | Sözleşme grubu kodu | 22 |
| `Type` | Enum |  | Tür (0 boş, 1 Kaynak, 2 Stok, 3 Servis maliyeti, 4 Servis sözleşmesi, 5 Ana hesap) | 23 |
| `No.` | Code | 20 | Numara | 24 |
| `Cost Amount` | Decimal |  | Maliyet tutarı | 25 |
| `Discount Amount` | Decimal |  | İskonto tutarı | 26 |
| `Unit Cost` | Decimal |  | Birim maliyet | 27 |
| `Quantity` | Decimal |  | Miktar | 28 |
| `Charged Qty.` | Decimal |  | Ücretlendirilen miktar | 29 |
| `Unit Price` | Decimal |  | Birim satış fiyatı | 30 |
| `Discount %` | Decimal |  | İskonto (%) | 31 |
| `Contract Disc. Amount` | Decimal |  | Sözleşme iskontosu tutarı | 32 |
| `Bill-to Customer No.` | Code | 20 | Fatura kesilen müşteri numarası | 33 |
| `Fault Reason Code` | Code | 10 | Arıza nedeni kodu | 34 |
| `Description` | Text | 100 | Açıklama | 35 |
| `Service Order Type` | Code | 10 | Servis siparişi türü | 37 |
| `Service Order No.` | Code | 20 | Servis siparişi numarası | 39 |
| `Job No.` | Code | 20 | Proje numarası | 40 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 41 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 42 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 43 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 44 |
| `Work Type Code` | Code | 10 | İş türü kodu | 45 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 46 |
| `Responsibility Center` | Code | 10 | Sorumluluk merkezi | 47 |
| `Variant Code` | Code | 10 | Varyant kodu | 48 |
| `Entry Type` | Enum |  | Hareket türü (0 Kullanım, 1 Satış, 2 Tüketim, 3 Sözleşme) | 50 |
| `Open` | Boolean |  | Açık mı | 51 |
| `Serv. Price Adjmt. Gr. Code` | Code | 10 | Servis fiyat düzeltme grubu kodu | 52 |
| `Service Price Group Code` | Code | 10 | Servis fiyat grubu kodu | 53 |
| `Prepaid` | Boolean |  | Peşin alındı | 54 |
| `Apply Until Entry No.` | Integer |  | Kapamanın son kayıt numarası | 55 |
| `Applies-to Entry No.` | Integer |  | Kapatılacak hareket numarası | 56 |
| `Amount` | Decimal |  | Tutar | 57 |
| `Job Task No.` | Code | 20 | Proje görevi numarası | 58 |
| `Job Line Type` | Enum |  | Proje satır türü (0 boş, 1 Bütçe, 2 Faturalanabilir, 3 Bütçe ve faturalanabilir) | 59 |
| `Job Posted` | Boolean |  | Projeye kaydedildi | 60 |
| `External Document No.` | Code | 35 | Dış belge numarası | 61 |
| `Service Register No.` | Integer |  | Servis kayıt defteri numarası | 95 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Shortcut Dimension 3 Code` | Code | 20 | 3. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 481 |
| `Shortcut Dimension 4 Code` | Code | 20 | 4. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 482 |
| `Shortcut Dimension 5 Code` | Code | 20 | 5. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 483 |
| `Shortcut Dimension 6 Code` | Code | 20 | 6. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 484 |
| `Shortcut Dimension 7 Code` | Code | 20 | 7. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 485 |
| `Shortcut Dimension 8 Code` | Code | 20 | 8. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 486 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Service Contract No.` | [`Service Contract Header`](#service-contract-header) | Contract No. ile eşleşir |
| `Serv. Contract Acc. Gr. Code` | [`Service Contract Account Group`](#service-contract-account-group) | Code ile eşleşir |
| `Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Code ile eşleşir; Customer No. = Customer No. |
| `Item No. (Serviced)` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Service Item No. (Serviced)` | [`Service Item`](#service-item) | No. ile eşleşir |
| `Variant Code (Serviced)` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Item No. (Serviced) |
| `Contract Group Code` | [`Contract Group`](#contract-group) | Code ile eşleşir |
| `No.` | [`Service Contract Header`](#service-contract-header) | Contract No. ile eşleşir; Type = Service Contract iken |
| `No.` | [`Standard Text`](20-genel.md#standard-text) | Code ile eşleşir; Type = boş iken |
| `No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Type = Item iken |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir; Type = Resource iken |
| `No.` | [`Service Cost`](#service-cost) | Code ile eşleşir; Type = Service Cost iken |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Type = G/L Account iken |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Fault Reason Code` | [`Fault Reason Code`](#fault-reason-code) | Code ile eşleşir |
| `Service Order Type` | [`Service Order Type`](#service-order-type) | Code ile eşleşir |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | No. ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Work Type Code` | [`Work Type`](12-proje-kaynak.md#work-type) | Code ile eşleşir |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Serv. Price Adjmt. Gr. Code` | [`Service Price Adjustment Group`](#service-price-adjustment-group) | Code ile eşleşir |
| `Service Price Group Code` | [`Service Price Group`](#service-price-group) | Code ile eşleşir |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Job Task No. ile eşleşir; Job No. = Job No. |
| `Service Register No.` | [`Service Register`](#service-register) | No. ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |

## Warranty Ledger Entry

Garanti hareketleri

> Tablo numarası 5908. SQL adı: Business Central'da `[ŞİRKET ADI$Warranty Ledger Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Warranty Ledger Entry]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Document No.` | Code | 20 | Belge numarası | 3 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 4 |
| `Customer No.` | Code | 20 | Müşteri numarası | 5 |
| `Ship-to Code` | Code | 10 | Sevk adresi kodu | 6 |
| `Bill-to Customer No.` | Code | 20 | Fatura kesilen müşteri numarası | 7 |
| `Variant Code (Serviced)` | Code | 10 | Servis verilen ürünün varyantı | 8 |
| `Service Item No. (Serviced)` | Code | 20 | Servis verilen servis ürünü numarası | 9 |
| `Item No. (Serviced)` | Code | 20 | Servis verilen stok numarası | 10 |
| `Serial No. (Serviced)` | Code | 50 | Servis verilen ürünün seri numarası | 11 |
| `Service Item Group (Serviced)` | Code | 10 | Servis verilen ürünün grubu | 12 |
| `Service Order No.` | Code | 20 | Servis siparişi numarası | 13 |
| `Service Contract No.` | Code | 20 | Servis sözleşmesi numarası | 14 |
| `Fault Reason Code` | Code | 10 | Arıza nedeni kodu | 15 |
| `Fault Area Code` | Code | 10 | Arıza bölgesi kodu | 16 |
| `Fault Code` | Code | 10 | Arıza kodu | 17 |
| `Symptom Code` | Code | 10 | Belirti kodu | 18 |
| `Resolution Code` | Code | 10 | Çözüm kodu | 19 |
| `Type` | Enum |  | Tür (0 boş, 1 Stok, 2 Kaynak, 3 Maliyet, 4 Ana hesap) | 20 |
| `No.` | Code | 20 | Numara | 21 |
| `Quantity` | Decimal |  | Miktar | 22 |
| `Work Type Code` | Code | 10 | İş türü kodu | 24 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 25 |
| `Amount` | Decimal |  | Tutar | 26 |
| `Description` | Text | 100 | Açıklama | 27 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 29 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 30 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 31 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 32 |
| `Open` | Boolean |  | Açık mı | 33 |
| `Vendor No.` | Code | 20 | Satıcı numarası | 35 |
| `Vendor Item No.` | Text | 50 | Satıcının ürün numarası | 36 |
| `Variant Code` | Code | 10 | Varyant kodu | 38 |
| `Service Order Line No.` | Integer |  | Servis siparişi satır numarası | 39 |
| `Service Register No.` | Integer |  | Servis kayıt defteri numarası | 95 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Shortcut Dimension 3 Code` | Code | 20 | 3. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 481 |
| `Shortcut Dimension 4 Code` | Code | 20 | 4. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 482 |
| `Shortcut Dimension 5 Code` | Code | 20 | 5. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 483 |
| `Shortcut Dimension 6 Code` | Code | 20 | 6. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 484 |
| `Shortcut Dimension 7 Code` | Code | 20 | 7. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 485 |
| `Shortcut Dimension 8 Code` | Code | 20 | 8. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 486 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Code ile eşleşir; Customer No. = Customer No. |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Variant Code (Serviced)` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Item No. (Serviced) |
| `Service Item No. (Serviced)` | [`Service Item`](#service-item) | No. ile eşleşir |
| `Item No. (Serviced)` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Service Item Group (Serviced)` | [`Service Item Group`](#service-item-group) | Code ile eşleşir |
| `Service Contract No.` | [`Service Contract Header`](#service-contract-header) | Contract No. ile eşleşir |
| `Fault Reason Code` | [`Fault Reason Code`](#fault-reason-code) | Code ile eşleşir |
| `Fault Area Code` | [`Fault Area`](#fault-area) | Code ile eşleşir |
| `Fault Code` | [`Fault Code`](#fault-code) | Code ile eşleşir; Fault Area Code = Fault Area Code; Symptom Code = Symptom Code |
| `Symptom Code` | [`Symptom Code`](#symptom-code) | Code ile eşleşir |
| `Resolution Code` | [`Resolution Code`](#resolution-code) | Code ile eşleşir |
| `No.` | [`Standard Text`](20-genel.md#standard-text) | Code ile eşleşir; Type = boş iken |
| `No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Type = Item iken |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir; Type = Resource iken |
| `No.` | [`Service Cost`](#service-cost) | Code ile eşleşir; Type = Cost iken |
| `Work Type Code` | [`Work Type`](12-proje-kaynak.md#work-type) | Code ile eşleşir |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Service Register No.` | [`Service Register`](#service-register) | No. ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |

## Service Register

Servis kayıt defteri

> Tablo numarası 5934. SQL adı: Business Central'da `[ŞİRKET ADI$Service Register$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Service Register]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Integer |  | Numara | 1 |
| `From Entry No.` | Integer |  | İlk kayıt numarası | 2 |
| `To Entry No.` | Integer |  | Son kayıt numarası | 3 |
| `From Warranty Entry No.` | Integer |  | İlk garanti hareketi numarası | 4 |
| `To Warranty Entry No.` | Integer |  | Son garanti hareketi numarası | 5 |
| `Creation Date` | Date |  | Oluşturma tarihi | 6 |
| `Source Code` | Code | 10 | Kaynak kodu | 7 |
| `User ID` | Code | 50 | Kullanıcı | 8 |
| `Creation Time` | Time |  | Oluşturma saati | 9 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `From Entry No.` | [`Service Ledger Entry`](#service-ledger-entry) | Entry No. ile eşleşir |
| `To Entry No.` | [`Service Ledger Entry`](#service-ledger-entry) | Entry No. ile eşleşir |
| `From Warranty Entry No.` | [`Warranty Ledger Entry`](#warranty-ledger-entry) | Entry No. ile eşleşir |
| `To Warranty Entry No.` | [`Warranty Ledger Entry`](#warranty-ledger-entry) | Entry No. ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |

## Service Contract Header

Servis sözleşmesi ve teklifi başlıkları

> Tablo numarası 5965. SQL adı: Business Central'da `[ŞİRKET ADI$Service Contract Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Service Contract Header]`.

**Birincil anahtar:** `Contract Type`, `Contract No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Contract No.` | Code | 20 | Sözleşme numarası | 1 |
| `Contract Type` | Enum |  | Sözleşme türü (0 Teklif, 1 Sözleşme, 2 Şablon) | 2 |
| `Description` | Text | 100 | Açıklama | 3 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 4 |
| `Status` | Enum |  | Durum (0 boş, 1 İmzalandı, 2 İptal edildi) | 5 |
| `Change Status` | Enum |  | Değişikliğe açık mı (0 Açık, 1 Kilitli) | 6 |
| `Customer No.` | Code | 20 | Müşteri numarası | 7 |
| `Name` | Text | 100 | Ad; FlowField, SQL'de yok, kaynağı Customer | 8 |
| `Address` | Text | 100 | Adres; FlowField, SQL'de yok, kaynağı Customer | 9 |
| `Address 2` | Text | 50 | Adresin devamı; FlowField, SQL'de yok, kaynağı Customer | 10 |
| `Post Code` | Code | 20 | Posta kodu; FlowField, SQL'de yok, kaynağı Customer | 11 |
| `City` | Text | 30 | İl/ilçe; FlowField, SQL'de yok, kaynağı Customer | 12 |
| `Contact Name` | Text | 100 | İlgili kişi adı | 13 |
| `Your Reference` | Text | 35 | Karşı tarafın referansı | 14 |
| `Salesperson Code` | Code | 20 | Satış temsilcisi kodu | 15 |
| `Bill-to Customer No.` | Code | 20 | Fatura kesilen müşteri numarası | 16 |
| `Bill-to Name` | Text | 100 | Fatura müşterisi: ad; FlowField, SQL'de yok, kaynağı Customer | 17 |
| `Bill-to Address` | Text | 100 | Fatura müşterisi: adres; FlowField, SQL'de yok, kaynağı Customer | 18 |
| `Bill-to Address 2` | Text | 50 | Fatura müşterisi: adresin devamı; FlowField, SQL'de yok, kaynağı Customer | 19 |
| `Bill-to Post Code` | Code | 20 | Fatura müşterisi: posta kodu; FlowField, SQL'de yok, kaynağı Customer | 20 |
| `Bill-to City` | Text | 30 | Fatura müşterisi: il/ilçe; FlowField, SQL'de yok, kaynağı Customer | 21 |
| `Ship-to Code` | Code | 10 | Sevk adresi kodu | 22 |
| `Ship-to Name` | Text | 100 | Sevk adresi: ad; FlowField, SQL'de yok, kaynağı Ship-to Address | 23 |
| `Ship-to Address` | Text | 100 | Sevk adresi: adres; FlowField, SQL'de yok, kaynağı Ship-to Address | 24 |
| `Ship-to Address 2` | Text | 50 | Sevk adresi: adresin devamı; FlowField, SQL'de yok, kaynağı Ship-to Address | 25 |
| `Ship-to Post Code` | Code | 20 | Sevk adresi: posta kodu; FlowField, SQL'de yok, kaynağı Ship-to Address | 26 |
| `Ship-to City` | Text | 30 | Sevk adresi: il/ilçe; FlowField, SQL'de yok, kaynağı Ship-to Address | 27 |
| `Serv. Contract Acc. Gr. Code` | Code | 10 | Servis sözleşmesi hesap grubu kodu | 28 |
| `Invoice Period` | Enum |  | Fatura dönemi (0 Ay, 1 İki ay, 2 Çeyrek, 3 Altı ay, 4 Yıl, 5 Yok) | 32 |
| `Last Invoice Date` | Date |  | Son fatura tarihi | 33 |
| `Next Invoice Date` | Date |  | Sonraki fatura tarihi | 34 |
| `Starting Date` | Date |  | Başlangıç tarihi | 35 |
| `Expiration Date` | Date |  | Bitiş veya son kullanma tarihi | 36 |
| `First Service Date` | Date |  | İlk servis tarihi | 38 |
| `Max. Labor Unit Price` | Decimal |  | En yüksek işçilik birim fiyatı | 39 |
| `Calcd. Annual Amount` | Decimal |  | Hesaplanan yıllık tutar; FlowField, SQL'de yok, kaynağı Service Contract Line | 40 |
| `Annual Amount` | Decimal |  | Yıllık tutar | 42 |
| `Amount per Period` | Decimal |  | Dönem tutarı | 43 |
| `Combine Invoices` | Boolean |  | Faturaları birleştir | 44 |
| `Prepaid` | Boolean |  | Peşin alındı | 45 |
| `Next Invoice Period` | Text | 30 | Sonraki fatura dönemi | 46 |
| `Service Zone Code` | Code | 10 | Servis bölgesi kodu | 47 |
| `Language Code` | Code | 10 | Dil kodu | 48 |
| `Format Region` | Text | 80 | Sayı ve tarih biçimi bölgesi | 49 |
| `Cancel Reason Code` | Code | 10 | İptal nedeni kodu | 50 |
| `Last Price Update Date` | Date |  | Son fiyat güncelleme tarihi | 51 |
| `Next Price Update Date` | Date |  | Sonraki fiyat güncelleme tarihi | 52 |
| `Last Price Update %` | Decimal |  | Son fiyat artışı (%) | 53 |
| `Response Time (Hours)` | Decimal |  | Yanıt süresi (saat) | 55 |
| `Contract Lines on Invoice` | Boolean |  | Sözleşme satırları faturada görünsün | 56 |
| `No. of Posted Invoices` | Integer |  | Kaydedilmiş fatura sayısı; FlowField, SQL'de yok, kaynağı Service Document Register | 57 |
| `No. of Unposted Invoices` | Integer |  | Kaydedilmemiş fatura sayısı; FlowField, SQL'de yok, kaynağı Service Document Register | 58 |
| `Service Period` | DateFormula |  | Servis aralığı | 59 |
| `Payment Terms Code` | Code | 10 | Ödeme koşulu kodu | 60 |
| `Invoice after Service` | Boolean |  | Servisten sonra faturala | 62 |
| `Quote Type` | Enum |  | Teklif türü (0 1. metin, 1 2. metin, 2 3. metin, 3 4. metin, 4 5. metin, 5 6. metin, 6 7. metin, 7 8. metin) | 63 |
| `Allow Unbalanced Amounts` | Boolean |  | Denk olmayan tutara izin ver | 64 |
| `Contract Group Code` | Code | 10 | Sözleşme grubu kodu | 65 |
| `Service Order Type` | Code | 10 | Servis siparişi türü | 66 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 67 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 68 |
| `Accept Before` | Date |  | Son kabul tarihi | 69 |
| `Automatic Credit Memos` | Boolean |  | Alacak dekontlarını kendiliğinden oluştur | 71 |
| `Template No.` | Code | 20 | Şablon numarası | 74 |
| `Price Update Period` | DateFormula |  | Fiyat güncelleme aralığı | 75 |
| `Price Inv. Increase Code` | Code | 20 | Fiyat artışı açıklama kodu | 79 |
| `Print Increase Text` | Boolean |  | Artış metnini yazdır | 80 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 81 |
| `No. Series` | Code | 20 | Numara serisi | 82 |
| `Probability` | Decimal |  | Olasılık (%) | 83 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Service Comment Line | 84 |
| `Responsibility Center` | Code | 10 | Sorumluluk merkezi | 85 |
| `Phone No.` | Text | 30 | Telefon | 86 |
| `Fax No.` | Text | 30 | Faks | 87 |
| `E-Mail` | Text | 80 | E-posta | 88 |
| `Bill-to County` | Text | 30 | Fatura müşterisi: bölge/eyalet; FlowField, SQL'de yok, kaynağı Customer | 89 |
| `County` | Text | 30 | Bölge/eyalet; FlowField, SQL'de yok, kaynağı Customer | 90 |
| `Ship-to County` | Text | 30 | Sevk adresi: bölge/eyalet; FlowField, SQL'de yok, kaynağı Ship-to Address | 91 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu; FlowField, SQL'de yok, kaynağı Customer | 92 |
| `Bill-to Country/Region Code` | Code | 10 | Fatura müşterisi: ülke/bölge kodu; FlowField, SQL'de yok, kaynağı Customer | 93 |
| `Ship-to Country/Region Code` | Code | 10 | Sevk adresi: ülke/bölge kodu; FlowField, SQL'de yok, kaynağı Ship-to Address | 94 |
| `Name 2` | Text | 50 | Adın devamı; FlowField, SQL'de yok, kaynağı Customer | 95 |
| `Bill-to Name 2` | Text | 50 | Fatura müşterisi: adın devamı; FlowField, SQL'de yok, kaynağı Customer | 96 |
| `Ship-to Name 2` | Text | 50 | Sevk adresi: adın devamı; FlowField, SQL'de yok, kaynağı Ship-to Address | 97 |
| `Next Invoice Period Start` | Date |  | Sonraki fatura döneminin başı | 98 |
| `Next Invoice Period End` | Date |  | Sonraki fatura döneminin sonu | 99 |
| `Contract Invoice Amount` | Decimal |  | Sözleşmenin faturalanan tutarı; FlowField, SQL'de yok, kaynağı Service Ledger Entry | 100 |
| `Contract Prepaid Amount` | Decimal |  | Sözleşmenin peşin alınan tutarı; FlowField, SQL'de yok, kaynağı Service Ledger Entry | 101 |
| `Contract Discount Amount` | Decimal |  | Sözleşmenin iskonto tutarı; FlowField, SQL'de yok, kaynağı Service Ledger Entry | 102 |
| `Contract Cost Amount` | Decimal |  | Sözleşmenin maliyet tutarı; FlowField, SQL'de yok, kaynağı Service Ledger Entry | 103 |
| `Contract Gain/Loss Amount` | Decimal |  | Sözleşme kâr/zarar tutarı; FlowField, SQL'de yok, kaynağı Contract Gain/Loss Entry | 104 |
| `No. of Posted Credit Memos` | Integer |  | Kaydedilmiş alacak dekontu sayısı; FlowField, SQL'de yok, kaynağı Service Document Register | 106 |
| `No. of Unposted Credit Memos` | Integer |  | Kaydedilmemiş alacak dekontu sayısı; FlowField, SQL'de yok, kaynağı Service Document Register | 107 |
| `Type Filter` | Enum |  | Tür süzgeci (0 boş, 1 Kaynak, 2 Stok, 3 Servis maliyeti, 4 Servis sözleşmesi, 5 Ana hesap); FlowFilter, SQL'de yok | 140 |
| `Reason Code Filter` | Code | 10 | Neden kodu süzgeci; FlowFilter, SQL'de yok | 141 |
| `Posted Service Order Filter` | Code | 20 | Kaydedilmiş servis siparişi var süzgeci; FlowFilter, SQL'de yok | 142 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 143 |
| `Item Filter` | Code | 20 | Stok süzgeci; FlowFilter, SQL'de yok | 144 |
| `Payment Method Code` | Code | 10 | Ödeme yöntemi kodu | 204 |
| `Ship-to Phone No.` | Text | 30 | Sevk adresi: telefon; FlowField, SQL'de yok, kaynağı Ship-to Address | 210 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Direct Debit Mandate ID` | Code | 35 | Otomatik tahsilat talimatı numarası | 1200 |
| `Contact No.` | Code | 20 | İlgili kişi numarası | 5050 |
| `Bill-to Contact No.` | Code | 20 | Fatura kesilen ilgili kişi numarası | 5051 |
| `Bill-to Contact` | Text | 100 | Fatura müşterisi: ilgili kişi | 5052 |
| `Last Invoice Period End` | Date |  | Son fatura döneminin sonu | 5053 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Salesperson Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Code ile eşleşir |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Code ile eşleşir; Customer No. = Customer No. |
| `Serv. Contract Acc. Gr. Code` | [`Service Contract Account Group`](#service-contract-account-group) | Code ile eşleşir |
| `Service Zone Code` | [`Service Zone`](#service-zone) | Code ile eşleşir |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |
| `Cancel Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Code ile eşleşir |
| `Contract Group Code` | [`Contract Group`](#contract-group) | Code ile eşleşir |
| `Service Order Type` | [`Service Order Type`](#service-order-type) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Price Inv. Increase Code` | [`Standard Text`](20-genel.md#standard-text) | Code ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Direct Debit Mandate ID` | [`SEPA Direct Debit Mandate`](04-banka-odeme.md#sepa-direct-debit-mandate) | ID ile eşleşir; Customer No. = Bill-to Customer No. |
| `Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Bill-to Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |

## Service Contract Line

Servis sözleşmesi satırları

> Tablo numarası 5964. SQL adı: Business Central'da `[ŞİRKET ADI$Service Contract Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Service Contract Line]`.

**Birincil anahtar:** `Contract Type`, `Contract No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Contract Type` | Enum |  | Sözleşme türü (0 Teklif, 1 Sözleşme, 2 Şablon) | 1 |
| `Contract No.` | Code | 20 | Sözleşme numarası | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Contract Status` | Enum |  | Sözleşme durumu (0 boş, 1 İmzalandı, 2 İptal edildi) | 4 |
| `Service Item No.` | Code | 20 | Servis ürünü numarası | 5 |
| `Description` | Text | 100 | Açıklama | 6 |
| `Serial No.` | Code | 50 | Seri numarası | 7 |
| `Service Item Group Code` | Code | 10 | Servis ürünü grubu kodu | 8 |
| `Customer No.` | Code | 20 | Müşteri numarası | 9 |
| `Ship-to Code` | Code | 10 | Sevk adresi kodu | 10 |
| `Item No.` | Code | 20 | Stok numarası | 11 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 12 |
| `Response Time (Hours)` | Decimal |  | Yanıt süresi (saat) | 13 |
| `Last Planned Service Date` | Date |  | Son planlanan servis tarihi | 14 |
| `Next Planned Service Date` | Date |  | Sonraki planlanan servis tarihi | 15 |
| `Last Service Date` | Date |  | Son servis tarihi | 16 |
| `Last Preventive Maint. Date` | Date |  | Son koruyucu bakım tarihi | 17 |
| `Invoiced to Date` | Date |  | Faturalanan son tarih | 18 |
| `Credit Memo Date` | Date |  | Alacak dekontu tarihi | 19 |
| `Contract Expiration Date` | Date |  | Sözleşme bitiş tarihi | 20 |
| `Service Period` | DateFormula |  | Servis aralığı | 21 |
| `Line Value` | Decimal |  | Satır değeri | 22 |
| `Line Discount %` | Decimal |  | Satır iskontosu (%) | 23 |
| `Line Amount` | Decimal |  | Satır tutarı | 24 |
| `Variant Code` | Code | 10 | Varyant kodu | 28 |
| `Starting Date` | Date |  | Başlangıç tarihi | 29 |
| `New Line` | Boolean |  | Yeni satır | 30 |
| `Credited` | Boolean |  | Alacak dekontu düzenlendi | 31 |
| `Line Cost` | Decimal |  | Satır maliyeti | 32 |
| `Line Discount Amount` | Decimal |  | Satır iskontosu tutarı | 33 |
| `Profit` | Decimal |  | Kâr | 34 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Contract No.` | [`Service Contract Header`](#service-contract-header) | Contract No. ile eşleşir; Contract Type = Contract Type |
| `Service Item No.` | [`Service Item`](#service-item) | No. ile eşleşir |
| `Service Item Group Code` | [`Service Item Group`](#service-item-group) | Code ile eşleşir |
| `Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Code ile eşleşir; Customer No. = Customer No. |
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No.; Item No. ≠ '' iken |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Item No. |

## Service Contract Template

Servis sözleşmesi şablonları

> Tablo numarası 5968. SQL adı: Business Central'da `[ŞİRKET ADI$Service Contract Template$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Service Contract Template]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Invoice Period` | Option |  | Fatura dönemi (0 Ay, 1 İki ay, 2 Çeyrek, 3 Altı ay, 4 Yıl, 5 Yok) | 3 |
| `Max. Labor Unit Price` | Decimal |  | En yüksek işçilik birim fiyatı | 4 |
| `Combine Invoices` | Boolean |  | Faturaları birleştir | 5 |
| `Prepaid` | Boolean |  | Peşin alındı | 6 |
| `Service Zone Code` | Code | 10 | Servis bölgesi kodu | 7 |
| `Language Code` | Code | 10 | Dil kodu | 8 |
| `Default Response Time (Hours)` | Decimal |  | Varsayılan yanıt süresi (saat) | 9 |
| `Contract Lines on Invoice` | Boolean |  | Sözleşme satırları faturada görünsün | 10 |
| `Default Service Period` | DateFormula |  | Varsayılan servis aralığı | 11 |
| `Invoice after Service` | Boolean |  | Servisten sonra faturala | 14 |
| `Allow Unbalanced Amounts` | Boolean |  | Denk olmayan tutara izin ver | 15 |
| `Contract Group Code` | Code | 10 | Sözleşme grubu kodu | 16 |
| `Service Order Type` | Code | 10 | Servis siparişi türü | 17 |
| `Automatic Credit Memos` | Boolean |  | Alacak dekontlarını kendiliğinden oluştur | 18 |
| `No. Series` | Code | 20 | Numara serisi | 20 |
| `Price Update Period` | DateFormula |  | Fiyat güncelleme aralığı | 21 |
| `Price Inv. Increase Code` | Code | 20 | Fiyat artışı açıklama kodu | 22 |
| `Serv. Contract Acc. Gr. Code` | Code | 10 | Servis sözleşmesi hesap grubu kodu | 23 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Service Zone Code` | [`Service Zone`](#service-zone) | Code ile eşleşir |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |
| `Contract Group Code` | [`Contract Group`](#contract-group) | Code ile eşleşir |
| `Service Order Type` | [`Service Order Type`](#service-order-type) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Price Inv. Increase Code` | [`Standard Text`](20-genel.md#standard-text) | Code ile eşleşir |
| `Serv. Contract Acc. Gr. Code` | [`Service Contract Account Group`](#service-contract-account-group) | Code ile eşleşir |

## Contract Change Log

Servis sözleşmesi değişiklik günlüğü

> Tablo numarası 5967. SQL adı: Business Central'da `[ŞİRKET ADI$Contract Change Log$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Contract Change Log]`.

**Birincil anahtar:** `Contract No.`, `Change No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Contract Type` | Enum |  | Sözleşme türü (0 Teklif, 1 Sözleşme, 2 Şablon) | 1 |
| `Contract No.` | Code | 20 | Sözleşme numarası | 2 |
| `Change No.` | Integer |  | Değişiklik numarası | 3 |
| `User ID` | Code | 50 | Kullanıcı | 4 |
| `Date of Change` | Date |  | Değişiklik tarihi | 5 |
| `Time of Change` | Time |  | Değişiklik saati | 6 |
| `Contract Part` | Option |  | Sözleşmenin değişen bölümü (0 Başlık, 1 Satır, 2 İskonto) | 7 |
| `Field Description` | Text | 100 | Alan açıklaması | 8 |
| `Old Value` | Text | 100 | Eski değer | 9 |
| `New Value` | Text | 100 | Yeni değer | 10 |
| `Type of Change` | Option |  | Değişiklik türü (0 Değiştirme, 1 Ekleme, 2 Silme, 3 Yeniden adlandırma) | 12 |
| `Service Item No.` | Code | 20 | Servis ürünü numarası | 13 |
| `Serv. Contract Line No.` | Integer |  | Servis sözleşmesi satır numarası | 14 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Contract No.` | [`Service Contract Header`](#service-contract-header) | Contract No. ile eşleşir; Contract Type = Contract Type; Contract Type = Contract iken |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |

## Contract Gain/Loss Entry

Sözleşme kazanç ve kayıp kayıtları

> Tablo numarası 5969. SQL adı: Business Central'da `[ŞİRKET ADI$Contract Gain_Loss Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Contract Gain_Loss Entry]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Contract No.` | Code | 20 | Sözleşme numarası | 2 |
| `Contract Group Code` | Code | 10 | Sözleşme grubu kodu | 3 |
| `Change Date` | Date |  | Değişiklik tarihi | 4 |
| `Reason Code` | Code | 10 | Neden kodu | 5 |
| `Type of Change` | Enum |  | Değişiklik türü (0 Satır eklendi, 1 Satır silindi, 2 Sözleşme imzalandı, 3 Sözleşme iptal edildi, 4 Elle güncelleme, 5 Fiyat güncelleme) | 6 |
| `Responsibility Center` | Code | 10 | Sorumluluk merkezi | 8 |
| `Customer No.` | Code | 20 | Müşteri numarası | 9 |
| `Ship-to Code` | Code | 10 | Sevk adresi kodu | 10 |
| `User ID` | Code | 50 | Kullanıcı | 11 |
| `Amount` | Decimal |  | Tutar | 12 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Contract No.` | [`Service Contract Header`](#service-contract-header) | Contract No. ile eşleşir |
| `Contract Group Code` | [`Contract Group`](#contract-group) | Code ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Code ile eşleşir; Customer No. = Customer No. |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |

## Contract/Service Discount

Sözleşmedeki servis iskontoları

> Tablo numarası 5972. SQL adı: Business Central'da `[ŞİRKET ADI$Contract_Service Discount$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Contract_Service Discount]`.

**Birincil anahtar:** `Contract Type`, `Contract No.`, `Type`, `No.`, `Starting Date`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Contract Type` | Enum |  | Sözleşme türü (0 Teklif, 1 Sözleşme, 2 Şablon) | 1 |
| `Contract No.` | Code | 20 | Sözleşme numarası | 2 |
| `Type` | Enum |  | Tür (0 Servis ürünü grubu, 1 Kaynak grubu, 2 Maliyet) | 4 |
| `No.` | Code | 20 | Numara | 5 |
| `Starting Date` | Date |  | Başlangıç tarihi | 6 |
| `Discount %` | Decimal |  | İskonto (%) | 7 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Contract No.` | [`Service Contract Template`](#service-contract-template) | No. ile eşleşir; Contract Type = Template iken |
| `Contract No.` | [`Service Contract Header`](#service-contract-header) | Contract No. ile eşleşir; Contract Type = Contract iken |
| `No.` | [`Service Item Group`](#service-item-group) | Code ile eşleşir; Type = Service Item Group iken |
| `No.` | [`Resource Group`](12-proje-kaynak.md#resource-group) | No. ile eşleşir; Type = Resource Group iken |
| `No.` | [`Service Cost`](#service-cost) | Code ile eşleşir; Type = Cost iken |

## Contract Group

Sözleşme grupları

> Tablo numarası 5966. SQL adı: Business Central'da `[ŞİRKET ADI$Contract Group$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Contract Group]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Disc. on Contr. Orders Only` | Boolean |  | İskonto yalnızca sözleşmeli siparişte | 3 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 4 |
| `Contract Gain/Loss Amount` | Decimal |  | Sözleşme kâr/zarar tutarı; FlowField, SQL'de yok, kaynağı Contract Gain/Loss Entry | 5 |

## Service Contract Account Group

Servis sözleşmesi hesap grupları

> Tablo numarası 5973. SQL adı: Business Central'da `[ŞİRKET ADI$Service Contract Account Group$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Service Contract Account Group]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Non-Prepaid Contract Acc.` | Code | 20 | Peşin alınmayan sözleşme hesabı | 3 |
| `Prepaid Contract Acc.` | Code | 20 | Peşin alınan sözleşme hesabı | 4 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Non-Prepaid Contract Acc.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Prepaid Contract Acc.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |

## Service Order Allocation

Servis siparişine kaynak atamaları

> Tablo numarası 5950. SQL adı: Business Central'da `[ŞİRKET ADI$Service Order Allocation$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Service Order Allocation]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Status` | Option |  | Durum (0 Etkin değil, 1 Etkin, 2 Bitti, 3 İptal edildi, 4 Yeniden atama gerekli) | 2 |
| `Document No.` | Code | 20 | Belge numarası | 3 |
| `Allocation Date` | Date |  | Atama tarihi | 4 |
| `Resource No.` | Code | 20 | Kaynak numarası | 5 |
| `Resource Group No.` | Code | 20 | Kaynak grubu numarası | 6 |
| `Service Item Line No.` | Integer |  | Servis ürünü satır numarası | 7 |
| `Allocated Hours` | Decimal |  | Ayrılan saat | 8 |
| `Starting Time` | Time |  | Başlangıç saati | 9 |
| `Finishing Time` | Time |  | Bitiş saati | 10 |
| `Description` | Text | 100 | Açıklama | 11 |
| `Reason Code` | Code | 10 | Neden kodu | 12 |
| `Service Item No.` | Code | 20 | Servis ürünü numarası | 13 |
| `Posted` | Boolean |  | Kaydedildi | 14 |
| `Service Item Description` | Text | 100 | Servis ürünü açıklaması; FlowField, SQL'de yok, kaynağı Service Item Line | 15 |
| `Service Item Serial No.` | Code | 50 | Servis ürününün seri numarası | 16 |
| `Repair Status` | Code | 20 | Onarım durumu; FlowField, SQL'de yok, kaynağı Service Item Line | 17 |
| `Service Started` | Boolean |  | Servis başladı | 18 |
| `Document Type` | Enum |  | Belge türü (0 Teklif, 1 Sipariş, 2 Fatura, 3 Alacak dekontu) | 19 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Resource No.` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir |
| `Resource Group No.` | [`Resource Group`](12-proje-kaynak.md#resource-group) | No. ile eşleşir |
| `Service Item Line No.` | [`Service Item Line`](#service-item-line) | Line No. ile eşleşir; Document Type = Document Type; Document No. = Document No. |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Service Item No.` | [`Service Item`](#service-item) | No. ile eşleşir; Document Type ≠ Credit Memo iken |

## Service Order Type

Servis siparişi türleri

> Tablo numarası 5903. SQL adı: Business Central'da `[ŞİRKET ADI$Service Order Type$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Service Order Type]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Field Service Integration `$1ba1031e-eae9-4f20-b9d2-d19b6d1e3f29`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Coupled to FS` | Boolean |  | Field Service kaydıyla eşlendi; FlowField, SQL'de yok, kaynağı CRM Integration Record; Field Service Integration eklentisi | 12000 |

## Service Hour

Servis çalışma saatleri

> Tablo numarası 5910. SQL adı: Business Central'da `[ŞİRKET ADI$Service Hour$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Service Hour]`.

**Birincil anahtar:** `Service Contract Type`, `Service Contract No.`, `Day`, `Starting Date`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Service Contract No.` | Code | 20 | Servis sözleşmesi numarası | 1 |
| `Starting Date` | Date |  | Başlangıç tarihi | 2 |
| `Day` | Option |  | Gün (0 Pazartesi, 1 Salı, 2 Çarşamba, 3 Perşembe, 4 Cuma, 5 Cumartesi, 6 Pazar) | 3 |
| `Starting Time` | Time |  | Başlangıç saati | 4 |
| `Ending Time` | Time |  | Bitiş saati | 5 |
| `Valid on Holidays` | Boolean |  | Tatilde de geçerli | 6 |
| `Service Contract Type` | Enum |  | Servis sözleşmesi türü (0 boş, 1 Teklif, 2 Sözleşme) | 7 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Service Contract No.` | [`Service Contract Header`](#service-contract-header) | Contract No. ile eşleşir; Service Contract Type = Contract iken |

## Service Zone

Servis bölgeleri

> Tablo numarası 5957. SQL adı: Business Central'da `[ŞİRKET ADI$Service Zone$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Service Zone]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |

## Service Shelf

Servis rafları

> Tablo numarası 5929. SQL adı: Business Central'da `[ŞİRKET ADI$Service Shelf$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Service Shelf]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 10 | Numara | 1 |
| `Description` | Text | 100 | Açıklama | 2 |

## Service Cost

Servis masrafları (yol, başlangıç ücreti)

> Tablo numarası 5905. SQL adı: Business Central'da `[ŞİRKET ADI$Service Cost$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Service Cost]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Account No.` | Code | 20 | Hesap numarası | 3 |
| `Default Unit Price` | Decimal |  | Varsayılan birim fiyat | 4 |
| `Default Quantity` | Decimal |  | Varsayılan miktar | 5 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 6 |
| `Cost Type` | Option |  | Maliyet türü (0 Yol, 1 Destek, 2 Diğer) | 7 |
| `Service Zone Code` | Code | 10 | Servis bölgesi kodu | 8 |
| `Default Unit Cost` | Decimal |  | Varsayılan birim maliyet | 9 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Account No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Service Zone Code` | [`Service Zone`](#service-zone) | Code ile eşleşir |

## Service Price Group

Servis fiyat grupları

> Tablo numarası 6080. SQL adı: Business Central'da `[ŞİRKET ADI$Service Price Group$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Service Price Group]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |

## Service Price Adjustment Group

Servis fiyat düzeltme grupları

> Tablo numarası 6082. SQL adı: Business Central'da `[ŞİRKET ADI$Service Price Adjustment Group$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Service Price Adjustment Group]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |

## Loaner

Ödünç verilen ürünler

> Tablo numarası 5913. SQL adı: Business Central'da `[ŞİRKET ADI$Loaner$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Loaner]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 4 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 5 |
| `Item No.` | Code | 20 | Stok numarası | 6 |
| `Last Date Modified` | Date |  | Son değişiklik tarihi | 7 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Service Comment Line | 8 |
| `Blocked` | Boolean |  | Bloke | 9 |
| `No. Series` | Code | 20 | Numara serisi | 11 |
| `Document No.` | Code | 20 | Belge numarası; FlowField, SQL'de yok, kaynağı Loaner Entry | 12 |
| `Lent` | Boolean |  | Ödünç verildi; FlowField, SQL'de yok, kaynağı Loaner Entry | 13 |
| `Serial No.` | Code | 50 | Seri numarası | 14 |
| `Document Type` | Enum |  | Belge türü (0 boş, 1 Teklif, 2 Sipariş); FlowField, SQL'de yok, kaynağı Loaner Entry | 15 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No.; Item No. = '<>''' iken |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |

## Loaner Entry

Ödünç verme hareketleri

> Tablo numarası 5914. SQL adı: Business Central'da `[ŞİRKET ADI$Loaner Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Loaner Entry]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Loaner No.` | Code | 20 | Ödünç ürün numarası | 2 |
| `Document No.` | Code | 20 | Belge numarası | 3 |
| `Service Item Line No.` | Integer |  | Servis ürünü satır numarası | 4 |
| `Service Item No.` | Code | 20 | Servis ürünü numarası | 5 |
| `Service Item Group Code` | Code | 10 | Servis ürünü grubu kodu | 6 |
| `Customer No.` | Code | 20 | Müşteri numarası | 7 |
| `Date Lent` | Date |  | Ödünç verme tarihi | 8 |
| `Time Lent` | Time |  | Ödünç verme saati | 9 |
| `Date Received` | Date |  | Geri alma tarihi | 10 |
| `Time Received` | Time |  | Geri alma saati | 11 |
| `Lent` | Boolean |  | Ödünç verildi | 12 |
| `Document Type` | Enum |  | Belge türü (0 boş, 1 Teklif, 2 Sipariş) | 14 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Loaner No.` | [`Loaner`](#loaner) | No. ile eşleşir |
| `Service Item No.` | [`Service Item`](#service-item) | No. ile eşleşir |
| `Service Item Group Code` | [`Service Item Group`](#service-item-group) | Code ile eşleşir |
| `Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |

## Fault Area

Arıza bölgeleri

> Tablo numarası 5915. SQL adı: Business Central'da `[ŞİRKET ADI$Fault Area$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Fault Area]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |

## Fault Code

Arıza kodları

> Tablo numarası 5918. SQL adı: Business Central'da `[ŞİRKET ADI$Fault Code$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Fault Code]`.

**Birincil anahtar:** `Fault Area Code`, `Symptom Code`, `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Fault Area Code` | Code | 10 | Arıza bölgesi kodu | 1 |
| `Symptom Code` | Code | 10 | Belirti kodu | 2 |
| `Code` | Code | 10 | Kod | 3 |
| `Description` | Text | 80 | Açıklama | 4 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Fault Area Code` | [`Fault Area`](#fault-area) | Code ile eşleşir |
| `Symptom Code` | [`Symptom Code`](#symptom-code) | Code ile eşleşir |

## Fault Reason Code

Arıza nedenleri

> Tablo numarası 5917. SQL adı: Business Central'da `[ŞİRKET ADI$Fault Reason Code$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Fault Reason Code]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Exclude Warranty Discount` | Boolean |  | Garanti iskontosu uygulanmasın | 3 |
| `Exclude Contract Discount` | Boolean |  | Sözleşme iskontosu uygulanmasın | 4 |

## Symptom Code

Belirti kodları

> Tablo numarası 5916. SQL adı: Business Central'da `[ŞİRKET ADI$Symptom Code$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Symptom Code]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |

## Resolution Code

Çözüm kodları

> Tablo numarası 5919. SQL adı: Business Central'da `[ŞİRKET ADI$Resolution Code$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Resolution Code]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 80 | Açıklama | 2 |

## Repair Status

Onarım durumları

> Tablo numarası 5927. SQL adı: Business Central'da `[ŞİRKET ADI$Repair Status$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Repair Status]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Service Order Status` | Enum |  | Servis siparişi durumu (0 Bekliyor, 1 İşlemde, 2 Bitti, 3 Beklemede) | 3 |
| `Priority` | Option |  | Öncelik (0 Yüksek, 1 Orta-yüksek, 2 Orta-düşük, 3 Düşük) | 4 |
| `Initial` | Boolean |  | Başlangıç durumu | 5 |
| `Partly Serviced` | Boolean |  | Kısmen servis verildi | 6 |
| `In Process` | Boolean |  | İşlemde | 7 |
| `Finished` | Boolean |  | Bitti | 8 |
| `Referred` | Boolean |  | Yönlendirildi | 9 |
| `Spare Part Ordered` | Boolean |  | Yedek parça sipariş edildi | 10 |
| `Spare Part Received` | Boolean |  | Yedek parça geldi | 11 |
| `Waiting for Customer` | Boolean |  | Müşteri bekleniyor | 12 |
| `Quote Finished` | Boolean |  | Teklif hazır | 13 |
| `Posting Allowed` | Boolean |  | Kayda izin ver | 20 |
| `Pending Status Allowed` | Boolean |  | Bekliyor durumuna izin ver | 21 |
| `In Process Status Allowed` | Boolean |  | İşlemde durumuna izin ver | 22 |
| `Finished Status Allowed` | Boolean |  | Bitti durumuna izin ver | 23 |
| `On Hold Status Allowed` | Boolean |  | Beklemede durumuna izin ver | 24 |

## Skill Code

Beceri kodları

> Tablo numarası 5955. SQL adı: Business Central'da `[ŞİRKET ADI$Skill Code$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Skill Code]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |

## Resource Skill

Kaynak, stok ve servis ürünü becerileri

> Tablo numarası 5956. SQL adı: Business Central'da `[ŞİRKET ADI$Resource Skill$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Resource Skill]`.

**Birincil anahtar:** `Type`, `No.`, `Skill Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Type` | Enum |  | Tür (0 Kaynak, 1 Servis ürünü grubu, 2 Stok, 3 Servis ürünü) | 1 |
| `No.` | Code | 20 | Numara | 2 |
| `Skill Code` | Code | 10 | Beceri kodu | 3 |
| `Assigned From` | Enum |  | Nereden atandığı (0 boş, 1 Servis ürünü grubu, 2 Stok) | 4 |
| `Source Type` | Enum |  | Kaynak türü (0 boş, 1 Servis ürünü grubu, 2 Stok) | 5 |
| `Source Code` | Code | 20 | Kaynak kodu | 6 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir; Type = Resource iken |
| `No.` | [`Service Item Group`](#service-item-group) | Code ile eşleşir; Type = Service Item Group iken |
| `No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Type = Item iken |
| `No.` | [`Service Item`](#service-item) | No. ile eşleşir; Type = Service Item iken |
| `Skill Code` | [`Skill Code`](#skill-code) | Code ile eşleşir |

## Service Comment Line

Servis belgelerinin yorumları

> Tablo numarası 5906. SQL adı: Business Central'da `[ŞİRKET ADI$Service Comment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Service Comment Line]`.

**Birincil anahtar:** `Table Name`, `Table Subtype`, `No.`, `Type`, `Table Line No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Type` | Enum |  | Tür (0 Genel, 1 Arıza, 2 Çözüm, 3 Aksesuar, 4 İç, 5 Ödünç servis ürünü) | 1 |
| `No.` | Code | 20 | Numara | 2 |
| `Table Line No.` | Integer |  | Tablodaki satır numarası | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Comment` | Text | 80 | Yorum | 6 |
| `Date` | Date |  | Tarih | 7 |
| `Table Subtype` | Enum |  | Tablo alt türü | 8 |
| `Table Name` | Enum |  | Tablo adı (0 Servis sözleşmesi, 1 Servis belgesi, 2 Servis ürünü, 3 Ödünç ürün, 4 Servis sevkiyatı, 5 Servis faturası, 6 Servis alacak dekontu) | 9 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `No.` | [`Service Contract Header`](#service-contract-header) | Contract No. ile eşleşir; Table Name = Service Contract iken |
| `No.` | [`Service Header`](#service-header) | No. ile eşleşir; Table Name = Service Header iken |
| `No.` | [`Service Item`](#service-item) | No. ile eşleşir; Table Name = Service Item iken |
| `No.` | [`Loaner`](#loaner) | No. ile eşleşir; Table Name = Loaner iken |

## Service Document Log

Servis belgesi değişiklik günlüğü

> Tablo numarası 5912. SQL adı: Business Central'da `[ŞİRKET ADI$Service Document Log$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Service Document Log]`.

**Birincil anahtar:** `Document Type`, `Document No.`, `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document No.` | Code | 20 | Belge numarası | 1 |
| `Entry No.` | Integer |  | Kayıt numarası | 2 |
| `Event No.` | Integer |  | Olay numarası | 3 |
| `Service Item Line No.` | Integer |  | Servis ürünü satır numarası | 4 |
| `After` | Text | 50 | Sonraki değer | 5 |
| `Before` | Text | 50 | Önceki değer | 6 |
| `Change Date` | Date |  | Değişiklik tarihi | 7 |
| `Change Time` | Time |  | Değişiklik saati | 8 |
| `User ID` | Code | 50 | Kullanıcı | 9 |
| `Document Type` | Enum |  | Belge türü (0 Teklif, 1 Sipariş, 2 Fatura, 3 Alacak dekontu, 4 Sevkiyat, 5 Kaydedilmiş fatura, 6 Kaydedilmiş alacak dekontu) | 10 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Document No.` | [`Service Header`](#service-header) | No. ile eşleşir; Document Type = Quote iken |
| `Document No.` | [`Service Shipment Header`](#service-shipment-header) | No. ile eşleşir; Document Type = Shipment iken |
| `Document No.` | [`Service Invoice Header`](#service-invoice-header) | No. ile eşleşir; Document Type = Posted Invoice iken |
| `Document No.` | [`Service Cr.Memo Header`](#service-crmemo-header) | No. ile eşleşir; Document Type = Posted Credit Memo iken |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |

## Service Mgt. Setup

Servis yönetimi kurulumu (tek satır)

> Tablo numarası 5911. SQL adı: Business Central'da `[ŞİRKET ADI$Service Mgt_ Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Service Mgt_ Setup]`.

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Code | 10 | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `Fault Reporting Level` | Option |  | Arıza bildirim düzeyi (0 Yok, 1 Arıza, 2 Arıza ve belirti, 3 Arıza, belirti ve bölge (IRIS)) | 4 |
| `Link Service to Service Item` | Boolean |  | Servisi servis ürününe bağla | 5 |
| `Salesperson Mandatory` | Boolean |  | Satış temsilcisi zorunlu | 7 |
| `Warranty Disc. % (Parts)` | Decimal |  | Parça garanti iskontosu (%) | 8 |
| `Warranty Disc. % (Labor)` | Decimal |  | İşçilik garanti iskontosu (%) | 9 |
| `Contract Rsp. Time Mandatory` | Boolean |  | Sözleşmede yanıt süresi zorunlu | 11 |
| `Service Order Starting Fee` | Code | 10 | Servis siparişi başlangıç ücreti | 13 |
| `Register Contract Changes` | Boolean |  | Sözleşme değişikliklerini kaydet | 14 |
| `Contract Inv. Line Text Code` | Code | 20 | Sözleşme faturası satır metni kodu | 15 |
| `Contract Line Inv. Text Code` | Code | 20 | Sözleşme satırının fatura metni kodu | 16 |
| `Contract Inv. Period Text Code` | Code | 20 | Sözleşme fatura dönemi metni kodu | 19 |
| `Contract Credit Line Text Code` | Code | 20 | Sözleşme dekontu satır metni kodu | 20 |
| `Send First Warning To` | Text | 80 | İlk uyarının gideceği adres | 23 |
| `Send Second Warning To` | Text | 80 | İkinci uyarının gideceği adres | 24 |
| `Send Third Warning To` | Text | 80 | Üçüncü uyarının gideceği adres | 25 |
| `First Warning Within (Hours)` | Decimal |  | İlk uyarı süresi (saat) | 26 |
| `Second Warning Within (Hours)` | Decimal |  | İkinci uyarı süresi (saat) | 27 |
| `Third Warning Within (Hours)` | Decimal |  | Üçüncü uyarı süresi (saat) | 28 |
| `Next Service Calc. Method` | Option |  | Sonraki servis hesaplama yöntemi (0 Planlandı, 1 Gerçekleşen) | 29 |
| `Service Order Type Mandatory` | Boolean |  | Servis siparişi türü zorunlu | 30 |
| `Service Zones Option` | Option |  | Servis bölgesi denetimi (0 Kod gösterilir, 1 Uyarı gösterilir, 2 Kullanılmıyor) | 31 |
| `Service Order Start Mandatory` | Boolean |  | Servis başlangıcı girilmesi zorunlu | 32 |
| `Service Order Finish Mandatory` | Boolean |  | Servis bitişi girilmesi zorunlu | 33 |
| `Resource Skills Option` | Option |  | Kaynak becerisi denetimi (0 Kod gösterilir, 1 Uyarı gösterilir, 2 Kullanılmıyor) | 36 |
| `One Service Item Line/Order` | Boolean |  | Siparişte tek servis ürünü | 37 |
| `Unit of Measure Mandatory` | Boolean |  | Ölçü birimi zorunlu | 38 |
| `Fault Reason Code Mandatory` | Boolean |  | Arıza nedeni zorunlu | 39 |
| `Contract Serv. Ord.  Max. Days` | Integer |  | Sözleşmeli sipariş oluşturulacak en çok gün | 40 |
| `Last Contract Service Date` | Date |  | Sözleşmeli siparişin son oluşturulduğu tarih | 41 |
| `Work Type Code Mandatory` | Boolean |  | İş türü kodu zorunlu | 42 |
| `Logo Position on Documents` | Option |  | Belgelerde logo yeri (0 Logo yok, 1 Sol, 2 Orta, 3 Sağ) | 43 |
| `Use Contract Cancel Reason` | Boolean |  | Sözleşme iptalinde neden sor | 44 |
| `Default Response Time (Hours)` | Decimal |  | Varsayılan yanıt süresi (saat) | 45 |
| `Ext. Doc. No. Mandatory` | Boolean |  | Dış belge numarası zorunlu | 46 |
| `Default Warranty Duration` | DateFormula |  | Varsayılan garanti süresi | 52 |
| `Service Invoice Nos.` | Code | 20 | Servis faturası numara serisi | 54 |
| `Contract Invoice Nos.` | Code | 20 | Sözleşme faturası numara serisi | 55 |
| `Service Item Nos.` | Code | 20 | Servis ürünü numara serisi | 56 |
| `Service Order Nos.` | Code | 20 | Servis siparişi numara serisi | 57 |
| `Service Contract Nos.` | Code | 20 | Servis sözleşmesi numara serisi | 58 |
| `Contract Template Nos.` | Code | 20 | Sözleşme şablonu numara serisi | 59 |
| `Troubleshooting Nos.` | Code | 20 | Sorun giderme numara serisi | 60 |
| `Prepaid Posting Document Nos.` | Code | 20 | Peşin tahsilat kaydı belge numara serisi | 61 |
| `Loaner Nos.` | Code | 20 | Ödünç ürün numara serisi | 62 |
| `Serv. Job Responsibility Code` | Code | 10 | Servis sorumlusunun görev kodu | 63 |
| `Contract Value Calc. Method` | Option |  | Sözleşme değeri hesaplama yöntemi (0 Yok, 1 Birim fiyata göre, 2 Birim maliyete göre) | 64 |
| `Contract Value %` | Decimal |  | Sözleşme değeri oranı (%) | 65 |
| `Service Quote Nos.` | Code | 20 | Servis teklifi numara serisi | 66 |
| `Posted Service Invoice Nos.` | Code | 20 | Kaydedilmiş servis faturası numara serisi | 68 |
| `Posted Serv. Credit Memo Nos.` | Code | 20 | Kaydedilmiş servis alacak dekontu numara serisi | 69 |
| `Posted Service Shipment Nos.` | Code | 20 | Kaydedilmiş servis sevkiyatı numara serisi | 70 |
| `Shipment on Invoice` | Boolean |  | Fatura kaydında sevkiyat oluştur | 76 |
| `Skip Manual Reservation` | Boolean |  | Elle rezervasyonu atla | 77 |
| `Copy Comments Order to Invoice` | Boolean |  | Yorumları siparişten faturaya kopyala | 81 |
| `Copy Comments Order to Shpt.` | Boolean |  | Yorumları siparişten sevkiyata kopyala | 82 |
| `Service Credit Memo Nos.` | Code | 20 | Servis alacak dekontu numara serisi | 85 |
| `Enable Concurrent Posting` | Boolean |  | Eşzamanlı kayda izin ver | 95 |
| `Allow Multiple Posting Groups` | Boolean |  | Birden çok muhasebe grubuna izin ver | 175 |
| `Check Multiple Posting Groups` | Enum |  | Birden çok muhasebe grubunu denetle | 176 |
| `Archive Quotes` | Enum |  | Teklifleri arşivle (0 Hiçbir zaman, 1 Soru, 2 Her zaman) | 185 |
| `Archive Orders` | Boolean |  | Siparişleri arşivle | 186 |
| `Del. Filed Cont. w. main Cont.` | Boolean |  | Sözleşme silinince arşivi de sil | 190 |
| `Serv. Inv. Template Name` | Code | 10 | Servis faturası günlük şablonu | 200 |
| `Serv. Contr. Inv. Templ. Name` | Code | 10 | Sözleşme faturası günlük şablonu | 201 |
| `Serv. Contr. Cr.M. Templ. Name` | Code | 10 | Sözleşme dekontu günlük şablonu | 202 |
| `Serv. Cr. Memo Templ. Name` | Code | 10 | Servis dekontu günlük şablonu | 203 |
| `Copy Line Descr. to G/L Entry` | Boolean |  | Satır açıklamasını muhasebe kaydına kopyala | 210 |
| `Copy Time Sheet to Order` | Boolean |  | Zaman çizelgesini siparişe kopyala | 950 |
| `Base Calendar Code` | Code | 10 | Temel takvim kodu | 7600 |
| `Contract Credit Memo Nos.` | Code | 20 | Sözleşme alacak dekontu numara serisi | 7601 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Service Order Starting Fee` | [`Service Cost`](#service-cost) | Code ile eşleşir |
| `Contract Inv. Line Text Code` | [`Standard Text`](20-genel.md#standard-text) | Code ile eşleşir |
| `Contract Line Inv. Text Code` | [`Standard Text`](20-genel.md#standard-text) | Code ile eşleşir |
| `Contract Inv. Period Text Code` | [`Standard Text`](20-genel.md#standard-text) | Code ile eşleşir |
| `Contract Credit Line Text Code` | [`Standard Text`](20-genel.md#standard-text) | Code ile eşleşir |
| `Service Invoice Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Contract Invoice Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Service Item Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Service Order Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Service Contract Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Contract Template Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Troubleshooting Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Prepaid Posting Document Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Loaner Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Serv. Job Responsibility Code` | [`Job Responsibility`](16-crm.md#job-responsibility) | Code ile eşleşir |
| `Service Quote Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Posted Service Invoice Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Posted Serv. Credit Memo Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Posted Service Shipment Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Service Credit Memo Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Serv. Inv. Template Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Name ile eşleşir |
| `Serv. Contr. Inv. Templ. Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Name ile eşleşir |
| `Serv. Contr. Cr.M. Templ. Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Name ile eşleşir |
| `Serv. Cr. Memo Templ. Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Name ile eşleşir |
| `Base Calendar Code` | [`Base Calendar`](20-genel.md#base-calendar) | Code ile eşleşir |
| `Contract Credit Memo Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |

## Troubleshooting Header

Sorun giderme rehberi başlıkları

> Tablo numarası 5943. SQL adı: Business Central'da `[ŞİRKET ADI$Troubleshooting Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Troubleshooting Header]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `No. Series` | Code | 20 | Numara serisi | 3 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |

## Troubleshooting Line

Sorun giderme rehberi satırları

> Tablo numarası 5944. SQL adı: Business Central'da `[ŞİRKET ADI$Troubleshooting Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Troubleshooting Line]`.

**Birincil anahtar:** `No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Comment` | Text | 80 | Yorum | 3 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `No.` | [`Troubleshooting Header`](#troubleshooting-header) | No. ile eşleşir |

## Service Header Archive

Arşivlenen servis belgesi sürümlerinin başlıkları

> Tablo numarası 6010. SQL adı: Business Central'da `[ŞİRKET ADI$Service Header Archive$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Service Header Archive]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`.

**Birincil anahtar:** `Document Type`, `No.`, `Doc. No. Occurrence`, `Version No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document Type` | Enum |  | Belge türü (0 Teklif, 1 Sipariş, 2 Fatura, 3 Alacak dekontu) | 1 |
| `Customer No.` | Code | 20 | Müşteri numarası | 2 |
| `No.` | Code | 20 | Numara | 3 |
| `Bill-to Customer No.` | Code | 20 | Fatura kesilen müşteri numarası | 4 |
| `Bill-to Name` | Text | 100 | Fatura müşterisi: ad | 5 |
| `Bill-to Name 2` | Text | 50 | Fatura müşterisi: adın devamı | 6 |
| `Bill-to Address` | Text | 100 | Fatura müşterisi: adres | 7 |
| `Bill-to Address 2` | Text | 50 | Fatura müşterisi: adresin devamı | 8 |
| `Bill-to City` | Text | 30 | Fatura müşterisi: il/ilçe | 9 |
| `Bill-to Contact` | Text | 100 | Fatura müşterisi: ilgili kişi | 10 |
| `Your Reference` | Text | 35 | Karşı tarafın referansı | 11 |
| `Ship-to Code` | Code | 10 | Sevk adresi kodu | 12 |
| `Ship-to Name` | Text | 100 | Sevk adresi: ad | 13 |
| `Ship-to Name 2` | Text | 50 | Sevk adresi: adın devamı | 14 |
| `Ship-to Address` | Text | 100 | Sevk adresi: adres | 15 |
| `Ship-to Address 2` | Text | 50 | Sevk adresi: adresin devamı | 16 |
| `Ship-to City` | Text | 30 | Sevk adresi: il/ilçe | 17 |
| `Ship-to Contact` | Text | 100 | Sevk adresi: ilgili kişi | 18 |
| `Order Date` | Date |  | Sipariş tarihi | 19 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 20 |
| `Posting Description` | Text | 100 | Kayıt açıklaması | 22 |
| `Payment Terms Code` | Code | 10 | Ödeme koşulu kodu | 23 |
| `Due Date` | Date |  | Vade tarihi | 24 |
| `Payment Discount %` | Decimal |  | Peşin ödeme iskontosu (%) | 25 |
| `Pmt. Discount Date` | Date |  | Peşin ödeme iskontosu tarihi | 26 |
| `Shipment Method Code` | Code | 10 | Teslim şekli kodu | 27 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 28 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 29 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 30 |
| `Customer Posting Group` | Code | 20 | Müşteri muhasebe grubu | 31 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 32 |
| `Currency Factor` | Decimal |  | Kur çarpanı (döviz tutarı / yerel tutar) | 33 |
| `Customer Price Group` | Code | 10 | Müşteri fiyat grubu | 34 |
| `Prices Including VAT` | Boolean |  | Fiyatlar KDV dahil | 35 |
| `Invoice Disc. Code` | Code | 20 | Fatura iskontosu kodu | 37 |
| `Customer Disc. Group` | Code | 20 | Müşteri iskonto grubu | 40 |
| `Language Code` | Code | 10 | Dil kodu | 41 |
| `Format Region` | Text | 80 | Sayı ve tarih biçimi bölgesi | 42 |
| `Salesperson Code` | Code | 20 | Satış temsilcisi kodu | 43 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Service Comment Line Archive | 46 |
| `No. Printed` | Integer |  | Yazdırılma sayısı | 47 |
| `Applies-to Doc. Type` | Enum |  | Kapatılacak belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 52 |
| `Applies-to Doc. No.` | Code | 20 | Kapatılacak belge numarası | 53 |
| `Bal. Account No.` | Code | 20 | Karşı hesap numarası | 55 |
| `Shipping No.` | Code | 20 | Oluşacak sevkiyat numarası | 62 |
| `Posting No.` | Code | 20 | Oluşacak kayıtlı belge numarası | 63 |
| `Last Shipping No.` | Code | 20 | Son sevkiyat numarası | 64 |
| `Last Posting No.` | Code | 20 | Son kayıtlı belge numarası | 65 |
| `VAT Registration No.` | Text | 20 | Vergi kimlik numarası (KDV sicil no) | 70 |
| `Combine Shipments` | Boolean |  | Sevkiyatlar tek faturada birleştirilsin | 71 |
| `Reason Code` | Code | 10 | Neden kodu | 73 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 74 |
| `EU 3-Party Trade` | Boolean |  | AB üçlü ticareti | 75 |
| `Transaction Type` | Code | 10 | İşlem türü (Intrastat) | 76 |
| `Transport Method` | Code | 10 | Taşıma yöntemi (Intrastat) | 77 |
| `VAT Country/Region Code` | Code | 10 | KDV ülke/bölge kodu | 78 |
| `Name` | Text | 100 | Ad | 79 |
| `Name 2` | Text | 50 | Adın devamı | 80 |
| `Address` | Text | 100 | Adres | 81 |
| `Address 2` | Text | 50 | Adresin devamı | 82 |
| `City` | Text | 30 | İl/ilçe | 83 |
| `Contact Name` | Text | 100 | İlgili kişi adı | 84 |
| `Bill-to Post Code` | Code | 20 | Fatura müşterisi: posta kodu | 85 |
| `Bill-to County` | Text | 30 | Fatura müşterisi: bölge/eyalet | 86 |
| `Bill-to Country/Region Code` | Code | 10 | Fatura müşterisi: ülke/bölge kodu | 87 |
| `Post Code` | Code | 20 | Posta kodu | 88 |
| `County` | Text | 30 | Bölge/eyalet | 89 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 90 |
| `Ship-to Post Code` | Code | 20 | Sevk adresi: posta kodu | 91 |
| `Ship-to County` | Text | 30 | Sevk adresi: bölge/eyalet | 92 |
| `Ship-to Country/Region Code` | Code | 10 | Sevk adresi: ülke/bölge kodu | 93 |
| `Bal. Account Type` | Enum |  | Karşı hesap türü (0 Ana hesap, 1 Banka hesabı) | 94 |
| `Exit Point` | Code | 10 | Çıkış noktası | 97 |
| `Correction` | Boolean |  | Düzeltme kaydı (borç/alacak eksi tutarla) | 98 |
| `Document Date` | Date |  | Belge tarihi | 99 |
| `External Document No.` | Code | 35 | Dış belge numarası | 100 |
| `Area` | Code | 10 | Alan (Intrastat) | 101 |
| `Transaction Specification` | Code | 10 | İşlem ayrıntısı (Intrastat) | 102 |
| `Payment Method Code` | Code | 10 | Ödeme yöntemi kodu | 104 |
| `Shipping Agent Code` | Code | 10 | Nakliyeci kodu | 105 |
| `No. Series` | Code | 20 | Numara serisi | 107 |
| `Posting No. Series` | Code | 20 | Kayıt numara serisi | 108 |
| `Shipping No. Series` | Code | 20 | Sevkiyat numara serisi | 109 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 114 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi | 115 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 116 |
| `Reserve` | Enum |  | Rezervasyon ayarı (0 Hiçbir zaman, 1 İsteğe bağlı, 2 Her zaman) | 117 |
| `Applies-to ID` | Code | 50 | Kapama işareti (aynı değeri taşıyan kayıtlar birlikte kapatılır) | 118 |
| `VAT Base Discount %` | Decimal |  | KDV matrahı iskontosu (%) | 119 |
| `Status` | Enum |  | Durum (0 Bekliyor, 1 İşlemde, 2 Bitti, 3 Beklemede) | 120 |
| `Invoice Discount Calculation` | Option |  | Fatura iskontosu hesaplama türü (0 Yok, 1 Yüzde, 2 Tutar) | 121 |
| `Invoice Discount Value` | Decimal |  | Fatura iskontosu değeri | 122 |
| `Company Bank Account Code` | Code | 20 | Şirketin banka hesabı kodu | 129 |
| `Release Status` | Enum |  | Serbest bırakma durumu (0 Açık, 1 Sevke hazır) | 130 |
| `VAT Reporting Date` | Date |  | KDV raporlama tarihi | 131 |
| `No. of Archived Versions` | Integer |  | Arşivlenen sürüm sayısı; FlowField, SQL'de yok, kaynağı Service Header Archive | 145 |
| `Incoming Document Entry No.` | Integer |  | Gelen belge kayıt numarası | 165 |
| `Journal Templ. Name` | Code | 10 | Günlük şablonu adı | 178 |
| `Work Description` | Blob |  | İş açıklaması | 200 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Direct Debit Mandate ID` | Code | 35 | Otomatik tahsilat talimatı numarası | 1200 |
| `Source Doc. Exists` | Boolean |  | Kaynak belge duruyor; FlowField, SQL'de yok, kaynağı Service Header | 3998 |
| `Last Archived Date` | DateTime |  | Son arşivleme tarihi; FlowField, SQL'de yok, kaynağı Service Header Archive | 3999 |
| `Interaction Exist` | Boolean |  | Etkileşim kaydı var | 5043 |
| `Time Archived` | Time |  | Arşivleme saati | 5044 |
| `Date Archived` | Date |  | Arşivleme tarihi | 5045 |
| `Archived By` | Code | 50 | Arşivleyen kullanıcı | 5046 |
| `Version No.` | Integer |  | Sürüm numarası | 5047 |
| `Doc. No. Occurrence` | Integer |  | Belge numarasının kaçıncı kullanımı | 5048 |
| `Contact No.` | Code | 20 | İlgili kişi numarası | 5052 |
| `Bill-to Contact No.` | Code | 20 | Fatura kesilen ilgili kişi numarası | 5053 |
| `Responsibility Center` | Code | 10 | Sorumluluk merkezi | 5700 |
| `Shipping Advice` | Enum |  | Sevk şekli (0 Kısmi, 1 Tam) | 5750 |
| `Location Filter` | Code | 10 | Lokasyon süzgeci; FlowFilter, SQL'de yok | 5754 |
| `Shipping Time` | DateFormula |  | Nakliye süresi | 5792 |
| `Shipping Agent Service Code` | Code | 10 | Nakliyeci hizmet kodu | 5794 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 5796 |
| `Description` | Text | 100 | Açıklama | 5902 |
| `Service Order Type` | Code | 10 | Servis siparişi türü | 5904 |
| `Link Service to Service Item` | Boolean |  | Servisi servis ürününe bağla | 5905 |
| `Priority` | Option |  | Öncelik (0 Düşük, 1 Orta, 2 Yüksek) | 5907 |
| `Allocated Hours` | Decimal |  | Ayrılan saat; FlowField, SQL'de yok, kaynağı Service Order Allocat. Archive | 5911 |
| `Phone No.` | Text | 30 | Telefon | 5915 |
| `E-Mail` | Text | 80 | E-posta | 5916 |
| `Phone No. 2` | Text | 30 | İkinci telefon | 5917 |
| `Fax No.` | Text | 30 | Faks | 5918 |
| `No. of Unallocated Items` | Integer |  | Atanmamış ürün sayısı | 5921 |
| `Order Time` | Time |  | Sipariş saati | 5923 |
| `Default Response Time (Hours)` | Decimal |  | Varsayılan yanıt süresi (saat) | 5924 |
| `Actual Response Time (Hours)` | Decimal |  | Gerçekleşen yanıt süresi (saat) | 5925 |
| `Service Time (Hours)` | Decimal |  | Servis süresi (saat) | 5926 |
| `Response Date` | Date |  | Yanıt tarihi | 5927 |
| `Response Time` | Time |  | Yanıt saati | 5928 |
| `Starting Date` | Date |  | Başlangıç tarihi | 5929 |
| `Starting Time` | Time |  | Başlangıç saati | 5930 |
| `Finishing Date` | Date |  | Bitiş tarihi | 5931 |
| `Finishing Time` | Time |  | Bitiş saati | 5932 |
| `Notify Customer` | Option |  | Müşteri bilgilendirme yolu (0 Hayır, 1 1. telefonla, 2 2. telefonla, 3 Faksla, 4 E-postayla) | 5936 |
| `Max. Labor Unit Price` | Decimal |  | En yüksek işçilik birim fiyatı | 5937 |
| `Warning Status` | Option |  | Uyarı durumu (0 boş, 1 Birinci uyarı, 2 İkinci uyarı, 3 Üçüncü uyarı) | 5938 |
| `No. of Allocations` | Integer |  | Atama sayısı; FlowField, SQL'de yok, kaynağı Service Order Allocat. Archive | 5939 |
| `Contract No.` | Code | 20 | Sözleşme numarası | 5940 |
| `Resource Filter` | Code | 20 | Kaynak süzgeci; FlowFilter, SQL'de yok | 5953 |
| `Ship-to Fax No.` | Text | 30 | Sevk adresi: faks | 5955 |
| `Ship-to E-Mail` | Text | 80 | Sevk adresi: e-posta | 5956 |
| `Resource Group Filter` | Code | 20 | Kaynak grubu süzgeci; FlowFilter, SQL'de yok | 5957 |
| `Ship-to Phone` | Text | 30 | Sevk adresi: telefon | 5958 |
| `Ship-to Phone 2` | Text | 30 | Sevk adresi: ikinci telefon | 5959 |
| `Service Zone Code` | Code | 10 | Servis bölgesi kodu | 5968 |
| `Expected Finishing Date` | Date |  | Beklenen bitiş tarihi | 5981 |
| `Price Calculation Method` | Enum |  | Fiyat hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7000 |
| `Allow Line Disc.` | Boolean |  | Satır iskontosuna izin ver | 7001 |
| `Assigned User ID` | Code | 50 | Atanan kullanıcı | 9000 |
| `Service Quote No.` | Code | 20 | Servis teklifi numarası | 9001 |
| `Applicable For Serv. Decl.` | Boolean |  | Hizmet beyanına girer; Service Declaration eklentisi | 5010 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Bill-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Code ile eşleşir; Customer No. = Customer No. |
| `Ship-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Code ile eşleşir |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Code ile eşleşir |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Customer Posting Group` | [`Customer Posting Group`](02-musteri.md#customer-posting-group) | Code ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Code ile eşleşir |
| `Customer Disc. Group` | [`Customer Discount Group`](07-fiyat.md#customer-discount-group) | Code ile eşleşir |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |
| `Salesperson Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Code ile eşleşir |
| `Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Bal. Account Type = G/L Account iken |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Bal. Account Type = Bank Account iken |
| `Last Shipping No.` | [`Service Shipment Header`](#service-shipment-header) | No. ile eşleşir |
| `Last Posting No.` | [`Service Invoice Header`](#service-invoice-header) | No. ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Code ile eşleşir |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Code ile eşleşir |
| `VAT Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir |
| `Bill-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir |
| `Bill-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Ship-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Code ile eşleşir |
| `Area` | [`Area`](20-genel.md#area) | Code ile eşleşir |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Code ile eşleşir |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Code ile eşleşir |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Shipping No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `Company Bank Account Code` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Currency Code = Currency Code |
| `Incoming Document Entry No.` | [`Incoming Document`](21-sistem.md#incoming-document) | Entry No. ile eşleşir |
| `Journal Templ. Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Name ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Direct Debit Mandate ID` | [`SEPA Direct Debit Mandate`](04-banka-odeme.md#sepa-direct-debit-mandate) | ID ile eşleşir; Customer No. = Bill-to Customer No. |
| `Archived By` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Bill-to Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Code ile eşleşir; Shipping Agent Code = Shipping Agent Code |
| `Service Order Type` | [`Service Order Type`](#service-order-type) | Code ile eşleşir |
| `Contract No.` | [`Service Contract Header`](#service-contract-header) | Contract No. ile eşleşir; Customer No. = Customer No.; Ship-to Code = Ship-to Code; Bill-to Customer No. = Bill-to Customer No. |
| `Service Zone Code` | [`Service Zone`](#service-zone) | Code ile eşleşir |
| `Assigned User ID` | [`User Setup`](21-sistem.md#user-setup) | User ID ile eşleşir |

## Service Item Line Archive

Arşivlenen servis belgesindeki servis ürünleri

> Tablo numarası 6011. SQL adı: Business Central'da `[ŞİRKET ADI$Service Item Line Archive$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Service Item Line Archive]`.

**Birincil anahtar:** `Document Type`, `Document No.`, `Doc. No. Occurrence`, `Version No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document No.` | Code | 20 | Belge numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Service Item No.` | Code | 20 | Servis ürünü numarası | 3 |
| `Service Item Group Code` | Code | 10 | Servis ürünü grubu kodu | 4 |
| `Item No.` | Code | 20 | Stok numarası | 5 |
| `Serial No.` | Code | 50 | Seri numarası | 6 |
| `Description` | Text | 100 | Açıklama | 7 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 8 |
| `Repair Status Code` | Code | 10 | Onarım durumu kodu | 9 |
| `Priority` | Option |  | Öncelik (0 Düşük, 1 Orta, 2 Yüksek) | 10 |
| `Response Time (Hours)` | Decimal |  | Yanıt süresi (saat) | 11 |
| `Response Date` | Date |  | Yanıt tarihi | 12 |
| `Response Time` | Time |  | Yanıt saati | 13 |
| `Starting Date` | Date |  | Başlangıç tarihi | 14 |
| `Starting Time` | Time |  | Başlangıç saati | 15 |
| `Finishing Date` | Date |  | Bitiş tarihi | 16 |
| `Finishing Time` | Time |  | Bitiş saati | 17 |
| `Service Shelf No.` | Code | 10 | Servis rafı numarası | 18 |
| `Warranty Starting Date (Parts)` | Date |  | Parça garantisi başlangıcı | 19 |
| `Warranty Ending Date (Parts)` | Date |  | Parça garantisi bitişi | 20 |
| `Warranty` | Boolean |  | Garanti | 21 |
| `Warranty % (Parts)` | Decimal |  | Parça garantisi oranı (%) | 22 |
| `Warranty % (Labor)` | Decimal |  | İşçilik garantisi oranı (%) | 23 |
| `Warranty Starting Date (Labor)` | Date |  | İşçilik garantisi başlangıcı | 24 |
| `Warranty Ending Date (Labor)` | Date |  | İşçilik garantisi bitişi | 25 |
| `Contract No.` | Code | 20 | Sözleşme numarası | 26 |
| `Loaner No.` | Code | 20 | Ödünç ürün numarası | 28 |
| `Vendor No.` | Code | 20 | Satıcı numarası | 29 |
| `Vendor Item No.` | Text | 50 | Satıcının ürün numarası | 30 |
| `Fault Reason Code` | Code | 10 | Arıza nedeni kodu | 31 |
| `Service Price Group Code` | Code | 10 | Servis fiyat grubu kodu | 32 |
| `Fault Area Code` | Code | 10 | Arıza bölgesi kodu | 33 |
| `Symptom Code` | Code | 10 | Belirti kodu | 34 |
| `Fault Code` | Code | 10 | Arıza kodu | 35 |
| `Resolution Code` | Code | 10 | Çözüm kodu | 36 |
| `Variant Code` | Code | 10 | Varyant kodu | 40 |
| `Actual Response Time (Hours)` | Decimal |  | Gerçekleşen yanıt süresi (saat) | 42 |
| `Document Type` | Enum |  | Belge türü (0 Teklif, 1 Sipariş, 2 Fatura, 3 Alacak dekontu) | 43 |
| `Serv. Price Adjmt. Gr. Code` | Code | 10 | Servis fiyat düzeltme grubu kodu | 44 |
| `Adjustment Type` | Option |  | Fiyat düzeltme türü (0 Sabit, 1 En çok, 2 En az) | 45 |
| `Base Amount to Adjust` | Decimal |  | Düzeltilecek matrah | 46 |
| `Contract Line No.` | Integer |  | Sözleşme satır numarası | 63 |
| `Ship-to Code` | Code | 10 | Sevk adresi kodu | 64 |
| `Customer No.` | Code | 20 | Müşteri numarası | 65 |
| `Responsibility Center` | Code | 10 | Sorumluluk merkezi | 97 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 100 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 101 |
| `Release Status` | Enum |  | Serbest bırakma durumu (0 Açık, 1 Sevke hazır) | 130 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Version No.` | Integer |  | Sürüm numarası | 5047 |
| `Doc. No. Occurrence` | Integer |  | Belge numarasının kaçıncı kullanımı | 5048 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Document No.` | [`Service Header Archive`](#service-header-archive) | No. ile eşleşir; Document Type = Document Type; Doc. No. Occurrence = Doc. No. Occurrence; Version No. = Version No. |
| `Service Item No.` | [`Service Item`](#service-item) | No. ile eşleşir |
| `Service Item Group Code` | [`Service Item Group`](#service-item-group) | Code ile eşleşir |
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Repair Status Code` | [`Repair Status`](#repair-status) | Code ile eşleşir |
| `Service Shelf No.` | [`Service Shelf`](#service-shelf) | No. ile eşleşir |
| `Contract No.` | [`Service Contract Header`](#service-contract-header) | Contract No. ile eşleşir |
| `Loaner No.` | [`Loaner`](#loaner) | No. ile eşleşir |
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Fault Reason Code` | [`Fault Reason Code`](#fault-reason-code) | Code ile eşleşir |
| `Service Price Group Code` | [`Service Price Group`](#service-price-group) | Code ile eşleşir |
| `Fault Area Code` | [`Fault Area`](#fault-area) | Code ile eşleşir |
| `Symptom Code` | [`Symptom Code`](#symptom-code) | Code ile eşleşir |
| `Fault Code` | [`Fault Code`](#fault-code) | Code ile eşleşir; Fault Area Code = Fault Area Code; Symptom Code = Symptom Code |
| `Resolution Code` | [`Resolution Code`](#resolution-code) | Code ile eşleşir |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Serv. Price Adjmt. Gr. Code` | [`Service Price Adjustment Group`](#service-price-adjustment-group) | Code ile eşleşir |
| `Contract Line No.` | [`Service Contract Line`](#service-contract-line) | Line No. ile eşleşir; Contract No. = Contract No. |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Code ile eşleşir; Customer No. = Customer No. |
| `Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |

## Service Line Archive

Arşivlenen servis belgesi satırları

> Tablo numarası 6012. SQL adı: Business Central'da `[ŞİRKET ADI$Service Line Archive$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Service Line Archive]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`.

**Birincil anahtar:** `Document Type`, `Document No.`, `Doc. No. Occurrence`, `Version No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document Type` | Enum |  | Belge türü (0 Teklif, 1 Sipariş, 2 Fatura, 3 Alacak dekontu) | 1 |
| `Customer No.` | Code | 20 | Müşteri numarası | 2 |
| `Document No.` | Code | 20 | Belge numarası | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Type` | Enum |  | Tür (0 boş, 1 Stok, 2 Kaynak, 3 Maliyet, 4 Ana hesap) | 5 |
| `No.` | Code | 20 | Numara | 6 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 7 |
| `Posting Group` | Code | 20 | Muhasebe grubu | 8 |
| `Description` | Text | 100 | Açıklama | 11 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 12 |
| `Unit of Measure` | Text | 50 | Ölçü birimi | 13 |
| `Quantity` | Decimal |  | Miktar | 15 |
| `Outstanding Quantity` | Decimal |  | Açık (bekleyen) miktar | 16 |
| `Qty. to Invoice` | Decimal |  | Faturalanacak miktar | 17 |
| `Qty. to Ship` | Decimal |  | Sevk edilecek miktar | 18 |
| `Unit Price` | Decimal |  | Birim satış fiyatı | 22 |
| `Unit Cost (LCY)` | Decimal |  | Birim maliyet, yerel para biriminde | 23 |
| `VAT %` | Decimal |  | KDV oranı (%) | 25 |
| `Line Discount %` | Decimal |  | Satır iskontosu (%) | 27 |
| `Line Discount Amount` | Decimal |  | Satır iskontosu tutarı | 28 |
| `Amount` | Decimal |  | Tutar | 29 |
| `Amount Including VAT` | Decimal |  | KDV dahil tutar | 30 |
| `Allow Invoice Disc.` | Boolean |  | Fatura iskontosuna izin ver | 32 |
| `Gross Weight` | Decimal |  | Brüt ağırlık | 34 |
| `Net Weight` | Decimal |  | Net ağırlık | 35 |
| `Units per Parcel` | Decimal |  | Koli başına birim | 36 |
| `Unit Volume` | Decimal |  | Birim hacim | 37 |
| `Appl.-to Item Entry` | Integer |  | Kapatılacak stok hareketi numarası | 38 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 40 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 41 |
| `Customer Price Group` | Code | 10 | Müşteri fiyat grubu | 42 |
| `Job No.` | Code | 20 | Proje numarası | 45 |
| `Job Task No.` | Code | 20 | Proje görevi numarası | 46 |
| `Job Line Type` | Enum |  | Proje satır türü (0 boş, 1 Bütçe, 2 Faturalanabilir, 3 Bütçe ve faturalanabilir) | 47 |
| `Work Type Code` | Code | 10 | İş türü kodu | 52 |
| `Outstanding Amount` | Decimal |  | Açık (bekleyen) tutar | 57 |
| `Qty. Shipped Not Invoiced` | Decimal |  | Sevk edilip faturalanmayan miktar | 58 |
| `Shipped Not Invoiced` | Decimal |  | Sevk edilip faturalanmayan tutar | 59 |
| `Quantity Shipped` | Decimal |  | Sevk edilen miktar | 60 |
| `Quantity Invoiced` | Decimal |  | Faturalanan miktar | 61 |
| `Shipment No.` | Code | 20 | Sevkiyat numarası | 63 |
| `Shipment Line No.` | Integer |  | Sevkiyat satır numarası | 64 |
| `Order No.` | Code | 20 | Sipariş numarası | 65 |
| `Bill-to Customer No.` | Code | 20 | Fatura kesilen müşteri numarası | 68 |
| `Inv. Discount Amount` | Decimal |  | Fatura iskontosu tutarı | 69 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 74 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 75 |
| `VAT Calculation Type` | Enum |  | KDV hesaplama türü (0 Normal KDV, 1 Sorumlu sıfatıyla KDV, 2 Tamamı KDV, 3 Satış vergisi, 4 KDV'ye tabi değil) | 77 |
| `Transaction Type` | Code | 10 | İşlem türü (Intrastat) | 78 |
| `Transport Method` | Code | 10 | Taşıma yöntemi (Intrastat) | 79 |
| `Attached to Line No.` | Integer |  | Bağlı olduğu satır numarası | 80 |
| `Exit Point` | Code | 10 | Çıkış noktası | 81 |
| `Area` | Code | 10 | Alan (Intrastat) | 82 |
| `Transaction Specification` | Code | 10 | İşlem ayrıntısı (Intrastat) | 83 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 85 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi | 86 |
| `Tax Group Code` | Code | 20 | Satış vergisi grubu kodu | 87 |
| `VAT Clause Code` | Code | 20 | KDV açıklama maddesi kodu | 88 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 89 |
| `VAT Prod. Posting Group` | Code | 20 | KDV ürün muhasebe grubu | 90 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 91 |
| `Outstanding Amount (LCY)` | Decimal |  | Açık (bekleyen) tutar, yerel para biriminde | 92 |
| `Shipped Not Invoiced (LCY)` | Decimal |  | Sevk edilip faturalanmayan tutar, yerel para biriminde | 93 |
| `Reserve` | Enum |  | Rezervasyon ayarı (0 Hiçbir zaman, 1 İsteğe bağlı, 2 Her zaman) | 96 |
| `VAT Base Amount` | Decimal |  | KDV matrahı | 99 |
| `Unit Cost` | Decimal |  | Birim maliyet | 100 |
| `System-Created Entry` | Boolean |  | Sistem tarafından oluşturuldu | 101 |
| `Line Amount` | Decimal |  | Satır tutarı | 103 |
| `VAT Difference` | Decimal |  | KDV farkı | 104 |
| `Inv. Disc. Amount to Invoice` | Decimal |  | Faturalanacak fatura iskontosu tutarı | 105 |
| `VAT Identifier` | Code | 20 | KDV tanımlayıcısı | 106 |
| `Pmt. Discount Amount` | Decimal |  | Peşin iskontosu tutarı | 145 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Time Sheet No.` | Code | 20 | Zaman çizelgesi numarası | 950 |
| `Time Sheet Line No.` | Integer |  | Zaman çizelgesi satır numarası | 951 |
| `Time Sheet Date` | Date |  | Zaman çizelgesi tarihi | 952 |
| `Job Planning Line No.` | Integer |  | Proje planlama satırı numarası | 1019 |
| `Job Remaining Qty.` | Decimal |  | Projede kalan miktar | 1030 |
| `Job Remaining Qty. (Base)` | Decimal |  | Projede kalan miktar (temel birimde) | 1031 |
| `Job Remaining Total Cost` | Decimal |  | Projede kalan toplam maliyet | 1032 |
| `Job Remaining Total Cost (LCY)` | Decimal |  | Projede kalan toplam maliyet, yerel para biriminde | 1033 |
| `Job Remaining Line Amount` | Decimal |  | Projede kalan satır tutarı | 1034 |
| `Version No.` | Integer |  | Sürüm numarası | 5047 |
| `Doc. No. Occurrence` | Integer |  | Belge numarasının kaçıncı kullanımı | 5048 |
| `Variant Code` | Code | 10 | Varyant kodu | 5402 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 5403 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 5404 |
| `Planned` | Boolean |  | Planlandı | 5405 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 5407 |
| `Qty. Rounding Precision` | Decimal |  | Miktar yuvarlama hassasiyeti | 5408 |
| `Qty. Rounding Precision (Base)` | Decimal |  | Miktar yuvarlama hassasiyeti (temel birimde) | 5409 |
| `Quantity (Base)` | Decimal |  | Miktar (temel birimde) | 5415 |
| `Outstanding Qty. (Base)` | Decimal |  | Açık (bekleyen) miktar (temel birimde) | 5416 |
| `Qty. to Invoice (Base)` | Decimal |  | Faturalanacak miktar (temel birimde) | 5417 |
| `Qty. to Ship (Base)` | Decimal |  | Sevk edilecek miktar (temel birimde) | 5418 |
| `Qty. Shipped Not Invd. (Base)` | Decimal |  | Sevk edilip faturalanmayan miktar (temel birimde) | 5458 |
| `Qty. Shipped (Base)` | Decimal |  | Sevk edilen miktar (temel birimde) | 5460 |
| `Qty. Invoiced (Base)` | Decimal |  | Faturalanan miktar (temel birimde) | 5461 |
| `Responsibility Center` | Code | 10 | Sorumluluk merkezi | 5700 |
| `Item Category Code` | Code | 20 | Stok kategorisi kodu | 5709 |
| `Nonstock` | Boolean |  | Katalog ürünü | 5710 |
| `Item Reference No.` | Code | 50 | Ürün referans numarası | 5725 |
| `Item Reference Unit of Measure` | Code | 10 | Ürün referansının ölçü birimi | 5726 |
| `Item Reference Type` | Enum |  | Ürün referansı türü (0 boş, 1 Müşteri, 2 Satıcı, 3 Barkod) | 5727 |
| `Item Reference Type No.` | Code | 30 | Ürün referansı türünün numarası | 5728 |
| `Completely Shipped` | Boolean |  | Tamamı sevk edildi | 5752 |
| `Requested Delivery Date` | Date |  | İstenen teslim tarihi | 5790 |
| `Promised Delivery Date` | Date |  | Söz verilen teslim tarihi | 5791 |
| `Shipping Time` | DateFormula |  | Nakliye süresi | 5792 |
| `Planned Delivery Date` | Date |  | Planlanan teslim tarihi | 5794 |
| `Shipping Agent Code` | Code | 10 | Nakliyeci kodu | 5796 |
| `Shipping Agent Service Code` | Code | 10 | Nakliyeci hizmet kodu | 5797 |
| `Appl.-from Item Entry` | Integer |  | Kaynak stok hareketi numarası (iadede maliyet için) | 5811 |
| `Service Item No.` | Code | 20 | Servis ürünü numarası | 5902 |
| `Appl.-to Service Entry` | Integer |  | Kapatılacak servis hareketi numarası | 5903 |
| `Service Item Line No.` | Integer |  | Servis ürünü satır numarası | 5904 |
| `Service Item Serial No.` | Code | 50 | Servis ürününün seri numarası | 5905 |
| `Service Item Line Description` | Text | 100 | Servis ürünü satırının açıklaması | 5906 |
| `Serv. Price Adjmt. Gr. Code` | Code | 10 | Servis fiyat düzeltme grubu kodu | 5907 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 5908 |
| `Order Date` | Date |  | Sipariş tarihi | 5909 |
| `Needed by Date` | Date |  | İhtiyaç tarihi | 5910 |
| `Ship-to Code` | Code | 10 | Sevk adresi kodu | 5916 |
| `Qty. to Consume` | Decimal |  | Tüketilecek miktar | 5917 |
| `Quantity Consumed` | Decimal |  | Tüketilen miktar | 5918 |
| `Qty. to Consume (Base)` | Decimal |  | Tüketilecek miktar (temel birimde) | 5919 |
| `Qty. Consumed (Base)` | Decimal |  | Tüketilen miktar (temel birimde) | 5920 |
| `Service Price Group Code` | Code | 10 | Servis fiyat grubu kodu | 5928 |
| `Fault Area Code` | Code | 10 | Arıza bölgesi kodu | 5929 |
| `Symptom Code` | Code | 10 | Belirti kodu | 5930 |
| `Fault Code` | Code | 10 | Arıza kodu | 5931 |
| `Resolution Code` | Code | 10 | Çözüm kodu | 5932 |
| `Exclude Warranty` | Boolean |  | Garanti dışı | 5933 |
| `Warranty` | Boolean |  | Garanti | 5934 |
| `Contract No.` | Code | 20 | Sözleşme numarası | 5936 |
| `Contract Disc. %` | Decimal |  | Sözleşme iskontosu (%) | 5938 |
| `Warranty Disc. %` | Decimal |  | Garanti iskontosu (%) | 5939 |
| `Component Line No.` | Integer |  | Bileşen satır numarası | 5965 |
| `Spare Part Action` | Option |  | Yedek parça işlemi (0 boş, 1 Kalıcı, 2 Geçici, 3 Bileşen değiştirildi, 4 Bileşen takıldı) | 5966 |
| `Fault Reason Code` | Code | 10 | Arıza nedeni kodu | 5967 |
| `Replaced Item No.` | Code | 20 | Değiştirilen parça numarası | 5968 |
| `Exclude Contract Discount` | Boolean |  | Sözleşme iskontosu uygulanmasın | 5969 |
| `Replaced Item Type` | Enum |  | Değiştirilen parça türü (0 boş, 1 Servis ürünü, 2 Stok) | 5970 |
| `Price Adjmt. Status` | Option |  | Fiyat düzeltme durumu (0 boş, 1 Düzeltildi, 2 Değiştirildi) | 5994 |
| `Line Discount Type` | Option |  | Satır iskontosu türü (0 boş, 1 Garanti iskontosu, 2 Sözleşme iskontosu, 3 Satır iskontosu, 4 Elle) | 5997 |
| `Copy Components From` | Option |  | Bileşenlerin kopyalandığı kaynak (0 Yok, 1 Stok ürün ağacı, 2 Eski servis ürünü, 3 Seri numarasız eski servis ürünü) | 5999 |
| `Return Reason Code` | Code | 10 | İade nedeni kodu | 6608 |
| `Price Calculation Method` | Enum |  | Fiyat hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7000 |
| `Allow Line Disc.` | Boolean |  | Satır iskontosuna izin ver | 7001 |
| `Customer Disc. Group` | Code | 20 | Müşteri iskonto grubu | 7002 |
| `Qty. Picked` | Decimal |  | Toplanan miktar | 7300 |
| `Qty. Picked (Base)` | Decimal |  | Toplanan miktar (temel birimde) | 7301 |
| `Completely Picked` | Boolean |  | Tamamı toplandı | 7302 |
| `Pick Qty. (Base)` | Decimal |  | Toplama miktarı (temel birimde) | 7303 |
| `Service Transaction Type Code` | Code | 20 | Hizmet işlem türü kodu; Service Declaration eklentisi | 5010 |
| `Applicable For Serv. Decl.` | Boolean |  | Hizmet beyanına girer; Service Declaration eklentisi | 5011 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Document No.` | [`Service Header Archive`](#service-header-archive) | No. ile eşleşir; Document Type = Document Type; Doc. No. Occurrence = Doc. No. Occurrence; Version No. = Version No. |
| `No.` | [`Standard Text`](20-genel.md#standard-text) | Code ile eşleşir; Type = boş iken |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Type = G/L Account iken |
| `No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Type = Item iken |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir; Type = Resource iken |
| `No.` | [`Service Cost`](#service-cost) | Code ile eşleşir; Type = Cost iken |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Posting Group` | [`Inventory Posting Group`](08-stok.md#inventory-posting-group) | Code ile eşleşir; Type = Item iken |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Code ile eşleşir |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | No. ile eşleşir |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Job Task No. ile eşleşir; Job No. = Job No. |
| `Work Type Code` | [`Work Type`](12-proje-kaynak.md#work-type) | Code ile eşleşir |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Code ile eşleşir |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Code ile eşleşir |
| `Attached to Line No.` | [`Service Line Archive`](#service-line-archive) | Line No. ile eşleşir; Document Type = Document Type; Document No. = Document No.; Doc. No. Occurrence = Doc. No. Occurrence; Version No. = Version No. |
| `Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Code ile eşleşir |
| `Area` | [`Area`](20-genel.md#area) | Code ile eşleşir |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Code ile eşleşir |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Code ile eşleşir |
| `VAT Clause Code` | [`VAT Clause`](17-kdv-vergi.md#vat-clause) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Code ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Time Sheet No.` | [`Time Sheet Header`](12-proje-kaynak.md#time-sheet-header) | No. ile eşleşir |
| `Time Sheet Line No.` | [`Time Sheet Line`](12-proje-kaynak.md#time-sheet-line) | Line No. ile eşleşir; Time Sheet No. = Time Sheet No. |
| `Time Sheet Date` | [`Time Sheet Detail`](12-proje-kaynak.md#time-sheet-detail) | Date ile eşleşir; Time Sheet No. = Time Sheet No.; Time Sheet Line No. = Time Sheet Line No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Unit of Measure Code` | [`Resource Unit of Measure`](12-proje-kaynak.md#resource-unit-of-measure) | Code ile eşleşir; Resource No. = No.; Type = Resource iken |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Item Category Code` | [`Item Category`](08-stok.md#item-category) | Code ile eşleşir |
| `Item Reference Unit of Measure` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Code ile eşleşir |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Code ile eşleşir; Shipping Agent Code = Shipping Agent Code |
| `Service Item No.` | [`Service Item`](#service-item) | No. ile eşleşir |
| `Service Item Line No.` | [`Service Item Line Archive`](#service-item-line-archive) | Line No. ile eşleşir; Document Type = Document Type; Document No. = Document No.; Doc. No. Occurrence = Doc. No. Occurrence; Version No. = Version No. |
| `Serv. Price Adjmt. Gr. Code` | [`Service Price Adjustment Group`](#service-price-adjustment-group) | Code ile eşleşir |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Code ile eşleşir; Customer No. = Customer No. |
| `Service Price Group Code` | [`Service Price Group`](#service-price-group) | Code ile eşleşir |
| `Fault Area Code` | [`Fault Area`](#fault-area) | Code ile eşleşir |
| `Symptom Code` | [`Symptom Code`](#symptom-code) | Code ile eşleşir |
| `Fault Code` | [`Fault Code`](#fault-code) | Code ile eşleşir; Fault Area Code = Fault Area Code; Symptom Code = Symptom Code |
| `Resolution Code` | [`Resolution Code`](#resolution-code) | Code ile eşleşir |
| `Contract No.` | [`Service Contract Header`](#service-contract-header) | Contract No. ile eşleşir |
| `Fault Reason Code` | [`Fault Reason Code`](#fault-reason-code) | Code ile eşleşir |
| `Replaced Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Replaced Item Type = Item iken |
| `Replaced Item No.` | [`Service Item`](#service-item) | No. ile eşleşir; Replaced Item Type = Service Item iken |
| `Return Reason Code` | [`Return Reason`](20-genel.md#return-reason) | Code ile eşleşir |
| `Customer Disc. Group` | [`Customer Discount Group`](07-fiyat.md#customer-discount-group) | Code ile eşleşir |
| `Service Transaction Type Code` | [`Service Transaction Type`](29-diger-eklentiler.md#service-transaction-type) | Code ile eşleşir |

## Service Order Allocat. Archive

Arşivlenen servis siparişinin kaynak atamaları

> Tablo numarası 6014. SQL adı: Business Central'da `[ŞİRKET ADI$Service Order Allocat_ Archive$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Service Order Allocat_ Archive]`.

**Birincil anahtar:** `Document Type`, `Document No.`, `Doc. No. Occurrence`, `Version No.`, `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Status` | Option |  | Durum (0 Etkin değil, 1 Etkin, 2 Bitti, 3 İptal edildi, 4 Yeniden atama gerekli) | 2 |
| `Document No.` | Code | 20 | Belge numarası | 3 |
| `Allocation Date` | Date |  | Atama tarihi | 4 |
| `Resource No.` | Code | 20 | Kaynak numarası | 5 |
| `Resource Group No.` | Code | 20 | Kaynak grubu numarası | 6 |
| `Service Item Line No.` | Integer |  | Servis ürünü satır numarası | 7 |
| `Allocated Hours` | Decimal |  | Ayrılan saat | 8 |
| `Starting Time` | Time |  | Başlangıç saati | 9 |
| `Finishing Time` | Time |  | Bitiş saati | 10 |
| `Description` | Text | 100 | Açıklama | 11 |
| `Reason Code` | Code | 10 | Neden kodu | 12 |
| `Service Item No.` | Code | 20 | Servis ürünü numarası | 13 |
| `Posted` | Boolean |  | Kaydedildi | 14 |
| `Service Item Serial No.` | Code | 50 | Servis ürününün seri numarası | 16 |
| `Service Started` | Boolean |  | Servis başladı | 18 |
| `Document Type` | Enum |  | Belge türü (0 Teklif, 1 Sipariş, 2 Fatura, 3 Alacak dekontu) | 19 |
| `Version No.` | Integer |  | Sürüm numarası | 5047 |
| `Doc. No. Occurrence` | Integer |  | Belge numarasının kaçıncı kullanımı | 5048 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Resource No.` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir |
| `Resource Group No.` | [`Resource Group`](12-proje-kaynak.md#resource-group) | No. ile eşleşir |
| `Service Item Line No.` | [`Service Item Line Archive`](#service-item-line-archive) | Line No. ile eşleşir; Document Type = Document Type; Document No. = Document No.; Doc. No. Occurrence = Doc. No. Occurrence; Version No. = Version No. |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Service Item No.` | [`Service Item`](#service-item) | No. ile eşleşir |

## Service Comment Line Archive

Arşivlenen servis belgelerinin yorumları

> Tablo numarası 6013. SQL adı: Business Central'da `[ŞİRKET ADI$Service Comment Line Archive$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Service Comment Line Archive]`.

**Birincil anahtar:** `Table Name`, `Table Subtype`, `No.`, `Type`, `Doc. No. Occurrence`, `Version No.`, `Table Line No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Type` | Enum |  | Tür (0 Genel, 1 Arıza, 2 Çözüm, 3 Aksesuar, 4 İç, 5 Ödünç servis ürünü) | 1 |
| `No.` | Code | 20 | Numara | 2 |
| `Table Line No.` | Integer |  | Tablodaki satır numarası | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Comment` | Text | 80 | Yorum | 6 |
| `Comment Date` | Date |  | Yorum tarihi | 7 |
| `Table Subtype` | Enum |  | Tablo alt türü | 8 |
| `Table Name` | Enum |  | Tablo adı (0 Servis sözleşmesi, 1 Servis belgesi, 2 Servis ürünü, 3 Ödünç ürün, 4 Servis sevkiyatı, 5 Servis faturası, 6 Servis alacak dekontu) | 9 |
| `Doc. No. Occurrence` | Integer |  | Belge numarasının kaçıncı kullanımı | 10 |
| `Version No.` | Integer |  | Sürüm numarası | 11 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `No.` | [`Service Contract Header`](#service-contract-header) | Contract No. ile eşleşir; Table Name = Service Contract iken |
| `No.` | [`Service Header Archive`](#service-header-archive) | No. ile eşleşir; Document Type = Table Subtype; Doc. No. Occurrence = Doc. No. Occurrence; Version No. = Version No.; Table Name = Service Header iken |

## Filed Service Contract Header

Dosyalanan (eski sürüm) servis sözleşmesi başlıkları

> Tablo numarası 5970. SQL adı: Business Central'da `[ŞİRKET ADI$Filed Service Contract Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Filed Service Contract Header]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Contract No.` | Code | 20 | Sözleşme numarası | 1 |
| `Contract Type` | Enum |  | Sözleşme türü (0 Teklif, 1 Sözleşme, 2 Şablon) | 2 |
| `Description` | Text | 100 | Açıklama | 3 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 4 |
| `Status` | Option |  | Durum (0 boş, 1 İmzalandı, 2 İptal edildi) | 5 |
| `Change Status` | Enum |  | Değişikliğe açık mı (0 Açık, 1 Kilitli) | 6 |
| `Customer No.` | Code | 20 | Müşteri numarası | 7 |
| `Name` | Text | 100 | Ad | 8 |
| `Address` | Text | 100 | Adres | 9 |
| `Address 2` | Text | 50 | Adresin devamı | 10 |
| `Post Code` | Code | 20 | Posta kodu | 11 |
| `City` | Text | 30 | İl/ilçe | 12 |
| `Contact Name` | Text | 100 | İlgili kişi adı | 13 |
| `Your Reference` | Text | 35 | Karşı tarafın referansı | 14 |
| `Salesperson Code` | Code | 20 | Satış temsilcisi kodu | 15 |
| `Bill-to Customer No.` | Code | 20 | Fatura kesilen müşteri numarası | 16 |
| `Bill-to Name` | Text | 100 | Fatura müşterisi: ad | 17 |
| `Bill-to Address` | Text | 100 | Fatura müşterisi: adres | 18 |
| `Bill-to Address 2` | Text | 50 | Fatura müşterisi: adresin devamı | 19 |
| `Bill-to Post Code` | Code | 20 | Fatura müşterisi: posta kodu | 20 |
| `Bill-to City` | Text | 30 | Fatura müşterisi: il/ilçe | 21 |
| `Ship-to Code` | Code | 10 | Sevk adresi kodu | 22 |
| `Ship-to Name` | Text | 100 | Sevk adresi: ad | 23 |
| `Ship-to Address` | Text | 100 | Sevk adresi: adres | 24 |
| `Ship-to Address 2` | Text | 50 | Sevk adresi: adresin devamı | 25 |
| `Ship-to Post Code` | Code | 20 | Sevk adresi: posta kodu | 26 |
| `Ship-to City` | Text | 30 | Sevk adresi: il/ilçe | 27 |
| `Serv. Contract Acc. Gr. Code` | Code | 10 | Servis sözleşmesi hesap grubu kodu | 28 |
| `Invoice Period` | Enum |  | Fatura dönemi (0 Ay, 1 İki ay, 2 Çeyrek, 3 Altı ay, 4 Yıl, 5 Yok) | 32 |
| `Last Invoice Date` | Date |  | Son fatura tarihi | 33 |
| `Next Invoice Date` | Date |  | Sonraki fatura tarihi | 34 |
| `Starting Date` | Date |  | Başlangıç tarihi | 35 |
| `Expiration Date` | Date |  | Bitiş veya son kullanma tarihi | 36 |
| `First Service Date` | Date |  | İlk servis tarihi | 38 |
| `Max. Labor Unit Price` | Decimal |  | En yüksek işçilik birim fiyatı | 39 |
| `Calcd. Annual Amount` | Decimal |  | Hesaplanan yıllık tutar | 40 |
| `Annual Amount` | Decimal |  | Yıllık tutar | 42 |
| `Amount per Period` | Decimal |  | Dönem tutarı | 43 |
| `Combine Invoices` | Boolean |  | Faturaları birleştir | 44 |
| `Prepaid` | Boolean |  | Peşin alındı | 45 |
| `Next Invoice Period` | Text | 30 | Sonraki fatura dönemi | 46 |
| `Service Zone Code` | Code | 10 | Servis bölgesi kodu | 47 |
| `Language Code` | Code | 10 | Dil kodu | 48 |
| `Format Region` | Text | 80 | Sayı ve tarih biçimi bölgesi | 49 |
| `Cancel Reason Code` | Code | 10 | İptal nedeni kodu | 50 |
| `Last Price Update Date` | Date |  | Son fiyat güncelleme tarihi | 51 |
| `Next Price Update Date` | Date |  | Sonraki fiyat güncelleme tarihi | 52 |
| `Last Price Update %` | Decimal |  | Son fiyat artışı (%) | 53 |
| `Response Time (Hours)` | Decimal |  | Yanıt süresi (saat) | 55 |
| `Contract Lines on Invoice` | Boolean |  | Sözleşme satırları faturada görünsün | 56 |
| `Service Period` | DateFormula |  | Servis aralığı | 59 |
| `Payment Terms Code` | Code | 10 | Ödeme koşulu kodu | 60 |
| `Invoice after Service` | Boolean |  | Servisten sonra faturala | 62 |
| `Quote Type` | Option |  | Teklif türü (0 1. metin, 1 2. metin, 2 3. metin, 3 4. metin, 4 5. metin, 5 6. metin, 6 7. metin, 7 8. metin) | 63 |
| `Allow Unbalanced Amounts` | Boolean |  | Denk olmayan tutara izin ver | 64 |
| `Contract Group Code` | Code | 10 | Sözleşme grubu kodu | 65 |
| `Service Order Type` | Code | 10 | Servis siparişi türü | 66 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 67 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 68 |
| `Accept Before` | Date |  | Son kabul tarihi | 69 |
| `Automatic Credit Memos` | Boolean |  | Alacak dekontlarını kendiliğinden oluştur | 71 |
| `Template No.` | Code | 20 | Şablon numarası | 74 |
| `Price Update Period` | DateFormula |  | Fiyat güncelleme aralığı | 75 |
| `Price Inv. Increase Code` | Code | 20 | Fiyat artışı açıklama kodu | 79 |
| `Print Increase Text` | Boolean |  | Artış metnini yazdır | 80 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 81 |
| `No. Series` | Code | 20 | Numara serisi | 82 |
| `Probability` | Decimal |  | Olasılık (%) | 83 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Filed Serv. Contract Cmt. Line | 84 |
| `Responsibility Center` | Code | 10 | Sorumluluk merkezi | 85 |
| `Phone No.` | Text | 30 | Telefon | 86 |
| `Fax No.` | Text | 30 | Faks | 87 |
| `E-Mail` | Text | 80 | E-posta | 88 |
| `Bill-to County` | Text | 30 | Fatura müşterisi: bölge/eyalet | 89 |
| `County` | Text | 30 | Bölge/eyalet | 90 |
| `Ship-to County` | Text | 30 | Sevk adresi: bölge/eyalet | 91 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 92 |
| `Bill-to Country/Region Code` | Code | 10 | Fatura müşterisi: ülke/bölge kodu | 93 |
| `Ship-to Country/Region Code` | Code | 10 | Sevk adresi: ülke/bölge kodu | 94 |
| `Name 2` | Text | 50 | Adın devamı | 95 |
| `Bill-to Name 2` | Text | 50 | Fatura müşterisi: adın devamı | 96 |
| `Ship-to Name 2` | Text | 50 | Sevk adresi: adın devamı | 97 |
| `Next Invoice Period Start` | Date |  | Sonraki fatura döneminin başı | 98 |
| `Next Invoice Period End` | Date |  | Sonraki fatura döneminin sonu | 99 |
| `Entry No.` | Integer |  | Kayıt numarası | 100 |
| `File Date` | Date |  | Dosyalama tarihi | 101 |
| `File Time` | Time |  | Dosyalama saati | 102 |
| `Filed By` | Code | 50 | Dosyalayan kullanıcı | 103 |
| `Reason for Filing` | Option |  | Dosyalama nedeni (0 boş, 1 Sözleşme imzalandı, 2 Sözleşme iptal edildi) | 104 |
| `Contract Type Relation` | Enum |  | İlişkili sözleşme türü (0 Teklif, 1 Sözleşme, 2 Şablon) | 105 |
| `Contract No. Relation` | Code | 20 | İlişkili sözleşme numarası | 106 |
| `No. of Filed Versions` | Integer |  | Dosyalanan sürüm sayısı; FlowField, SQL'de yok, kaynağı Filed Service Contract Header | 109 |
| `Restorable` | Boolean |  | Geri yüklenebilir | 110 |
| `Source Contract Exists` | Boolean |  | Kaynak sözleşme duruyor; FlowField, SQL'de yok, kaynağı Service Contract Header | 111 |
| `Last Filed DateTime` | DateTime |  | Son dosyalama zamanı; FlowField, SQL'de yok, kaynağı Filed Service Contract Header | 112 |
| `Payment Method Code` | Code | 10 | Ödeme yöntemi kodu | 204 |
| `Ship-to Phone No.` | Text | 30 | Sevk adresi: telefon | 210 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Direct Debit Mandate ID` | Code | 35 | Otomatik tahsilat talimatı numarası | 1200 |
| `Contact No.` | Code | 20 | İlgili kişi numarası | 5050 |
| `Bill-to Contact No.` | Code | 20 | Fatura kesilen ilgili kişi numarası | 5051 |
| `Bill-to Contact` | Text | 100 | Fatura müşterisi: ilgili kişi | 5052 |
| `Last Invoice Period End` | Date |  | Son fatura döneminin sonu | 5053 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir |
| `City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir |
| `Salesperson Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Code ile eşleşir |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Bill-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir |
| `Bill-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Code ile eşleşir; Customer No. = Customer No. |
| `Ship-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir |
| `Ship-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir |
| `Serv. Contract Acc. Gr. Code` | [`Service Contract Account Group`](#service-contract-account-group) | Code ile eşleşir |
| `Service Zone Code` | [`Service Zone`](#service-zone) | Code ile eşleşir |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |
| `Cancel Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Code ile eşleşir |
| `Contract Group Code` | [`Contract Group`](#contract-group) | Code ile eşleşir |
| `Service Order Type` | [`Service Order Type`](#service-order-type) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Price Inv. Increase Code` | [`Standard Text`](20-genel.md#standard-text) | Code ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Bill-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Filed By` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Contract No. Relation` | [`Service Contract Header`](#service-contract-header) | Contract No. ile eşleşir; Contract Type = Contract Type Relation |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Direct Debit Mandate ID` | [`SEPA Direct Debit Mandate`](04-banka-odeme.md#sepa-direct-debit-mandate) | ID ile eşleşir; Customer No. = Bill-to Customer No. |
| `Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Bill-to Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |

## Filed Contract Line

Dosyalanan servis sözleşmesi satırları

> Tablo numarası 5971. SQL adı: Business Central'da `[ŞİRKET ADI$Filed Contract Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Filed Contract Line]`.

**Birincil anahtar:** `Entry No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Contract Type` | Enum |  | Sözleşme türü (0 Teklif, 1 Sözleşme, 2 Şablon) | 1 |
| `Contract No.` | Code | 20 | Sözleşme numarası | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Contract Status` | Enum |  | Sözleşme durumu (0 boş, 1 İmzalandı, 2 İptal edildi) | 4 |
| `Service Item No.` | Code | 20 | Servis ürünü numarası | 5 |
| `Description` | Text | 100 | Açıklama | 6 |
| `Serial No.` | Code | 50 | Seri numarası | 7 |
| `Service Item Group Code` | Code | 10 | Servis ürünü grubu kodu | 8 |
| `Customer No.` | Code | 20 | Müşteri numarası | 9 |
| `Ship-to Code` | Code | 10 | Sevk adresi kodu | 10 |
| `Item No.` | Code | 20 | Stok numarası | 11 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 12 |
| `Response Time (Hours)` | Decimal |  | Yanıt süresi (saat) | 13 |
| `Last Planned Service Date` | Date |  | Son planlanan servis tarihi | 14 |
| `Next Planned Service Date` | Date |  | Sonraki planlanan servis tarihi | 15 |
| `Last Service Date` | Date |  | Son servis tarihi | 16 |
| `Last Preventive Maint. Date` | Date |  | Son koruyucu bakım tarihi | 17 |
| `Invoiced to Date` | Date |  | Faturalanan son tarih | 18 |
| `Credit Memo Date` | Date |  | Alacak dekontu tarihi | 19 |
| `Contract Expiration Date` | Date |  | Sözleşme bitiş tarihi | 20 |
| `Service Period` | DateFormula |  | Servis aralığı | 21 |
| `Line Value` | Decimal |  | Satır değeri | 22 |
| `Line Discount %` | Decimal |  | Satır iskontosu (%) | 23 |
| `Line Amount` | Decimal |  | Satır tutarı | 24 |
| `Variant Code` | Code | 10 | Varyant kodu | 28 |
| `Starting Date` | Date |  | Başlangıç tarihi | 29 |
| `New Line` | Boolean |  | Yeni satır | 30 |
| `Credited` | Boolean |  | Alacak dekontu düzenlendi | 31 |
| `Line Cost` | Decimal |  | Satır maliyeti | 32 |
| `Line Discount Amount` | Decimal |  | Satır iskontosu tutarı | 33 |
| `Profit` | Decimal |  | Kâr | 34 |
| `Attached to Line No.` | Integer |  | Bağlı olduğu satır numarası | 80 |
| `Entry No.` | Integer |  | Kayıt numarası | 100 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Contract No.` | [`Filed Service Contract Header`](#filed-service-contract-header) | Contract No. ile eşleşir; Contract Type = Contract Type |
| `Service Item No.` | [`Service Item`](#service-item) | No. ile eşleşir |
| `Service Item Group Code` | [`Service Item Group`](#service-item-group) | Code ile eşleşir |
| `Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Code ile eşleşir; Customer No. = Customer No. |
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No.; Item No. ≠ '' iken |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Attached to Line No.` | [`Filed Contract Line`](#filed-contract-line) | Line No. ile eşleşir; Contract Type = Contract Type; Contract No. = Contract No.; Entry No. = Entry No. |

## Filed Contract/Serv. Discount

Dosyalanan sözleşmenin servis iskontoları

> Tablo numarası 5976. SQL adı: Business Central'da `[ŞİRKET ADI$Filed Contract_Serv_ Discount$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Filed Contract_Serv_ Discount]`.

**Birincil anahtar:** `Entry No.`, `Type`, `No.`, `Starting Date`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Contract Type` | Enum |  | Sözleşme türü (0 Teklif, 1 Sözleşme, 2 Şablon) | 1 |
| `Contract No.` | Code | 20 | Sözleşme numarası | 2 |
| `Type` | Enum |  | Tür (0 Servis ürünü grubu, 1 Kaynak grubu, 2 Maliyet) | 4 |
| `No.` | Code | 20 | Numara | 5 |
| `Starting Date` | Date |  | Başlangıç tarihi | 6 |
| `Discount %` | Decimal |  | İskonto (%) | 7 |
| `Entry No.` | Integer |  | Kayıt numarası | 100 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Contract No.` | [`Filed Service Contract Header`](#filed-service-contract-header) | Contract No. ile eşleşir; Contract Type = Contract Type |
| `No.` | [`Service Item Group`](#service-item-group) | Code ile eşleşir; Type = Service Item Group iken |
| `No.` | [`Resource Group`](12-proje-kaynak.md#resource-group) | No. ile eşleşir; Type = Resource Group iken |
| `No.` | [`Service Cost`](#service-cost) | Code ile eşleşir; Type = Cost iken |

## Filed Contract Service Hour

Dosyalanan sözleşmenin servis saatleri

> Tablo numarası 5975. SQL adı: Business Central'da `[ŞİRKET ADI$Filed Contract Service Hour$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Filed Contract Service Hour]`.

**Birincil anahtar:** `Entry No.`, `Day`, `Starting Date`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Service Contract No.` | Code | 20 | Servis sözleşmesi numarası | 1 |
| `Starting Date` | Date |  | Başlangıç tarihi | 2 |
| `Day` | Option |  | Gün (0 Pazartesi, 1 Salı, 2 Çarşamba, 3 Perşembe, 4 Cuma, 5 Cumartesi, 6 Pazar) | 3 |
| `Starting Time` | Time |  | Başlangıç saati | 4 |
| `Ending Time` | Time |  | Bitiş saati | 5 |
| `Valid on Holidays` | Boolean |  | Tatilde de geçerli | 6 |
| `Service Contract Type` | Enum |  | Servis sözleşmesi türü (0 boş, 1 Teklif, 2 Sözleşme) | 7 |
| `Entry No.` | Integer |  | Kayıt numarası | 100 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Service Contract No.` | [`Filed Service Contract Header`](#filed-service-contract-header) | Contract No. ile eşleşir; Contract Type = Service Contract Type |

## Filed Serv. Contract Cmt. Line

Dosyalanan sözleşmenin yorumları

> Tablo numarası 5974. SQL adı: Business Central'da `[ŞİRKET ADI$Filed Serv_ Contract Cmt_ Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Filed Serv_ Contract Cmt_ Line]`.

**Birincil anahtar:** `Entry No.`, `Type`, `Table Line No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Type` | Enum |  | Tür (0 Genel, 1 Arıza, 2 Çözüm, 3 Aksesuar, 4 İç, 5 Ödünç servis ürünü) | 1 |
| `No.` | Code | 20 | Numara | 2 |
| `Table Line No.` | Integer |  | Tablodaki satır numarası | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Comment` | Text | 80 | Yorum | 6 |
| `Comment Date` | Date |  | Yorum tarihi | 7 |
| `Table Subtype` | Enum |  | Tablo alt türü | 8 |
| `Table Name` | Enum |  | Tablo adı (0 Servis sözleşmesi, 1 Servis belgesi, 2 Servis ürünü, 3 Ödünç ürün, 4 Servis sevkiyatı, 5 Servis faturası, 6 Servis alacak dekontu) | 9 |
| `Entry No.` | Integer |  | Kayıt numarası | 100 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `No.` | [`Filed Service Contract Header`](#filed-service-contract-header) | Contract No. ile eşleşir; Table Name = Service Contract iken |

## Fault Area/Symptom Code

Arıza bölgesi ve belirti kodları (IRIS)

> Tablo numarası 5921. SQL adı: Business Central'da `[ŞİRKET ADI$Fault Area_Symptom Code$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Fault Area_Symptom Code]`.

**Birincil anahtar:** `Type`, `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Type` | Option |  | Tür (0 boş, 1 Arıza bölgesi, 2 Belirti kodu) | 1 |
| `Code` | Code | 10 | Kod | 2 |
| `Description` | Text | 100 | Açıklama | 3 |

## Fault/Resol. Cod. Relationship

Arıza ve çözüm kodlarının birlikte görülme sıklığı

> Tablo numarası 5920. SQL adı: Business Central'da `[ŞİRKET ADI$Fault_Resol_ Cod_ Relationship$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Fault_Resol_ Cod_ Relationship]`.

**Birincil anahtar:** `Fault Code`, `Fault Area Code`, `Symptom Code`, `Resolution Code`, `Service Item Group Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Fault Code` | Code | 10 | Arıza kodu | 1 |
| `Symptom Code` | Code | 10 | Belirti kodu | 2 |
| `Fault Area Code` | Code | 10 | Arıza bölgesi kodu | 3 |
| `Resolution Code` | Code | 10 | Çözüm kodu | 4 |
| `Occurrences` | Integer |  | Kaç kez görüldü | 5 |
| `Description` | Text | 80 | Açıklama | 6 |
| `Service Item Group Code` | Code | 10 | Servis ürünü grubu kodu | 7 |
| `Created Manually` | Boolean |  | Elle oluşturuldu | 8 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Fault Code` | [`Fault Code`](#fault-code) | Code ile eşleşir; Fault Area Code = Fault Area Code; Symptom Code = Symptom Code |
| `Symptom Code` | [`Symptom Code`](#symptom-code) | Code ile eşleşir |
| `Fault Area Code` | [`Fault Area`](#fault-area) | Code ile eşleşir |
| `Resolution Code` | [`Resolution Code`](#resolution-code) | Code ile eşleşir |
| `Service Item Group Code` | [`Service Item Group`](#service-item-group) | Code ile eşleşir |

## Serv. Price Group Setup

Servis fiyat grubunun müşteri grubuna göre ayarları

> Tablo numarası 6081. SQL adı: Business Central'da `[ŞİRKET ADI$Serv_ Price Group Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Serv_ Price Group Setup]`.

**Birincil anahtar:** `Service Price Group Code`, `Fault Area Code`, `Cust. Price Group Code`, `Currency Code`, `Starting Date`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Service Price Group Code` | Code | 10 | Servis fiyat grubu kodu | 1 |
| `Fault Area Code` | Code | 10 | Arıza bölgesi kodu | 2 |
| `Cust. Price Group Code` | Code | 10 | Müşteri fiyat grubu kodu | 3 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 4 |
| `Starting Date` | Date |  | Başlangıç tarihi | 5 |
| `Serv. Price Adjmt. Gr. Code` | Code | 10 | Servis fiyat düzeltme grubu kodu | 6 |
| `Include Discounts` | Boolean |  | İskontolar dahil | 7 |
| `Adjustment Type` | Option |  | Fiyat düzeltme türü (0 Sabit, 1 En çok, 2 En az) | 8 |
| `Amount` | Decimal |  | Tutar | 9 |
| `Include VAT` | Boolean |  | KDV dahil | 10 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Service Price Group Code` | [`Service Price Group`](#service-price-group) | Code ile eşleşir |
| `Fault Area Code` | [`Fault Area`](#fault-area) | Code ile eşleşir |
| `Cust. Price Group Code` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Code ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Serv. Price Adjmt. Gr. Code` | [`Service Price Adjustment Group`](#service-price-adjustment-group) | Code ile eşleşir |

## Serv. Price Adjustment Detail

Servis fiyat düzeltmesinin kapsadığı satırlar

> Tablo numarası 6083. SQL adı: Business Central'da `[ŞİRKET ADI$Serv_ Price Adjustment Detail$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Serv_ Price Adjustment Detail]`.

**Birincil anahtar:** `Serv. Price Adjmt. Gr. Code`, `Type`, `No.`, `Work Type`, `Gen. Prod. Posting Group`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Serv. Price Adjmt. Gr. Code` | Code | 10 | Servis fiyat düzeltme grubu kodu | 1 |
| `Type` | Option |  | Tür (0 Stok, 1 Kaynak, 2 Kaynak grubu, 3 Servis maliyeti, 4 Ana hesap) | 2 |
| `No.` | Code | 20 | Numara | 3 |
| `Work Type` | Code | 10 | İş türü | 4 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 5 |
| `Description` | Text | 100 | Açıklama | 6 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Serv. Price Adjmt. Gr. Code` | [`Service Price Adjustment Group`](#service-price-adjustment-group) | Code ile eşleşir |
| `No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Type = Item iken |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir; Type = Resource iken |
| `No.` | [`Resource Group`](12-proje-kaynak.md#resource-group) | No. ile eşleşir; Type = Resource Group iken |
| `No.` | [`Service Cost`](#service-cost) | Code ile eşleşir; Type = Service Cost iken |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Type = G/L Account iken |
| `Work Type` | [`Work Type`](12-proje-kaynak.md#work-type) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |

## Service Line Price Adjmt.

Servis satırına uygulanacak fiyat düzeltmesi

> Tablo numarası 6084. SQL adı: Business Central'da `[ŞİRKET ADI$Service Line Price Adjmt_$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Service Line Price Adjmt_]`.

**Birincil anahtar:** `Document Type`, `Document No.`, `Service Item Line No.`, `Service Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document Type` | Enum |  | Belge türü (0 Teklif, 1 Sipariş, 2 Fatura, 3 Alacak dekontu) | 1 |
| `Document No.` | Code | 20 | Belge numarası | 2 |
| `Service Line No.` | Integer |  | Servis satırı numarası | 3 |
| `Service Item Line No.` | Integer |  | Servis ürünü satır numarası | 4 |
| `Service Item No.` | Code | 20 | Servis ürünü numarası | 5 |
| `Serv. Price Adjmt. Gr. Code` | Code | 10 | Servis fiyat düzeltme grubu kodu | 6 |
| `Type` | Enum |  | Tür (0 boş, 1 Stok, 2 Kaynak, 3 Maliyet, 4 Ana hesap) | 7 |
| `No.` | Code | 20 | Numara | 8 |
| `Description` | Text | 100 | Açıklama | 9 |
| `Quantity` | Decimal |  | Miktar | 10 |
| `Amount` | Decimal |  | Tutar | 14 |
| `New Amount` | Decimal |  | Yeni tutar | 15 |
| `Unit Price` | Decimal |  | Birim satış fiyatı | 16 |
| `New Unit Price` | Decimal |  | Yeni birim satış fiyatı | 17 |
| `Unit Cost` | Decimal |  | Birim maliyet | 18 |
| `Discount %` | Decimal |  | İskonto (%) | 19 |
| `Discount Amount` | Decimal |  | İskonto tutarı | 20 |
| `Amount incl. VAT` | Decimal |  | KDV dahil tutar | 21 |
| `New Amount incl. VAT` | Decimal |  | Yeni KDV dahil tutar | 22 |
| `Weight` | Decimal |  | Ağırlık | 24 |
| `Adjustment Type` | Option |  | Fiyat düzeltme türü (0 Sabit, 1 En çok, 2 En az) | 25 |
| `Service Price Group Code` | Code | 10 | Servis fiyat grubu kodu | 26 |
| `Manually Adjusted` | Boolean |  | Elle değiştirildi | 27 |
| `Vat %` | Decimal |  | KDV oranı (%) | 28 |
| `New Amount Excl. VAT` | Decimal |  | Yeni KDV hariç tutar | 29 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Service Item No.` | [`Service Item`](#service-item) | No. ile eşleşir |
| `Serv. Price Adjmt. Gr. Code` | [`Service Price Adjustment Group`](#service-price-adjustment-group) | Code ile eşleşir |
| `No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Type = Item iken |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir; Type = Resource iken |
| `No.` | [`Service Cost`](#service-cost) | Code ile eşleşir; Type = Cost iken |
| `Service Price Group Code` | [`Service Price Group`](#service-price-group) | Code ile eşleşir |

## Service Document Register

Sözleşme ve siparişten oluşan servis belgeleri

> Tablo numarası 5936. SQL adı: Business Central'da `[ŞİRKET ADI$Service Document Register$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Service Document Register]`.

**Birincil anahtar:** `Source Document Type`, `Source Document No.`, `Destination Document Type`, `Destination Document No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Source Document Type` | Enum |  | Kaynak belge türü (0 Sipariş, 1 Sözleşme) | 1 |
| `Source Document No.` | Code | 20 | Kaynak belge numarası | 2 |
| `Destination Document Type` | Enum |  | Oluşan belgenin türü (0 Fatura, 1 Alacak dekontu, 2 Kaydedilmiş fatura, 3 Kaydedilmiş alacak dekontu) | 3 |
| `Destination Document No.` | Code | 20 | Oluşan belgenin numarası | 4 |
| `Invoice Period` | Enum |  | Fatura dönemi (0 Ay, 1 İki ay, 2 Çeyrek, 3 Altı ay, 4 Yıl, 5 Yok) | 32 |
| `Last Invoice Date` | Date |  | Son fatura tarihi | 33 |
| `Next Invoice Date` | Date |  | Sonraki fatura tarihi | 34 |
| `Next Invoice Period Start` | Date |  | Sonraki fatura döneminin başı | 98 |
| `Next Invoice Period End` | Date |  | Sonraki fatura döneminin sonu | 99 |

## Service Status Priority Setup

Servis siparişi durumlarının önceliği

> Tablo numarası 5928. SQL adı: Business Central'da `[ŞİRKET ADI$Service Status Priority Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Service Status Priority Setup]`.

**Birincil anahtar:** `Service Order Status`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Service Order Status` | Enum |  | Servis siparişi durumu (0 Bekliyor, 1 İşlemde, 2 Bitti, 3 Beklemede) | 1 |
| `Priority` | Option |  | Öncelik (0 Yüksek, 1 Orta-yüksek, 2 Orta-düşük, 3 Düşük) | 2 |

## Standard Service Code

Tekrar kullanılan servis satırı kümeleri

> Tablo numarası 5996. SQL adı: Business Central'da `[ŞİRKET ADI$Standard Service Code$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Standard Service Code]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 3 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |

## Standard Service Line

Tekrar kullanılan servis satırları

> Tablo numarası 5997. SQL adı: Business Central'da `[ŞİRKET ADI$Standard Service Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Standard Service Line]`.

**Birincil anahtar:** `Standard Service Code`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Standard Service Code` | Code | 10 | Standart servis kodu | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Type` | Enum |  | Tür (0 boş, 1 Stok, 2 Kaynak, 3 Maliyet, 4 Ana hesap) | 3 |
| `No.` | Code | 20 | Numara | 4 |
| `Description` | Text | 100 | Açıklama | 5 |
| `Quantity` | Decimal |  | Miktar | 6 |
| `Amount Excl. VAT` | Decimal |  | KDV hariç tutar | 7 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 8 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 9 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 10 |
| `Variant Code` | Code | 10 | Varyant kodu | 11 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Standard Service Code` | [`Standard Service Code`](#standard-service-code) | Code ile eşleşir |
| `No.` | [`Standard Text`](20-genel.md#standard-text) | Code ile eşleşir; Type = boş iken |
| `No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Type = Item iken |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir; Type = Resource iken |
| `No.` | [`Service Cost`](#service-cost) | Code ile eşleşir; Type = Cost iken |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Type = G/L Account iken |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Unit of Measure Code` | [`Resource Unit of Measure`](12-proje-kaynak.md#resource-unit-of-measure) | Code ile eşleşir; Resource No. = No.; Type = Resource iken |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |

## Standard Service Item Gr. Code

Servis ürünü grubuna bağlı standart servis kümeleri

> Tablo numarası 5998. SQL adı: Business Central'da `[ŞİRKET ADI$Standard Service Item Gr_ Code$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Standard Service Item Gr_ Code]`.

**Birincil anahtar:** `Service Item Group Code`, `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Service Item Group Code` | Code | 10 | Servis ürünü grubu kodu | 1 |
| `Code` | Code | 10 | Kod | 2 |
| `Description` | Text | 100 | Açıklama; FlowField, SQL'de yok, kaynağı Standard Service Code | 3 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Service Item Group Code` | [`Service Item Group`](#service-item-group) | Code ile eşleşir |
| `Code` | [`Standard Service Code`](#standard-service-code) | Code ile eşleşir |

## Service Email Queue

Müşteriye gönderilecek servis bildirimleri

> Tablo numarası 5935. SQL adı: Business Central'da `[ŞİRKET ADI$Service Email Queue$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Service Email Queue]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `To Address` | Text | 80 | Alıcı adresi | 2 |
| `Copy-to Address` | Text | 80 | Bilgi (CC) adresi | 3 |
| `Subject Line` | Text | 250 | Konu satırı | 4 |
| `Body Line` | Text | 250 | Gövde satırı | 5 |
| `Attachment Filename` | Text | 80 | Ek dosyasının adı | 6 |
| `Sending Date` | Date |  | Gönderme tarihi | 7 |
| `Sending Time` | Time |  | Gönderme saati | 8 |
| `Status` | Option |  | Durum (0 boş, 1 İşlendi, 2 Hata) | 9 |
| `Document Type` | Option |  | Belge türü (0 boş, 1 Servis siparişi) | 10 |
| `Document No.` | Code | 20 | Belge numarası | 11 |

## Resource Location

Kaynakların bulunduğu lokasyonlar

> Tablo numarası 5952. SQL adı: Business Central'da `[ŞİRKET ADI$Resource Location$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Resource Location]`.

**Birincil anahtar:** `Location Code`, `Resource No.`, `Starting Date`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 1 |
| `Location Name` | Text | 100 | Lokasyon adı; FlowField, SQL'de yok, kaynağı Location | 2 |
| `Resource No.` | Code | 20 | Kaynak numarası | 3 |
| `Resource Name` | Text | 100 | Kaynak adı; FlowField, SQL'de yok, kaynağı Resource | 4 |
| `Starting Date` | Date |  | Başlangıç tarihi | 5 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Resource No.` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir |

## Resource Service Zone

Kaynakların servis bölgeleri

> Tablo numarası 5958. SQL adı: Business Central'da `[ŞİRKET ADI$Resource Service Zone$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Resource Service Zone]`.

**Birincil anahtar:** `Resource No.`, `Service Zone Code`, `Starting Date`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Resource No.` | Code | 20 | Kaynak numarası | 1 |
| `Service Zone Code` | Code | 10 | Servis bölgesi kodu | 2 |
| `Starting Date` | Date |  | Başlangıç tarihi | 3 |
| `Description` | Text | 100 | Açıklama | 4 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Resource No.` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir |
| `Service Zone Code` | [`Service Zone`](#service-zone) | Code ile eşleşir |

## Work-Hour Template

Haftalık çalışma saati şablonları

> Tablo numarası 5954. SQL adı: Business Central'da `[ŞİRKET ADI$Work-Hour Template$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Work-Hour Template]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Monday` | Decimal |  | Pazartesi çalışma saati | 3 |
| `Tuesday` | Decimal |  | Salı çalışma saati | 4 |
| `Wednesday` | Decimal |  | Çarşamba çalışma saati | 5 |
| `Thursday` | Decimal |  | Perşembe çalışma saati | 6 |
| `Friday` | Decimal |  | Cuma çalışma saati | 7 |
| `Saturday` | Decimal |  | Cumartesi çalışma saati | 8 |
| `Sunday` | Decimal |  | Pazar çalışma saati | 9 |
| `Total per Week` | Decimal |  | Haftalık toplam saat | 10 |

## Troubleshooting Setup

Stok ve servis ürününe bağlı sorun giderme rehberleri

> Tablo numarası 5945. SQL adı: Business Central'da `[ŞİRKET ADI$Troubleshooting Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Troubleshooting Setup]`.

**Birincil anahtar:** `Type`, `No.`, `Troubleshooting No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Type` | Enum |  | Tür (0 Servis ürünü grubu, 1 Stok, 2 Servis ürünü) | 1 |
| `No.` | Code | 20 | Numara | 2 |
| `Troubleshooting No.` | Code | 20 | Sorun giderme numarası | 3 |
| `Troubleshooting Description` | Text | 100 | Sorun giderme açıklaması; FlowField, SQL'de yok, kaynağı Troubleshooting Header | 4 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `No.` | [`Service Item Group`](#service-item-group) | Code ile eşleşir; Type = Service Item Group iken |
| `No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Type = Item iken |
| `No.` | [`Service Item`](#service-item) | No. ile eşleşir; Type = Service Item iken |
| `Troubleshooting No.` | [`Troubleshooting Header`](#troubleshooting-header) | No. ile eşleşir |
