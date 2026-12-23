# Satış Modülü

[← Ana sayfa](../README.md) · 22 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`Sales Header`](#sales-header) | Açık satış belgesi başlıkları: teklif, sipariş, fatura, iade, alacak dekontu | 196 |
| [`Sales Line`](#sales-line) | Açık satış belgesi satırları | 218 |
| [`Sales Shipment Header`](#sales-shipment-header) | Kaydedilmiş satış sevkiyatı (irsaliye) başlıkları | 110 |
| [`Sales Shipment Line`](#sales-shipment-line) | Kaydedilmiş satış sevkiyatı (irsaliye) satırları | 111 |
| [`Sales Invoice Header`](#sales-invoice-header) | Kaydedilmiş satış faturası başlıkları | 146 |
| [`Sales Invoice Line`](#sales-invoice-line) | Kaydedilmiş satış faturası satırları | 121 |
| [`Sales Cr.Memo Header`](#sales-crmemo-header) | Kaydedilmiş satış alacak dekontu (iade faturası) başlıkları | 133 |
| [`Sales Cr.Memo Line`](#sales-crmemo-line) | Kaydedilmiş satış alacak dekontu (iade faturası) satırları | 113 |
| [`Return Receipt Header`](#return-receipt-header) | Kaydedilmiş müşteri iade girişi başlıkları | 102 |
| [`Return Receipt Line`](#return-receipt-line) | Kaydedilmiş müşteri iade girişi satırları | 94 |
| [`Sales Header Archive`](#sales-header-archive) | Arşivlenen satış belgesi sürümlerinin başlıkları | 170 |
| [`Sales Line Archive`](#sales-line-archive) | Arşivlenen satış belgesi sürümlerinin satırları | 174 |
| [`Sales Comment Line`](#sales-comment-line) | Satış belgelerinin yorumları | 7 |
| [`Item Charge Assignment (Sales)`](#item-charge-assignment-sales) | Satışta ek maliyetlerin satırlara dağıtımı | 17 |
| [`Standard Sales Code`](#standard-sales-code) | Tekrar kullanılan satış satırı kümeleri | 3 |
| [`Standard Sales Line`](#standard-sales-line) | Tekrar kullanılan satış satırları | 12 |
| [`Standard Customer Sales Code`](#standard-customer-sales-code) | Müşterilere bağlanan standart satış kümeleri | 14 |
| [`Sales Prepayment %`](#sales-prepayment-) | Satışta ön ödeme oranları | 6 |
| [`Sales & Receivables Setup`](#sales--receivables-setup) | Satış ve alacak kurulumu (tek satır) | 94 |
| [`Cancelled Document`](#cancelled-document) | İptal edilen belge ile iptal eden belgenin bağı | 3 |
| [`Sales Comment Line Archive`](#sales-comment-line-archive) | Arşivlenen satış belgelerinin yorumları | 9 |
| [`Returns-Related Document`](#returns-related-document) | İade işleminde birlikte oluşturulan belgeler | 3 |

## Sales Header

Açık satış belgesi başlıkları: teklif, sipariş, fatura, iade, alacak dekontu

> Tablo numarası 36. SQL adı: Business Central'da `[ŞİRKET ADI$Sales Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Sales Header]`.

> Yalnızca açık belgeler buradadır. Belge tamamen kaydedilince satır silinir; fatura `Sales Invoice Header`, sevkiyat `Sales Shipment Header` tablosuna geçer.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: E-Document Core `$e1d97edc-c239-46b4-8d84-6368bdf67c8b`; Shopify Connector `$ec255f57-31d0-4ca2-b751-f2fa7c745abb`; Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`; Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`; E-Document Connector - Avalara `$f35c56a6-7c5f-4dbe-89c4-fef5145d00f4`.

**Birincil anahtar:** `Document Type`, `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document Type` | Enum |  | Belge türü (0 Teklif, 1 Sipariş, 2 Fatura, 3 Alacak dekontu, 4 Çerçeve sipariş, 5 İade siparişi) | 1 |
| `Sell-to Customer No.` | Code | 20 | Siparişi veren müşteri numarası | 2 |
| `No.` | Code | 20 | Belge numarası | 3 |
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
| `Shipment Date` | Date |  | Sevk tarihi | 21 |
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
| `Order Class` | Code | 10 | Sipariş sınıfı | 45 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Sales Comment Line | 46 |
| `No. Printed` | Integer |  | Yazdırılma sayısı | 47 |
| `On Hold` | Code | 3 | Beklemede işareti | 51 |
| `Applies-to Doc. Type` | Enum |  | Kapatılacak belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 52 |
| `Applies-to Doc. No.` | Code | 20 | Kapatılacak belge numarası | 53 |
| `Bal. Account No.` | Code | 20 | Karşı hesap numarası | 55 |
| `Recalculate Invoice Disc.` | Boolean |  | Fatura iskontosu yeniden hesaplanmalı; FlowField, SQL'de yok, kaynağı Sales Line | 56 |
| `Ship` | Boolean |  | Sevk edilecek (kayıt seçeneği) | 57 |
| `Invoice` | Boolean |  | Faturalanacak (kayıt seçeneği) | 58 |
| `Print Posted Documents` | Boolean |  | Kaydedilen belgeleri yazdır | 59 |
| `Amount` | Decimal |  | Tutar; FlowField, SQL'de yok, kaynağı Sales Line | 60 |
| `Amount Including VAT` | Decimal |  | KDV dahil tutar; FlowField, SQL'de yok, kaynağı Sales Line | 61 |
| `Shipping No.` | Code | 20 | Oluşacak sevkiyat numarası | 62 |
| `Posting No.` | Code | 20 | Oluşacak kayıtlı belge numarası | 63 |
| `Last Shipping No.` | Code | 20 | Son sevkiyat numarası | 64 |
| `Last Posting No.` | Code | 20 | Son kayıtlı belge numarası | 65 |
| `Prepayment No.` | Code | 20 | Ön ödeme faturası numarası | 66 |
| `Last Prepayment No.` | Code | 20 | Son ön ödeme faturası numarası | 67 |
| `Prepmt. Cr. Memo No.` | Code | 20 | Ön ödeme alacak dekontu numarası | 68 |
| `Last Prepmt. Cr. Memo No.` | Code | 20 | Son ön ödeme alacak dekontu numarası | 69 |
| `VAT Registration No.` | Text | 20 | Vergi kimlik numarası (KDV sicil no) | 70 |
| `Combine Shipments` | Boolean |  | Sevkiyatlar tek faturada birleştirilsin | 71 |
| `Registration Number` | Text | 50 | Sicil numarası | 72 |
| `Reason Code` | Code | 10 | Neden kodu | 73 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 74 |
| `EU 3-Party Trade` | Boolean |  | AB üçlü ticareti | 75 |
| `Transaction Type` | Code | 10 | İşlem türü (Intrastat) | 76 |
| `Transport Method` | Code | 10 | Taşıma yöntemi (Intrastat) | 77 |
| `VAT Country/Region Code` | Code | 10 | KDV ülke/bölge kodu | 78 |
| `Sell-to Customer Name` | Text | 100 | Sipariş müşterisi: müşteri adı | 79 |
| `Sell-to Customer Name 2` | Text | 50 | Sipariş müşterisi: müşteri adının devamı | 80 |
| `Sell-to Address` | Text | 100 | Sipariş müşterisi: adres | 81 |
| `Sell-to Address 2` | Text | 50 | Sipariş müşterisi: adresin devamı | 82 |
| `Sell-to City` | Text | 30 | Sipariş müşterisi: il/ilçe | 83 |
| `Sell-to Contact` | Text | 100 | Sipariş müşterisi: ilgili kişi | 84 |
| `Bill-to Post Code` | Code | 20 | Fatura müşterisi: posta kodu | 85 |
| `Bill-to County` | Text | 30 | Fatura müşterisi: bölge/eyalet | 86 |
| `Bill-to Country/Region Code` | Code | 10 | Fatura müşterisi: ülke/bölge kodu | 87 |
| `Sell-to Post Code` | Code | 20 | Sipariş müşterisi: posta kodu | 88 |
| `Sell-to County` | Text | 30 | Sipariş müşterisi: bölge/eyalet | 89 |
| `Sell-to Country/Region Code` | Code | 10 | Sipariş müşterisi: ülke/bölge kodu | 90 |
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
| `Package Tracking No.` | Text | 50 | Kargo takip numarası | 106 |
| `No. Series` | Code | 20 | Numara serisi | 107 |
| `Posting No. Series` | Code | 20 | Kayıt numara serisi | 108 |
| `Shipping No. Series` | Code | 20 | Sevkiyat numara serisi | 109 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 114 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi | 115 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 116 |
| `Reserve` | Enum |  | Rezervasyon ayarı (0 Hiçbir zaman, 1 İsteğe bağlı, 2 Her zaman) | 117 |
| `Applies-to ID` | Code | 50 | Kapama işareti (aynı değeri taşıyan kayıtlar birlikte kapatılır) | 118 |
| `VAT Base Discount %` | Decimal |  | KDV matrahı iskontosu (%) | 119 |
| `Status` | Enum |  | Durum (0 Açık, 1 Serbest bırakıldı, 2 Onay bekliyor, 3 Ön ödeme bekliyor) | 120 |
| `Invoice Discount Calculation` | Option |  | Fatura iskontosu hesaplama türü (0 Yok, 1 Yüzde, 2 Tutar) | 121 |
| `Invoice Discount Value` | Decimal |  | Fatura iskontosu değeri | 122 |
| `Send IC Document` | Boolean |  | Şirketler arası belge gönder | 123 |
| `IC Status` | Enum |  | Şirketler arası durum (0 Yeni, 1 Bekliyor, 2 Gönderildi) | 124 |
| `Sell-to IC Partner Code` | Code | 20 | Sipariş müşterisi: şirketler arası ortak kodu | 125 |
| `Bill-to IC Partner Code` | Code | 20 | Fatura müşterisi: şirketler arası ortak kodu | 126 |
| `IC Reference Document No.` | Code | 20 | Şirketler arası referans belge numarası | 127 |
| `IC Direction` | Enum |  | Şirketler arası yön (0 Giden, 1 Gelen) | 129 |
| `Prepayment %` | Decimal |  | Ön ödeme (avans) oranı (%) | 130 |
| `Prepayment No. Series` | Code | 20 | Ön ödeme numara serisi | 131 |
| `Compress Prepayment` | Boolean |  | Ön ödeme satırlarını birleştir | 132 |
| `Prepayment Due Date` | Date |  | Ön ödeme vade tarihi | 133 |
| `Prepmt. Cr. Memo No. Series` | Code | 20 | Ön ödeme alacak dekontu numara serisi | 134 |
| `Prepmt. Posting Description` | Text | 100 | Ön ödeme kayıt açıklaması | 135 |
| `Prepmt. Pmt. Discount Date` | Date |  | Ön ödeme peşin iskontosu tarihi | 138 |
| `Prepmt. Payment Terms Code` | Code | 10 | Ön ödemenin ödeme koşulu kodu | 139 |
| `Prepmt. Payment Discount %` | Decimal |  | Ön ödeme peşin iskontosu (%) | 140 |
| `Quote No.` | Code | 20 | Teklif numarası | 151 |
| `Quote Valid Until Date` | Date |  | Teklifin son geçerlilik tarihi | 152 |
| `Quote Sent to Customer` | DateTime |  | Teklifin müşteriye gönderildiği zaman | 153 |
| `Quote Accepted` | Boolean |  | Teklif kabul edildi | 154 |
| `Quote Accepted Date` | Date |  | Teklifin kabul tarihi | 155 |
| `Job Queue Status` | Enum |  | İş kuyruğu durumu (0 boş, 1 Kayıt için sırada, 2 Hata, 3 Kayıt) | 160 |
| `Job Queue Entry ID` | Guid |  | İş kuyruğu kaydı | 161 |
| `Company Bank Account Code` | Code | 20 | Şirketin banka hesabı kodu | 163 |
| `Incoming Document Entry No.` | Integer |  | Gelen belge kayıt numarası | 165 |
| `Alt. VAT Registration No.` | Boolean |  | Alternatif vergi numarası kullanılıyor | 166 |
| `Alt. Gen. Bus Posting Group` | Boolean |  | Alternatif genel iş muhasebe grubu kullanılıyor | 167 |
| `Alt. VAT Bus Posting Group` | Boolean |  | Alternatif KDV iş muhasebe grubu kullanılıyor | 168 |
| `IsTest` | Boolean |  | Deneme belgesi | 170 |
| `Sell-to Phone No.` | Text | 30 | Sipariş müşterisi: telefon | 171 |
| `Sell-to E-Mail` | Text | 80 | Sipariş müşterisi: e-posta | 172 |
| `Journal Templ. Name` | Code | 10 | Günlük şablonu adı | 178 |
| `VAT Reporting Date` | Date |  | KDV raporlama tarihi | 179 |
| `Rcvd.-from Count./Region Code` | Code | 10 | Teslim alınan ülke/bölge kodu | 181 |
| `Last Email Sent Time` | DateTime |  | Son e-posta gönderim zamanı; FlowField, SQL'de yok, kaynağı Email Related Record | 185 |
| `Last Email Sent Message Id` | Guid |  | Son e-postanın mesaj numarası; FlowField, SQL'de yok, kaynağı Email Related Record | 186 |
| `Work Description` | Blob |  | İş açıklaması | 200 |
| `Ship-to Phone No.` | Text | 30 | Sevk adresi: telefon | 210 |
| `Amt. Ship. Not Inv. (LCY)` | Decimal |  | Sevk edilip faturalanmayan tutar, yerel para biriminde; FlowField, SQL'de yok, kaynağı Sales Line | 300 |
| `Amt. Ship. Not Inv. (LCY) Base` | Decimal |  | Sevk edilip faturalanmayan tutar, yerel para biriminde (KDV hariç); FlowField, SQL'de yok, kaynağı Sales Line | 301 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Payment Service Set ID` | Integer |  | Ödeme hizmeti kümesi numarası | 600 |
| `Coupled to Dataverse` | Boolean |  | Dataverse ile eşlendi; FlowField, SQL'de yok, kaynağı CRM Integration Record | 721 |
| `Direct Debit Mandate ID` | Code | 35 | Otomatik tahsilat talimatı numarası | 1200 |
| `Invoice Discount Amount` | Decimal |  | Fatura iskontosu tutarı; FlowField, SQL'de yok, kaynağı Sales Line | 1305 |
| `No. of Archived Versions` | Integer |  | Arşivlenen sürüm sayısı; FlowField, SQL'de yok, kaynağı Sales Header Archive | 5043 |
| `Doc. No. Occurrence` | Integer |  | Belge numarasının kaçıncı kullanımı | 5048 |
| `Campaign No.` | Code | 20 | Kampanya numarası | 5050 |
| `Sell-to Contact No.` | Code | 20 | Siparişi veren ilgili kişi numarası | 5052 |
| `Bill-to Contact No.` | Code | 20 | Fatura kesilen ilgili kişi numarası | 5053 |
| `Opportunity No.` | Code | 20 | Fırsat numarası | 5055 |
| `Sell-to Customer Templ. Code` | Code | 20 | Sipariş müşterisi: müşteri şablonu kodu | 5056 |
| `Bill-to Customer Templ. Code` | Code | 20 | Fatura müşterisi: müşteri şablonu kodu | 5057 |
| `Responsibility Center` | Code | 10 | Sorumluluk merkezi | 5700 |
| `Shipping Advice` | Enum |  | Sevk şekli (0 Kısmi, 1 Tam) | 5750 |
| `Shipped Not Invoiced` | Boolean |  | Sevk edilip faturalanmayan satır var; FlowField, SQL'de yok, kaynağı Sales Line | 5751 |
| `Completely Shipped` | Boolean |  | Tamamı sevk edildi; FlowField, SQL'de yok, kaynağı Sales Line | 5752 |
| `Posting from Whse. Ref.` | Integer |  | Kayıt depodan yapılıyor | 5753 |
| `Location Filter` | Code | 10 | Lokasyon süzgeci; FlowFilter, SQL'de yok | 5754 |
| `Shipped` | Boolean |  | Sevk edildi; FlowField, SQL'de yok, kaynağı Sales Line | 5755 |
| `Last Shipment Date` | Date |  | Son sevk tarihi; FlowField, SQL'de yok, kaynağı Sales Shipment Header | 5756 |
| `Requested Delivery Date` | Date |  | İstenen teslim tarihi | 5790 |
| `Promised Delivery Date` | Date |  | Söz verilen teslim tarihi | 5791 |
| `Shipping Time` | DateFormula |  | Nakliye süresi | 5792 |
| `Outbound Whse. Handling Time` | DateFormula |  | Depo çıkış hazırlık süresi | 5793 |
| `Shipping Agent Service Code` | Code | 10 | Nakliyeci hizmet kodu | 5794 |
| `Late Order Shipping` | Boolean |  | Geciken sevkiyat var; FlowField, SQL'de yok, kaynağı Sales Line | 5795 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 5796 |
| `Receive` | Boolean |  | Teslim alınacak (kayıt seçeneği) | 5800 |
| `Return Receipt No.` | Code | 20 | İade girişi numarası | 5801 |
| `Return Receipt No. Series` | Code | 20 | İade girişi numara serisi | 5802 |
| `Last Return Receipt No.` | Code | 20 | Son iade girişi numarası | 5803 |
| `Price Calculation Method` | Enum |  | Fiyat hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7000 |
| `Allow Line Disc.` | Boolean |  | Satır iskontosuna izin ver | 7001 |
| `Get Shipment Used` | Boolean |  | Sevkiyat satırı getirme kullanıldı | 7200 |
| `Assigned User ID` | Code | 50 | Atanan kullanıcı | 9000 |
| `E-Document Link` | Guid |  | Bağlı e-belgenin SystemId değeri; E-Document Core eklentisi | 6102 |
| `Shpfy Order Id` | BigInteger |  | Shopify sipariş kimliği; Shopify Connector eklentisi | 30100 |
| `Shpfy Order No.` | Code | 50 | Shopify sipariş numarası; Shopify Connector eklentisi | 30101 |
| `Shpfy Refund Id` | BigInteger |  | Shopify geri ödeme kimliği; Shopify Connector eklentisi | 30103 |
| `Recurring Billing` | Boolean |  | Abonelik faturalamasından oluştu; Subscription Billing eklentisi | 8051 |
| `Sub. Contract Detail Overview` | Enum |  | Faturaya eklenen sözleşme dökümü (0 Yok, 1 Fiyatsız, 2 Tam); Subscription Billing eklentisi | 8052 |
| `Auto Contract Billing` | Boolean |  | Sözleşmeleri otomatik faturalama yetkisi; Subscription Billing eklentisi | 8053 |
| `Sustainability Lines Exist` | Boolean |  | Sürdürülebilirlik satırı var; FlowField, SQL'de yok, kaynağı Sales Line; Sustainability eklentisi | 6210 |
| `Total CO2e` | Decimal |  | Toplam CO2 eşdeğeri; FlowField, SQL'de yok, kaynağı Sales Line; Sustainability eklentisi | 6211 |
| `Posted Total CO2e` | Decimal |  | Kaydedilmiş toplam CO2 eşdeğeri; FlowField, SQL'de yok, kaynağı Sales Line; Sustainability eklentisi | 6212 |
| `Total EPR Fee` | Decimal |  | Toplam üretici sorumluluğu ücreti; FlowField, SQL'de yok, kaynağı Sales Line; Sustainability eklentisi | 6213 |
| `Posted Total EPR Fee` | Decimal |  | Kaydedilmiş toplam üretici sorumluluğu ücreti; FlowField, SQL'de yok, kaynağı Sales Line; Sustainability eklentisi | 6214 |
| `Applicable For Serv. Decl.` | Boolean |  | Hizmet beyanına girer; Service Declaration eklentisi | 5010 |
| `Avalara Doc. ID` | Text | 50 | Avalara belge kimliği; E-Document Connector - Avalara eklentisi | 6370 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Bill-to Name` | [`Customer`](02-musteri.md#customer) | Name ile eşleşir |
| `Bill-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Bill-to Country/Region Code = '' iken |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Code ile eşleşir; Customer No. = Sell-to Customer No. |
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
| `Last Shipping No.` | [`Sales Shipment Header`](#sales-shipment-header) | No. ile eşleşir |
| `Last Posting No.` | [`Sales Invoice Header`](#sales-invoice-header) | No. ile eşleşir |
| `Last Prepayment No.` | [`Sales Invoice Header`](#sales-invoice-header) | No. ile eşleşir |
| `Last Prepmt. Cr. Memo No.` | [`Sales Cr.Memo Header`](#sales-crmemo-header) | No. ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Code ile eşleşir |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Code ile eşleşir |
| `VAT Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Sell-to Customer Name` | [`Customer`](02-musteri.md#customer) | Name ile eşleşir |
| `Sell-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Sell-to Country/Region Code = '' iken |
| `Bill-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir |
| `Bill-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Sell-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir; Sell-to Country/Region Code = '' iken |
| `Sell-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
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
| `Sell-to IC Partner Code` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Code ile eşleşir |
| `Bill-to IC Partner Code` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Code ile eşleşir |
| `Prepayment No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Prepmt. Cr. Memo No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Prepmt. Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Code ile eşleşir |
| `Company Bank Account Code` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Currency Code = Currency Code |
| `Incoming Document Entry No.` | [`Incoming Document`](21-sistem.md#incoming-document) | Entry No. ile eşleşir |
| `Journal Templ. Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Name ile eşleşir |
| `Rcvd.-from Count./Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Direct Debit Mandate ID` | [`SEPA Direct Debit Mandate`](04-banka-odeme.md#sepa-direct-debit-mandate) | ID ile eşleşir; Customer No. = Bill-to Customer No. |
| `Campaign No.` | [`Campaign`](16-crm.md#campaign) | No. ile eşleşir |
| `Sell-to Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Bill-to Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Opportunity No.` | [`Opportunity`](16-crm.md#opportunity) | No. ile eşleşir; Contact No. = Sell-to Contact No.; Document Type ≠ Order iken |
| `Sell-to Customer Templ. Code` | [`Customer Templ.`](02-musteri.md#customer-templ) | Code ile eşleşir |
| `Bill-to Customer Templ. Code` | [`Customer Templ.`](02-musteri.md#customer-templ) | Code ile eşleşir |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Code ile eşleşir; Shipping Agent Code = Shipping Agent Code |
| `Return Receipt No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Last Return Receipt No.` | [`Return Receipt Header`](#return-receipt-header) | No. ile eşleşir |
| `Assigned User ID` | [`User Setup`](21-sistem.md#user-setup) | User ID ile eşleşir |
| `Avalara Doc. ID` | [`E-Document`](22-e-belge.md#e-document) | Avalara Document Id ile eşleşir |

## Sales Line

Açık satış belgesi satırları

> Tablo numarası 37. SQL adı: Business Central'da `[ŞİRKET ADI$Sales Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Sales Line]`.

> Açık miktar `Outstanding Quantity` alanındadır. `Quantity` sipariş edilen toplam miktardır.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Shopify Connector `$ec255f57-31d0-4ca2-b751-f2fa7c745abb`; Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`; Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Expense Agent `$66efe10c-8033-403b-a86d-77c0887178ba`; Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`; Automatic Account Codes `$639580c8-7356-11ed-a1eb-0242ac120002`.

**Birincil anahtar:** `Document Type`, `Document No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document Type` | Enum |  | Belge türü (0 Teklif, 1 Sipariş, 2 Fatura, 3 Alacak dekontu, 4 Çerçeve sipariş, 5 İade siparişi) | 1 |
| `Sell-to Customer No.` | Code | 20 | Siparişi veren müşteri numarası | 2 |
| `Document No.` | Code | 20 | Belge numarası | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Type` | Enum |  | Tür (0 boş, 1 Ana hesap, 2 Stok, 3 Kaynak, 4 Duran varlık, 5 Ek maliyet, 10 Dağıtım hesabı, 8000 Abonelik) | 5 |
| `No.` | Code | 20 | Stok, hesap veya kaynak numarası (Type alanına göre) | 6 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 7 |
| `Posting Group` | Code | 20 | Muhasebe grubu | 8 |
| `Shipment Date` | Date |  | Sevk tarihi | 10 |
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
| `Work Type Code` | Code | 10 | İş türü kodu | 52 |
| `Recalculate Invoice Disc.` | Boolean |  | Fatura iskontosu yeniden hesaplanmalı | 56 |
| `Outstanding Amount` | Decimal |  | Açık (bekleyen) tutar | 57 |
| `Qty. Shipped Not Invoiced` | Decimal |  | Sevk edilip faturalanmayan miktar | 58 |
| `Shipped Not Invoiced` | Decimal |  | Sevk edilip faturalanmayan tutar | 59 |
| `Quantity Shipped` | Decimal |  | Sevk edilen miktar | 60 |
| `Quantity Invoiced` | Decimal |  | Faturalanan miktar | 61 |
| `Shipment No.` | Code | 20 | Sevkiyat numarası | 63 |
| `Shipment Line No.` | Integer |  | Sevkiyat satır numarası | 64 |
| `Profit %` | Decimal |  | Kâr oranı (%) | 67 |
| `Bill-to Customer No.` | Code | 20 | Fatura kesilen müşteri numarası | 68 |
| `Inv. Discount Amount` | Decimal |  | Fatura iskontosu tutarı | 69 |
| `Purchase Order No.` | Code | 20 | Satınalma siparişi numarası | 71 |
| `Purch. Order Line No.` | Integer |  | Satınalma siparişi satır numarası | 72 |
| `Drop Shipment` | Boolean |  | Doğrudan sevkiyat (satıcıdan müşteriye) | 73 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 74 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 75 |
| `VAT Calculation Type` | Enum |  | KDV hesaplama türü (0 Normal KDV, 1 Sorumlu sıfatıyla KDV, 2 Tamamı KDV, 3 Satış vergisi, 4 KDV'ye tabi değil) | 77 |
| `Transaction Type` | Code | 10 | İşlem türü (Intrastat) | 78 |
| `Transport Method` | Code | 10 | Taşıma yöntemi (Intrastat) | 79 |
| `Attached to Line No.` | Integer |  | Bağlı olduğu satır numarası | 80 |
| `Exit Point` | Code | 10 | Çıkış noktası | 81 |
| `Area` | Code | 10 | Alan (Intrastat) | 82 |
| `Transaction Specification` | Code | 10 | İşlem ayrıntısı (Intrastat) | 83 |
| `Tax Category` | Code | 10 | Vergi kategorisi | 84 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 85 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi | 86 |
| `Tax Group Code` | Code | 20 | Satış vergisi grubu kodu | 87 |
| `VAT Clause Code` | Code | 20 | KDV açıklama maddesi kodu | 88 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 89 |
| `VAT Prod. Posting Group` | Code | 20 | KDV ürün muhasebe grubu | 90 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 91 |
| `Outstanding Amount (LCY)` | Decimal |  | Açık (bekleyen) tutar, yerel para biriminde | 92 |
| `Shipped Not Invoiced (LCY)` | Decimal |  | Sevk edilip faturalanmayan tutar, yerel para biriminde | 93 |
| `Shipped Not Inv. (LCY) No VAT` | Decimal |  | Sevk edilip faturalanmayan tutar, yerel para biriminde (KDV hariç) | 94 |
| `Reserved Quantity` | Decimal |  | Rezerve miktar; FlowField, SQL'de yok, kaynağı Reservation Entry | 95 |
| `Reserve` | Enum |  | Rezervasyon ayarı (0 Hiçbir zaman, 1 İsteğe bağlı, 2 Her zaman) | 96 |
| `Blanket Order No.` | Code | 20 | Çerçeve sipariş numarası | 97 |
| `Blanket Order Line No.` | Integer |  | Çerçeve sipariş satır numarası | 98 |
| `VAT Base Amount` | Decimal |  | KDV matrahı | 99 |
| `Unit Cost` | Decimal |  | Birim maliyet | 100 |
| `System-Created Entry` | Boolean |  | Sistem tarafından oluşturuldu | 101 |
| `Line Amount` | Decimal |  | Satır tutarı | 103 |
| `VAT Difference` | Decimal |  | KDV farkı | 104 |
| `Inv. Disc. Amount to Invoice` | Decimal |  | Faturalanacak fatura iskontosu tutarı | 105 |
| `VAT Identifier` | Code | 20 | KDV tanımlayıcısı | 106 |
| `IC Partner Ref. Type` | Enum |  | Şirketler arası ortağın referans türü (0 boş, 1 Ana hesap, 2 Stok, 5 Ek maliyet, 6 Çapraz referans, 7 Ortak stok numarası, 8 Satıcının ürün numarası) | 107 |
| `IC Partner Reference` | Code | 20 | Şirketler arası ortağın referansı | 108 |
| `Prepayment %` | Decimal |  | Ön ödeme (avans) oranı (%) | 109 |
| `Prepmt. Line Amount` | Decimal |  | Ön ödeme satır tutarı | 110 |
| `Prepmt. Amt. Inv.` | Decimal |  | Faturalanan ön ödeme satır tutarı | 111 |
| `Prepmt. Amt. Incl. VAT` | Decimal |  | KDV dahil ön ödeme tutarı | 112 |
| `Prepayment Amount` | Decimal |  | Ön ödeme tutarı | 113 |
| `Prepmt. VAT Base Amt.` | Decimal |  | Ön ödeme KDV matrahı | 114 |
| `Prepayment VAT %` | Decimal |  | Ön ödeme KDV oranı (%) | 115 |
| `Prepmt. VAT Calc. Type` | Enum |  | Ön ödeme KDV hesaplama türü (0 Normal KDV, 1 Sorumlu sıfatıyla KDV, 2 Tamamı KDV, 3 Satış vergisi, 4 KDV'ye tabi değil) | 116 |
| `Prepayment VAT Identifier` | Code | 20 | Ön ödeme KDV tanımlayıcısı | 117 |
| `Prepayment Tax Area Code` | Code | 20 | Ön ödeme satış vergisi bölgesi kodu | 118 |
| `Prepayment Tax Liable` | Boolean |  | Ön ödeme satış vergisine tabi | 119 |
| `Prepayment Tax Group Code` | Code | 20 | Ön ödeme satış vergisi grubu kodu | 120 |
| `Prepmt Amt to Deduct` | Decimal |  | Düşülecek ön ödeme tutarı | 121 |
| `Prepmt Amt Deducted` | Decimal |  | Düşülen ön ödeme tutarı | 122 |
| `Prepayment Line` | Boolean |  | Ön ödeme satırı | 123 |
| `Prepmt. Amount Inv. Incl. VAT` | Decimal |  | KDV dahil faturalanan ön ödeme tutarı | 124 |
| `Prepmt. Amount Inv. (LCY)` | Decimal |  | Faturalanan ön ödeme tutarı, yerel para biriminde | 129 |
| `IC Partner Code` | Code | 20 | Şirketler arası ortak kodu | 130 |
| `Prepmt. VAT Amount Inv. (LCY)` | Decimal |  | Faturalanan ön ödeme KDV tutarı, yerel para biriminde | 132 |
| `Prepayment VAT Difference` | Decimal |  | Ön ödeme KDV farkı | 135 |
| `Prepmt VAT Diff. to Deduct` | Decimal |  | Düşülecek ön ödeme KDV farkı | 136 |
| `Prepmt VAT Diff. Deducted` | Decimal |  | Düşülen ön ödeme KDV farkı | 137 |
| `IC Item Reference No.` | Code | 50 | Şirketler arası ürün referans numarası | 138 |
| `Pmt. Discount Amount` | Decimal |  | Peşin iskontosu tutarı | 145 |
| `Prepmt. Pmt. Discount Amount` | Decimal |  | Ön ödeme peşin iskontosu tutarı | 146 |
| `Line Discount Calculation` | Option |  | Satır iskontosu hesaplama türü (0 Yok, 1 Yüzde, 2 Tutar) | 180 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Qty. to Assemble to Order` | Decimal |  | Siparişe montaj miktarı | 900 |
| `Qty. to Asm. to Order (Base)` | Decimal |  | Siparişe montaj miktarı (temel birimde) | 901 |
| `ATO Whse. Outstanding Qty.` | Decimal |  | Siparişe montajın depoda bekleyen miktarı; FlowField, SQL'de yok, kaynağı Warehouse Shipment Line | 902 |
| `ATO Whse. Outstd. Qty. (Base)` | Decimal |  | Siparişe montajın depoda bekleyen miktarı (temel birimde); FlowField, SQL'de yok, kaynağı Warehouse Shipment Line | 903 |
| `Job Task No.` | Code | 20 | Proje görevi numarası | 1001 |
| `Job Contract Entry No.` | Integer |  | Proje sözleşme kaydı numarası | 1002 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi; FlowField, SQL'de yok, kaynağı Sales Header | 1300 |
| `Deferral Code` | Code | 10 | Erteleme şablonu kodu | 1700 |
| `Returns Deferral Start Date` | Date |  | İadede erteleme başlangıç tarihi | 1702 |
| `Selected Alloc. Account No.` | Code | 20 | Seçilen dağıtım hesabı | 2675 |
| `Alloc. Acc. Modified by User` | Boolean |  | Dağıtım kullanıcı tarafından değiştirildi; FlowField, SQL'de yok, kaynağı Alloc. Acc. Manual Override | 2677 |
| `Allocation Account No.` | Code | 20 | Dağıtım hesabı numarası | 2678 |
| `Alloc. Sales Line SystemId` | Guid |  | Dağıtılan satış satırının SystemId değeri | 2679 |
| `Variant Code` | Code | 10 | Varyant kodu | 5402 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 5403 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 5404 |
| `Planned` | Boolean |  | Planlandı | 5405 |
| `Qty. Rounding Precision` | Decimal |  | Miktar yuvarlama hassasiyeti | 5406 |
| `Qty. Rounding Precision (Base)` | Decimal |  | Miktar yuvarlama hassasiyeti (temel birimde) | 5408 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 5407 |
| `Quantity (Base)` | Decimal |  | Miktar (temel birimde) | 5415 |
| `Outstanding Qty. (Base)` | Decimal |  | Açık (bekleyen) miktar (temel birimde) | 5416 |
| `Qty. to Invoice (Base)` | Decimal |  | Faturalanacak miktar (temel birimde) | 5417 |
| `Qty. to Ship (Base)` | Decimal |  | Sevk edilecek miktar (temel birimde) | 5418 |
| `Qty. Shipped Not Invd. (Base)` | Decimal |  | Sevk edilip faturalanmayan miktar (temel birimde) | 5458 |
| `Qty. Shipped (Base)` | Decimal |  | Sevk edilen miktar (temel birimde) | 5460 |
| `Qty. Invoiced (Base)` | Decimal |  | Faturalanan miktar (temel birimde) | 5461 |
| `Reserved Qty. (Base)` | Decimal |  | Rezerve miktar (temel birimde); FlowField, SQL'de yok, kaynağı Reservation Entry | 5495 |
| `FA Posting Date` | Date |  | Duran varlık kayıt tarihi | 5600 |
| `Depreciation Book Code` | Code | 10 | Amortisman defteri kodu | 5602 |
| `Depr. until FA Posting Date` | Boolean |  | Kayıt tarihine kadar amortisman ayır | 5605 |
| `Duplicate in Depreciation Book` | Code | 10 | Kopyalanacak amortisman defteri | 5612 |
| `Use Duplication List` | Boolean |  | Kopyalama listesini kullan | 5613 |
| `Responsibility Center` | Code | 10 | Sorumluluk merkezi | 5700 |
| `Out-of-Stock Substitution` | Boolean |  | Stokta olmadığı için ikame kullanıldı | 5701 |
| `Substitution Available` | Boolean |  | İkamesi var; FlowField, SQL'de yok, kaynağı Item Substitution | 5702 |
| `Originally Ordered No.` | Code | 20 | İlk istenen ürün numarası | 5703 |
| `Originally Ordered Var. Code` | Code | 10 | İlk istenen varyant kodu | 5704 |
| `Item Category Code` | Code | 20 | Stok kategorisi kodu | 5709 |
| `Nonstock` | Boolean |  | Katalog ürünü | 5710 |
| `Purchasing Code` | Code | 10 | Satınalma kodu | 5711 |
| `Special Order` | Boolean |  | Özel sipariş | 5713 |
| `Special Order Purchase No.` | Code | 20 | Özel sipariş satınalma numarası | 5714 |
| `Special Order Purch. Line No.` | Integer |  | Özel sipariş satınalma satır numarası | 5715 |
| `Item Reference No.` | Code | 50 | Ürün referans numarası | 5725 |
| `Item Reference Unit of Measure` | Code | 10 | Ürün referansının ölçü birimi | 5726 |
| `Item Reference Type` | Enum |  | Ürün referansı türü (0 boş, 1 Müşteri, 2 Satıcı, 3 Barkod) | 5727 |
| `Item Reference Type No.` | Code | 30 | Ürün referansı türünün numarası | 5728 |
| `Whse. Outstanding Qty.` | Decimal |  | Depo belgesinde bekleyen miktar; FlowField, SQL'de yok, kaynağı Warehouse Shipment Line | 5749 |
| `Whse. Outstanding Qty. (Base)` | Decimal |  | Depo belgesinde bekleyen miktar (temel birimde); FlowField, SQL'de yok, kaynağı Warehouse Shipment Line | 5750 |
| `Completely Shipped` | Boolean |  | Tamamı sevk edildi | 5752 |
| `Requested Delivery Date` | Date |  | İstenen teslim tarihi | 5790 |
| `Promised Delivery Date` | Date |  | Söz verilen teslim tarihi | 5791 |
| `Shipping Time` | DateFormula |  | Nakliye süresi | 5792 |
| `Outbound Whse. Handling Time` | DateFormula |  | Depo çıkış hazırlık süresi | 5793 |
| `Planned Delivery Date` | Date |  | Planlanan teslim tarihi | 5794 |
| `Planned Shipment Date` | Date |  | Planlanan sevk tarihi | 5795 |
| `Shipping Agent Code` | Code | 10 | Nakliyeci kodu | 5796 |
| `Shipping Agent Service Code` | Code | 10 | Nakliyeci hizmet kodu | 5797 |
| `Allow Item Charge Assignment` | Boolean |  | Ek maliyet atamasına izin ver | 5800 |
| `Qty. to Assign` | Decimal |  | Atanacak miktar; FlowField, SQL'de yok, kaynağı Document Type | 5801 |
| `Qty. Assigned` | Decimal |  | Atanan miktar; FlowField, SQL'de yok, kaynağı Document Type | 5802 |
| `Return Qty. to Receive` | Decimal |  | Teslim alınacak iade miktarı | 5803 |
| `Return Qty. to Receive (Base)` | Decimal |  | Teslim alınacak iade miktarı (temel birimde) | 5804 |
| `Return Qty. Rcd. Not Invd.` | Decimal |  | Alınıp faturalanmayan iade miktarı | 5805 |
| `Ret. Qty. Rcd. Not Invd.(Base)` | Decimal |  | Alınıp faturalanmayan iade miktarı (temel birimde) | 5806 |
| `Return Rcd. Not Invd.` | Decimal |  | Alınıp faturalanmayan iade tutarı | 5807 |
| `Return Rcd. Not Invd. (LCY)` | Decimal |  | Alınıp faturalanmayan iade tutarı, yerel para biriminde | 5808 |
| `Return Qty. Received` | Decimal |  | Teslim alınan iade miktarı | 5809 |
| `Return Qty. Received (Base)` | Decimal |  | Teslim alınan iade miktarı (temel birimde) | 5810 |
| `Appl.-from Item Entry` | Integer |  | Kaynak stok hareketi numarası (iadede maliyet için) | 5811 |
| `Item Charge Qty. to Handle` | Decimal |  | İşlenecek ek maliyet miktarı; FlowField, SQL'de yok, kaynağı Document Type | 5812 |
| `BOM Item No.` | Code | 20 | Bağlı ürün ağacı stok numarası | 5909 |
| `Return Receipt No.` | Code | 20 | İade girişi numarası | 6600 |
| `Return Receipt Line No.` | Integer |  | İade girişi satır numarası | 6601 |
| `Return Reason Code` | Code | 10 | İade nedeni kodu | 6608 |
| `Copied From Posted Doc.` | Boolean |  | Kaydedilmiş belgeden kopyalandı | 6610 |
| `Price Calculation Method` | Enum |  | Fiyat hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7000 |
| `Allow Line Disc.` | Boolean |  | Satır iskontosuna izin ver | 7001 |
| `Customer Disc. Group` | Code | 20 | Müşteri iskonto grubu | 7002 |
| `Subtype` | Option |  | Alt tür (0 boş, 1 Stoklu ürün, 2 Hizmet ürünü, 3 Yorum) | 7003 |
| `Price description` | Text | 80 | Fiyat açıklaması | 7004 |
| `Attached Doc Count` | Integer |  | Ekli belge sayısı; FlowField, SQL'de yok, kaynağı Document Attachment | 7010 |
| `Attached Lines Count` | Integer |  | Bağlı satır sayısı; FlowField, SQL'de yok, kaynağı Sales Line | 7011 |
| `Sell-to Customer Name` | Text | 100 | Sipariş müşterisi: müşteri adı; FlowField, SQL'de yok, kaynağı Customer | 7012 |
| `Shpfy Order Line Id` | BigInteger |  | Shopify sipariş satırı kimliği; Shopify Connector eklentisi | 30100 |
| `Shpfy Order No.` | Code | 50 | Shopify sipariş numarası; Shopify Connector eklentisi | 30101 |
| `Shpfy Refund Id` | BigInteger |  | Shopify geri ödeme kimliği; Shopify Connector eklentisi | 30103 |
| `Shpfy Refund Line Id` | BigInteger |  | Shopify geri ödeme satırı kimliği; Shopify Connector eklentisi | 30104 |
| `Shpfy Refund Shipping Line Id` | BigInteger |  | Shopify kargo geri ödeme satırı kimliği; Shopify Connector eklentisi | 30105 |
| `Recurring Billing from` | Date |  | Faturalanan dönemin başı; Subscription Billing eklentisi | 8053 |
| `Recurring Billing to` | Date |  | Faturalanan dönemin sonu; Subscription Billing eklentisi | 8054 |
| `Subscription Option` | Enum |  | Stokun abonelikte kullanımı; FlowField, SQL'de yok, kaynağı Item; Subscription Billing eklentisi | 8057 |
| `Discount` | Boolean |  | İskonto satırı; Subscription Billing eklentisi | 8058 |
| `Exclude from Doc. Total` | Boolean |  | Belge toplamına katma; Subscription Billing eklentisi | 8059 |
| `Sust. Account No.` | Code | 20 | Sürdürülebilirlik hesabı numarası; Sustainability eklentisi | 6210 |
| `Sust. Account Name` | Text | 100 | Sürdürülebilirlik hesabı adı; Sustainability eklentisi | 6211 |
| `Sust. Account Category` | Code | 20 | Sürdürülebilirlik hesabı kategorisi; Sustainability eklentisi | 6212 |
| `Sust. Account Subcategory` | Code | 20 | Sürdürülebilirlik hesabı alt kategorisi; Sustainability eklentisi | 6213 |
| `CO2e per Unit` | Decimal |  | Birim başına CO2 eşdeğeri; Sustainability eklentisi | 6214 |
| `Total CO2e` | Decimal |  | Toplam CO2 eşdeğeri; Sustainability eklentisi | 6215 |
| `Posted Total CO2e` | Decimal |  | Kaydedilmiş toplam CO2 eşdeğeri; Sustainability eklentisi | 6216 |
| `EPR Fee Per Unit` | Decimal |  | Birim başına üretici sorumluluğu ücreti; Sustainability eklentisi | 6217 |
| `Total EPR Fee` | Decimal |  | Toplam üretici sorumluluğu ücreti; Sustainability eklentisi | 6218 |
| `Posted Total EPR Fee` | Decimal |  | Kaydedilmiş toplam üretici sorumluluğu ücreti; Sustainability eklentisi | 6219 |
| `Posted Exp. Report No.` | Code | 20 | Kaydedilmiş masraf raporu numarası; Expense Agent eklentisi | 6900 |
| `Posted Exp. Report Line No.` | Integer |  | Kaydedilmiş masraf raporu satır numarası; Expense Agent eklentisi | 6901 |
| `Service Transaction Type Code` | Code | 20 | Hizmet işlem türü kodu; Service Declaration eklentisi | 5010 |
| `Applicable For Serv. Decl.` | Boolean |  | Hizmet beyanına girer; Service Declaration eklentisi | 5011 |
| `Automatic Account Group` | Code | 10 | Otomatik hesap dağıtımı grubu; Automatic Account Codes eklentisi | 4850 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Document No.` | [`Sales Header`](#sales-header) | No. ile eşleşir; Document Type = Document Type |
| `No.` | [`Standard Text`](20-genel.md#standard-text) | Code ile eşleşir; Type = boş iken |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Type = G/L Account iken; System-Created Entry = false iken |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir; Type = Resource iken |
| `No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir; Type = Fixed Asset iken |
| `No.` | [`Item Charge`](08-stok.md#item-charge) | No. ile eşleşir; Type = Charge (Item) iken |
| `No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Type = Item iken; Document Type ≠ Credit Memo & ≠ Return Order iken |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Posting Group` | [`Inventory Posting Group`](08-stok.md#inventory-posting-group) | Code ile eşleşir; Type = Item iken |
| `Posting Group` | [`FA Posting Group`](13-duran-varlik.md#fa-posting-group) | Code ile eşleşir; Type = Fixed Asset iken |
| `Description` | [`G/L Account`](01-finans.md#gl-account) | Name ile eşleşir; Type = G/L Account iken; System-Created Entry = false iken |
| `Description` | [`Item`](08-stok.md#item) | Description ile eşleşir; Type = Item iken; Document Type ≠ Credit Memo & ≠ Return Order iken |
| `Description` | [`Resource`](12-proje-kaynak.md#resource) | Name ile eşleşir; Type = Resource iken |
| `Description` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Description ile eşleşir; Type = Fixed Asset iken |
| `Description` | [`Item Charge`](08-stok.md#item-charge) | Description ile eşleşir; Type = Charge (Item) iken |
| `Unit of Measure` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Description ile eşleşir; Type ≠ boş iken |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Code ile eşleşir |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | No. ile eşleşir |
| `Work Type Code` | [`Work Type`](12-proje-kaynak.md#work-type) | Code ile eşleşir |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Purchase Order No.` | [`Purchase Header`](06-satinalma.md#purchase-header) | No. ile eşleşir; Drop Shipment = true iken |
| `Purch. Order Line No.` | [`Purchase Line`](06-satinalma.md#purchase-line) | Line No. ile eşleşir; Document No. = Purchase Order No.; Drop Shipment = true iken |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Code ile eşleşir |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Code ile eşleşir |
| `Attached to Line No.` | [`Sales Line`](#sales-line) | Line No. ile eşleşir; Document Type = Document Type; Document No. = Document No. |
| `Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Code ile eşleşir |
| `Area` | [`Area`](20-genel.md#area) | Code ile eşleşir |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Code ile eşleşir |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Code ile eşleşir |
| `VAT Clause Code` | [`VAT Clause`](17-kdv-vergi.md#vat-clause) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Code ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Blanket Order No.` | [`Sales Header`](#sales-header) | No. ile eşleşir |
| `Blanket Order Line No.` | [`Sales Line`](#sales-line) | Line No. ile eşleşir; Document No. = Blanket Order No. |
| `Prepayment Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `Prepayment Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Code ile eşleşir |
| `IC Partner Code` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Job Task No. ile eşleşir; Job No. = Job No. |
| `Deferral Code` | [`Deferral Template`](01-finans.md#deferral-template) | Deferral Code ile eşleşir |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = No.; Type = Item iken; Document Type ≠ Credit Memo & ≠ Return Order iken |
| `Bin Code` | [`Bin Content`](09-depo.md#bin-content) | Bin Code ile eşleşir; Location Code = Location Code; Item No. = No.; Variant Code = Variant Code; Document Type = Order | Invoice iken; Quantity = >= 0 iken; Qty. to Asm. to Order (Base) = 0 iken |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = No.; Type = Item iken; No. ≠ '' iken |
| `Unit of Measure Code` | [`Resource Unit of Measure`](12-proje-kaynak.md#resource-unit-of-measure) | Code ile eşleşir; Resource No. = No.; Type = Resource iken; No. ≠ '' iken |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir; Type = Charge (Item) | Fixed Asset | G/L Account iken |
| `Depreciation Book Code` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Code ile eşleşir |
| `Duplicate in Depreciation Book` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Code ile eşleşir |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Originally Ordered No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Type = Item iken |
| `Originally Ordered Var. Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Originally Ordered No.; Type = Item iken |
| `Item Category Code` | [`Item Category`](08-stok.md#item-category) | Code ile eşleşir |
| `Purchasing Code` | [`Purchasing`](08-stok.md#purchasing) | Code ile eşleşir |
| `Special Order Purchase No.` | [`Purchase Header`](06-satinalma.md#purchase-header) | No. ile eşleşir; Special Order = true iken |
| `Special Order Purch. Line No.` | [`Purchase Line`](06-satinalma.md#purchase-line) | Line No. ile eşleşir; Document No. = Special Order Purchase No.; Special Order = true iken |
| `Item Reference Unit of Measure` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Code ile eşleşir |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Code ile eşleşir; Shipping Agent Code = Shipping Agent Code |
| `BOM Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Return Reason Code` | [`Return Reason`](20-genel.md#return-reason) | Code ile eşleşir |
| `Customer Disc. Group` | [`Customer Discount Group`](07-fiyat.md#customer-discount-group) | Code ile eşleşir |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | No. ile eşleşir |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Code ile eşleşir |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Code ile eşleşir; Category Code = Sust. Account Category |
| `Posted Exp. Report No.` | [`Posted Expense Report Header`](28-masraf.md#posted-expense-report-header) | No. ile eşleşir |
| `Service Transaction Type Code` | [`Service Transaction Type`](29-diger-eklentiler.md#service-transaction-type) | Code ile eşleşir |
| `Automatic Account Group` | [`Automatic Account Header`](29-diger-eklentiler.md#automatic-account-header) | No. ile eşleşir |

## Sales Shipment Header

Kaydedilmiş satış sevkiyatı (irsaliye) başlıkları

> Tablo numarası 110. SQL adı: Business Central'da `[ŞİRKET ADI$Sales Shipment Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Sales Shipment Header]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Shopify Connector `$ec255f57-31d0-4ca2-b751-f2fa7c745abb`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Sell-to Customer No.` | Code | 20 | Siparişi veren müşteri numarası | 2 |
| `No.` | Code | 20 | Sevkiyat numarası | 3 |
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
| `Shipment Date` | Date |  | Sevk tarihi | 21 |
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
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Sales Comment Line | 46 |
| `No. Printed` | Integer |  | Yazdırılma sayısı | 47 |
| `On Hold` | Code | 3 | Beklemede işareti | 51 |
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
| `Sell-to Customer Name` | Text | 100 | Sipariş müşterisi: müşteri adı | 79 |
| `Sell-to Customer Name 2` | Text | 50 | Sipariş müşterisi: müşteri adının devamı | 80 |
| `Sell-to Address` | Text | 100 | Sipariş müşterisi: adres | 81 |
| `Sell-to Address 2` | Text | 50 | Sipariş müşterisi: adresin devamı | 82 |
| `Sell-to City` | Text | 30 | Sipariş müşterisi: il/ilçe | 83 |
| `Sell-to Contact` | Text | 100 | Sipariş müşterisi: ilgili kişi | 84 |
| `Bill-to Post Code` | Code | 20 | Fatura müşterisi: posta kodu | 85 |
| `Bill-to County` | Text | 30 | Fatura müşterisi: bölge/eyalet | 86 |
| `Bill-to Country/Region Code` | Code | 10 | Fatura müşterisi: ülke/bölge kodu | 87 |
| `Sell-to Post Code` | Code | 20 | Sipariş müşterisi: posta kodu | 88 |
| `Sell-to County` | Text | 30 | Sipariş müşterisi: bölge/eyalet | 89 |
| `Sell-to Country/Region Code` | Code | 10 | Sipariş müşterisi: ülke/bölge kodu | 90 |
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
| `Package Tracking No.` | Text | 50 | Kargo takip numarası | 106 |
| `No. Series` | Code | 20 | Numara serisi | 109 |
| `Order No. Series` | Code | 20 | Sipariş numara serisi | 110 |
| `User ID` | Code | 50 | Kullanıcı | 112 |
| `Source Code` | Code | 10 | Kaynak kodu | 113 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 114 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi | 115 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 116 |
| `VAT Base Discount %` | Decimal |  | KDV matrahı iskontosu (%) | 119 |
| `Quote No.` | Code | 20 | Teklif numarası | 151 |
| `Company Bank Account Code` | Code | 20 | Şirketin banka hesabı kodu | 163 |
| `Sell-to Phone No.` | Text | 30 | Sipariş müşterisi: telefon | 171 |
| `Sell-to E-Mail` | Text | 80 | Sipariş müşterisi: e-posta | 172 |
| `Work Description` | Blob |  | İş açıklaması | 200 |
| `Ship-to Phone No.` | Text | 30 | Sevk adresi: telefon | 210 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Campaign No.` | Code | 20 | Kampanya numarası | 5050 |
| `Sell-to Contact No.` | Code | 20 | Siparişi veren ilgili kişi numarası | 5052 |
| `Bill-to Contact No.` | Code | 20 | Fatura kesilen ilgili kişi numarası | 5053 |
| `Opportunity No.` | Code | 20 | Fırsat numarası | 5055 |
| `Responsibility Center` | Code | 10 | Sorumluluk merkezi | 5700 |
| `Requested Delivery Date` | Date |  | İstenen teslim tarihi | 5790 |
| `Promised Delivery Date` | Date |  | Söz verilen teslim tarihi | 5791 |
| `Shipping Time` | DateFormula |  | Nakliye süresi | 5792 |
| `Outbound Whse. Handling Time` | DateFormula |  | Depo çıkış hazırlık süresi | 5793 |
| `Shipping Agent Service Code` | Code | 10 | Nakliyeci hizmet kodu | 5794 |
| `Price Calculation Method` | Enum |  | Fiyat hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7000 |
| `Allow Line Disc.` | Boolean |  | Satır iskontosuna izin ver | 7001 |
| `Customer Id` | Guid |  | Müşteri kaydının SystemId değeri | 9001 |
| `Bill-to Customer Id` | Guid |  | Fatura müşterisi: müşteri kaydının SystemId değeri | 9002 |
| `Shpfy Order Id` | BigInteger |  | Shopify sipariş kimliği; Shopify Connector eklentisi | 30100 |
| `Shpfy Order No.` | Code | 50 | Shopify sipariş numarası; Shopify Connector eklentisi | 30102 |
| `Shpfy Fulfillment Id` | BigInteger |  | Shopify gönderim kimliği; Shopify Connector eklentisi | 30103 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Bill-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Code ile eşleşir; Customer No. = Sell-to Customer No. |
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
| `Sell-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir |
| `Bill-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir |
| `Bill-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Sell-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir |
| `Sell-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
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
| `Campaign No.` | [`Campaign`](16-crm.md#campaign) | No. ile eşleşir |
| `Sell-to Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Bill-to Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Opportunity No.` | [`Opportunity`](16-crm.md#opportunity) | No. ile eşleşir |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Code ile eşleşir; Shipping Agent Code = Shipping Agent Code |
| `Customer Id` | [`Customer`](02-musteri.md#customer) | SystemId ile eşleşir |
| `Bill-to Customer Id` | [`Customer`](02-musteri.md#customer) | SystemId ile eşleşir |

## Sales Shipment Line

Kaydedilmiş satış sevkiyatı (irsaliye) satırları

> Tablo numarası 111. SQL adı: Business Central'da `[ŞİRKET ADI$Sales Shipment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Sales Shipment Line]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Shopify Connector `$ec255f57-31d0-4ca2-b751-f2fa7c745abb`; Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Expense Agent `$66efe10c-8033-403b-a86d-77c0887178ba`; Automatic Account Codes `$639580c8-7356-11ed-a1eb-0242ac120002`.

**Birincil anahtar:** `Document No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Sell-to Customer No.` | Code | 20 | Siparişi veren müşteri numarası | 2 |
| `Document No.` | Code | 20 | Belge numarası | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Type` | Enum |  | Tür (0 boş, 1 Ana hesap, 2 Stok, 3 Kaynak, 4 Duran varlık, 5 Ek maliyet, 10 Dağıtım hesabı, 8000 Abonelik) | 5 |
| `No.` | Code | 20 | Stok, hesap veya kaynak numarası (Type alanına göre) | 6 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 7 |
| `Posting Group` | Code | 20 | Muhasebe grubu | 8 |
| `Shipment Date` | Date |  | Sevk tarihi | 10 |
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
| `Work Type Code` | Code | 10 | İş türü kodu | 52 |
| `Qty. Shipped Not Invoiced` | Decimal |  | Sevk edilip faturalanmayan miktar | 58 |
| `Quantity Invoiced` | Decimal |  | Faturalanan miktar | 61 |
| `Order No.` | Code | 20 | Sipariş numarası | 65 |
| `Order Line No.` | Integer |  | Sipariş satır numarası | 66 |
| `Bill-to Customer No.` | Code | 20 | Fatura kesilen müşteri numarası | 68 |
| `Purchase Order No.` | Code | 20 | Satınalma siparişi numarası | 71 |
| `Purch. Order Line No.` | Integer |  | Satınalma siparişi satır numarası | 72 |
| `Drop Shipment` | Boolean |  | Doğrudan sevkiyat (satıcıdan müşteriye) | 73 |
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
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi); FlowField, SQL'de yok, kaynağı Sales Shipment Header | 91 |
| `Blanket Order No.` | Code | 20 | Çerçeve sipariş numarası | 97 |
| `Blanket Order Line No.` | Integer |  | Çerçeve sipariş satır numarası | 98 |
| `VAT Base Amount` | Decimal |  | KDV matrahı | 99 |
| `Unit Cost` | Decimal |  | Birim maliyet | 100 |
| `IC Partner Ref. Type` | Enum |  | Şirketler arası ortağın referans türü (0 boş, 1 Ana hesap, 2 Stok, 5 Ek maliyet, 6 Çapraz referans, 7 Ortak stok numarası, 8 Satıcının ürün numarası) | 107 |
| `IC Partner Reference` | Code | 20 | Şirketler arası ortağın referansı | 108 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 131 |
| `IC Item Reference No.` | Code | 50 | Şirketler arası ürün referans numarası | 138 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Authorized for Credit Card` | Boolean |  | Kredi kartına yetkili | 826 |
| `Job Task No.` | Code | 20 | Proje görevi numarası | 1001 |
| `Job Contract Entry No.` | Integer |  | Proje sözleşme kaydı numarası | 1002 |
| `Variant Code` | Code | 10 | Varyant kodu | 5402 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 5403 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 5404 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 5407 |
| `Quantity (Base)` | Decimal |  | Miktar (temel birimde) | 5415 |
| `Qty. Invoiced (Base)` | Decimal |  | Faturalanan miktar (temel birimde) | 5461 |
| `FA Posting Date` | Date |  | Duran varlık kayıt tarihi | 5600 |
| `Depreciation Book Code` | Code | 10 | Amortisman defteri kodu | 5602 |
| `Depr. until FA Posting Date` | Boolean |  | Kayıt tarihine kadar amortisman ayır | 5605 |
| `Duplicate in Depreciation Book` | Code | 10 | Kopyalanacak amortisman defteri | 5612 |
| `Use Duplication List` | Boolean |  | Kopyalama listesini kullan | 5613 |
| `Responsibility Center` | Code | 10 | Sorumluluk merkezi | 5700 |
| `Item Category Code` | Code | 20 | Stok kategorisi kodu | 5709 |
| `Nonstock` | Boolean |  | Katalog ürünü | 5710 |
| `Purchasing Code` | Code | 10 | Satınalma kodu | 5711 |
| `Item Reference No.` | Code | 50 | Ürün referans numarası | 5725 |
| `Item Reference Unit of Measure` | Code | 10 | Ürün referansının ölçü birimi | 5726 |
| `Item Reference Type` | Enum |  | Ürün referansı türü (0 boş, 1 Müşteri, 2 Satıcı, 3 Barkod) | 5727 |
| `Item Reference Type No.` | Code | 30 | Ürün referansı türünün numarası | 5728 |
| `Requested Delivery Date` | Date |  | İstenen teslim tarihi | 5790 |
| `Promised Delivery Date` | Date |  | Söz verilen teslim tarihi | 5791 |
| `Shipping Time` | DateFormula |  | Nakliye süresi | 5792 |
| `Outbound Whse. Handling Time` | DateFormula |  | Depo çıkış hazırlık süresi | 5793 |
| `Planned Delivery Date` | Date |  | Planlanan teslim tarihi | 5794 |
| `Planned Shipment Date` | Date |  | Planlanan sevk tarihi | 5795 |
| `External Document No.` | Code | 35 | Dış belge numarası | 5798 |
| `Your Reference` | Text | 35 | Karşı tarafın referansı | 5799 |
| `Appl.-from Item Entry` | Integer |  | Kaynak stok hareketi numarası (iadede maliyet için) | 5811 |
| `Item Charge Base Amount` | Decimal |  | Ek maliyet matrahı | 5812 |
| `Correction` | Boolean |  | Düzeltme kaydı (borç/alacak eksi tutarla) | 5817 |
| `Return Reason Code` | Code | 10 | İade nedeni kodu | 6608 |
| `Price Calculation Method` | Enum |  | Fiyat hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7000 |
| `Allow Line Disc.` | Boolean |  | Satır iskontosuna izin ver | 7001 |
| `Customer Disc. Group` | Code | 20 | Müşteri iskonto grubu | 7002 |
| `Document Id` | Guid |  | Belgenin SystemId değeri | 8000 |
| `Shpfy Order Line Id` | BigInteger |  | Shopify sipariş satırı kimliği; Shopify Connector eklentisi | 30100 |
| `Shpfy Order No.` | Code | 50 | Shopify sipariş numarası; Shopify Connector eklentisi | 30101 |
| `Sust. Account No.` | Code | 20 | Sürdürülebilirlik hesabı numarası; Sustainability eklentisi | 6210 |
| `Sust. Account Name` | Text | 100 | Sürdürülebilirlik hesabı adı; Sustainability eklentisi | 6211 |
| `Sust. Account Category` | Code | 20 | Sürdürülebilirlik hesabı kategorisi; Sustainability eklentisi | 6212 |
| `Sust. Account Subcategory` | Code | 20 | Sürdürülebilirlik hesabı alt kategorisi; Sustainability eklentisi | 6213 |
| `CO2e per Unit` | Decimal |  | Birim başına CO2 eşdeğeri; Sustainability eklentisi | 6214 |
| `Total CO2e` | Decimal |  | Toplam CO2 eşdeğeri; Sustainability eklentisi | 6215 |
| `EPR Fee per Unit` | Decimal |  | Birim başına üretici sorumluluğu ücreti; Sustainability eklentisi | 6217 |
| `Total EPR Fee` | Decimal |  | Toplam üretici sorumluluğu ücreti; Sustainability eklentisi | 6218 |
| `Posted Exp. Report No.` | Code | 20 | Kaydedilmiş masraf raporu numarası; Expense Agent eklentisi | 6900 |
| `Posted Exp. Report Line No.` | Integer |  | Kaydedilmiş masraf raporu satır numarası; Expense Agent eklentisi | 6901 |
| `Automatic Account Group` | Code | 10 | Otomatik hesap dağıtımı grubu; Automatic Account Codes eklentisi | 4850 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Document No.` | [`Sales Shipment Header`](#sales-shipment-header) | No. ile eşleşir |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Type = G/L Account iken |
| `No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Type = Item iken |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir; Type = Resource iken |
| `No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir; Type = Fixed Asset iken |
| `No.` | [`Item Charge`](08-stok.md#item-charge) | No. ile eşleşir; Type = Charge (Item) iken |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Posting Group` | [`Inventory Posting Group`](08-stok.md#inventory-posting-group) | Code ile eşleşir; Type = Item iken |
| `Posting Group` | [`FA Posting Group`](13-duran-varlik.md#fa-posting-group) | Code ile eşleşir; Type = Fixed Asset iken |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Code ile eşleşir |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | No. ile eşleşir |
| `Work Type Code` | [`Work Type`](12-proje-kaynak.md#work-type) | Code ile eşleşir |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Code ile eşleşir |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Code ile eşleşir |
| `Attached to Line No.` | [`Sales Shipment Line`](#sales-shipment-line) | Line No. ile eşleşir; Document No. = Document No. |
| `Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Code ile eşleşir |
| `Area` | [`Area`](20-genel.md#area) | Code ile eşleşir |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Code ile eşleşir |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Code ile eşleşir |
| `Blanket Order No.` | [`Sales Header`](#sales-header) | No. ile eşleşir |
| `Blanket Order Line No.` | [`Sales Line`](#sales-line) | Line No. ile eşleşir; Document No. = Blanket Order No. |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Job Task No. ile eşleşir; Job No. = Job No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code; Item Filter = No.; Variant Filter = Variant Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Depreciation Book Code` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Code ile eşleşir |
| `Duplicate in Depreciation Book` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Code ile eşleşir |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Item Category Code` | [`Item Category`](08-stok.md#item-category) | Code ile eşleşir; Type = Item iken |
| `Purchasing Code` | [`Purchasing`](08-stok.md#purchasing) | Code ile eşleşir |
| `Item Reference Unit of Measure` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Return Reason Code` | [`Return Reason`](20-genel.md#return-reason) | Code ile eşleşir |
| `Customer Disc. Group` | [`Customer Discount Group`](07-fiyat.md#customer-discount-group) | Code ile eşleşir |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | No. ile eşleşir |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Code ile eşleşir |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Code ile eşleşir; Category Code = Sust. Account Category |
| `Posted Exp. Report No.` | [`Expense Report Header`](28-masraf.md#expense-report-header) | No. ile eşleşir |
| `Automatic Account Group` | [`Automatic Account Header`](29-diger-eklentiler.md#automatic-account-header) | No. ile eşleşir |

## Sales Invoice Header

Kaydedilmiş satış faturası başlıkları

> Tablo numarası 112. SQL adı: Business Central'da `[ŞİRKET ADI$Sales Invoice Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Sales Invoice Header]`.

> Belge tutarları (`Amount`, `Amount Including VAT`) FlowField'dır, `Sales Invoice Line` toplanarak bulunur.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: E-Document Core `$e1d97edc-c239-46b4-8d84-6368bdf67c8b`; Shopify Connector `$ec255f57-31d0-4ca2-b751-f2fa7c745abb`; Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`; Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Sell-to Customer No.` | Code | 20 | Siparişi veren müşteri numarası | 2 |
| `No.` | Code | 20 | Fatura numarası | 3 |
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
| `Shipment Date` | Date |  | Sevk tarihi | 21 |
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
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Sales Comment Line | 46 |
| `No. Printed` | Integer |  | Yazdırılma sayısı | 47 |
| `On Hold` | Code | 3 | Beklemede işareti | 51 |
| `Applies-to Doc. Type` | Enum |  | Kapatılacak belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 52 |
| `Applies-to Doc. No.` | Code | 20 | Kapatılacak belge numarası | 53 |
| `Bal. Account No.` | Code | 20 | Karşı hesap numarası | 55 |
| `Amount` | Decimal |  | Tutar; FlowField, SQL'de yok, kaynağı Sales Invoice Line | 60 |
| `Amount Including VAT` | Decimal |  | KDV dahil tutar; FlowField, SQL'de yok, kaynağı Sales Invoice Line | 61 |
| `VAT Registration No.` | Text | 20 | Vergi kimlik numarası (KDV sicil no) | 70 |
| `Registration Number` | Text | 50 | Sicil numarası | 72 |
| `Reason Code` | Code | 10 | Neden kodu | 73 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 74 |
| `EU 3-Party Trade` | Boolean |  | AB üçlü ticareti | 75 |
| `Transaction Type` | Code | 10 | İşlem türü (Intrastat) | 76 |
| `Transport Method` | Code | 10 | Taşıma yöntemi (Intrastat) | 77 |
| `VAT Country/Region Code` | Code | 10 | KDV ülke/bölge kodu | 78 |
| `Sell-to Customer Name` | Text | 100 | Sipariş müşterisi: müşteri adı | 79 |
| `Sell-to Customer Name 2` | Text | 50 | Sipariş müşterisi: müşteri adının devamı | 80 |
| `Sell-to Address` | Text | 100 | Sipariş müşterisi: adres | 81 |
| `Sell-to Address 2` | Text | 50 | Sipariş müşterisi: adresin devamı | 82 |
| `Sell-to City` | Text | 30 | Sipariş müşterisi: il/ilçe | 83 |
| `Sell-to Contact` | Text | 100 | Sipariş müşterisi: ilgili kişi | 84 |
| `Bill-to Post Code` | Code | 20 | Fatura müşterisi: posta kodu | 85 |
| `Bill-to County` | Text | 30 | Fatura müşterisi: bölge/eyalet | 86 |
| `Bill-to Country/Region Code` | Code | 10 | Fatura müşterisi: ülke/bölge kodu | 87 |
| `Sell-to Post Code` | Code | 20 | Sipariş müşterisi: posta kodu | 88 |
| `Sell-to County` | Text | 30 | Sipariş müşterisi: bölge/eyalet | 89 |
| `Sell-to Country/Region Code` | Code | 10 | Sipariş müşterisi: ülke/bölge kodu | 90 |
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
| `Package Tracking No.` | Text | 50 | Kargo takip numarası | 106 |
| `Pre-Assigned No. Series` | Code | 20 | Taslak belgenin numara serisi | 107 |
| `No. Series` | Code | 20 | Numara serisi | 108 |
| `Order No. Series` | Code | 20 | Sipariş numara serisi | 110 |
| `Pre-Assigned No.` | Code | 20 | Taslak belge numarası | 111 |
| `User ID` | Code | 50 | Kullanıcı | 112 |
| `Source Code` | Code | 10 | Kaynak kodu | 113 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 114 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi | 115 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 116 |
| `VAT Base Discount %` | Decimal |  | KDV matrahı iskontosu (%) | 119 |
| `Invoice Discount Calculation` | Option |  | Fatura iskontosu hesaplama türü (0 Yok, 1 Yüzde, 2 Tutar) | 121 |
| `Invoice Discount Value` | Decimal |  | Fatura iskontosu değeri | 122 |
| `Prepayment No. Series` | Code | 20 | Ön ödeme numara serisi | 131 |
| `Prepayment Invoice` | Boolean |  | Ön ödeme faturası | 136 |
| `Prepayment Order No.` | Code | 20 | Ön ödemenin sipariş numarası | 137 |
| `Quote No.` | Code | 20 | Teklif numarası | 151 |
| `Company Bank Account Code` | Code | 20 | Şirketin banka hesabı kodu | 163 |
| `Alt. VAT Registration No.` | Boolean |  | Alternatif vergi numarası kullanılıyor | 166 |
| `Alt. Gen. Bus Posting Group` | Boolean |  | Alternatif genel iş muhasebe grubu kullanılıyor | 167 |
| `Alt. VAT Bus Posting Group` | Boolean |  | Alternatif KDV iş muhasebe grubu kullanılıyor | 168 |
| `Sell-to Phone No.` | Text | 30 | Sipariş müşterisi: telefon | 171 |
| `Sell-to E-Mail` | Text | 80 | Sipariş müşterisi: e-posta | 172 |
| `VAT Reporting Date` | Date |  | KDV raporlama tarihi | 179 |
| `Payment Reference` | Code | 50 | Ödeme referansı | 180 |
| `Last Email Sent Time` | DateTime |  | Son e-posta gönderim zamanı; FlowField, SQL'de yok, kaynağı Email Related Record | 185 |
| `Last Email Sent Message Id` | Guid |  | Son e-postanın mesaj numarası; FlowField, SQL'de yok, kaynağı Email Related Record | 186 |
| `Work Description` | Blob |  | İş açıklaması | 200 |
| `Ship-to Phone No.` | Text | 30 | Sevk adresi: telefon | 210 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Payment Service Set ID` | Integer |  | Ödeme hizmeti kümesi numarası | 600 |
| `Document Exchange Identifier` | Text | 50 | Belge alışverişi tanımlayıcısı | 710 |
| `Document Exchange Status` | Enum |  | Belge alışverişi durumu (0 Gönderilmedi, 1 Belge alışverişi hizmetine gönderildi, 2 Alıcıya teslim edildi, 3 Teslim edilemedi, 4 Alıcı bağlantısı bekliyor) | 711 |
| `Doc. Exch. Original Identifier` | Text | 50 | Belge alışverişi özgün tanımlayıcısı | 712 |
| `Coupled to Dataverse` | Boolean |  | Dataverse ile eşlendi; FlowField, SQL'de yok, kaynağı CRM Integration Record | 721 |
| `Direct Debit Mandate ID` | Code | 35 | Otomatik tahsilat talimatı numarası | 1200 |
| `Closed` | Boolean |  | Kapandı; FlowField, SQL'de yok, kaynağı Cust. Ledger Entry | 1302 |
| `Remaining Amount` | Decimal |  | Kalan tutar; FlowField, SQL'de yok, kaynağı Detailed Cust. Ledg. Entry | 1303 |
| `Cust. Ledger Entry No.` | Integer |  | Müşteri hareketi numarası | 1304 |
| `Invoice Discount Amount` | Decimal |  | Fatura iskontosu tutarı; FlowField, SQL'de yok, kaynağı Sales Invoice Line | 1305 |
| `Cancelled` | Boolean |  | İptal edildi; FlowField, SQL'de yok, kaynağı Cancelled Document | 1310 |
| `Corrective` | Boolean |  | Düzeltme belgesi; FlowField, SQL'de yok, kaynağı Cancelled Document | 1311 |
| `Reversed` | Boolean |  | Ters kaydı yapıldı; FlowField, SQL'de yok, kaynağı Cust. Ledger Entry | 1312 |
| `Dispute Status` | Code | 10 | Uyuşmazlık durumu | 1340 |
| `Promised Pay Date` | Date |  | Söz verilen ödeme tarihi | 1341 |
| `Campaign No.` | Code | 20 | Kampanya numarası | 5050 |
| `Sell-to Contact No.` | Code | 20 | Siparişi veren ilgili kişi numarası | 5052 |
| `Bill-to Contact No.` | Code | 20 | Fatura kesilen ilgili kişi numarası | 5053 |
| `Opportunity No.` | Code | 20 | Fırsat numarası | 5055 |
| `Responsibility Center` | Code | 10 | Sorumluluk merkezi | 5700 |
| `Shipping Agent Service Code` | Code | 10 | Nakliyeci hizmet kodu | 5794 |
| `Price Calculation Method` | Enum |  | Fiyat hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7000 |
| `Allow Line Disc.` | Boolean |  | Satır iskontosuna izin ver | 7001 |
| `Get Shipment Used` | Boolean |  | Sevkiyat satırı getirme kullanıldı | 7200 |
| `Draft Invoice SystemId` | Guid |  | Taslak faturanın SystemId değeri | 8001 |
| `Dispute Status Id` | Guid |  | Uyuşmazlık durumu kaydı | 8010 |
| `QR Code Image` | MediaSet |  | Karekod resmi; E-Document Core eklentisi | 6165 |
| `QR Code Base64` | Blob |  | Karekod (Base64 metin); E-Document Core eklentisi | 6166 |
| `Shpfy Order Id` | BigInteger |  | Shopify sipariş kimliği; Shopify Connector eklentisi | 30100 |
| `Shpfy Order No.` | Code | 50 | Shopify sipariş numarası; Shopify Connector eklentisi | 30101 |
| `Recurring Billing` | Boolean |  | Abonelik faturalamasından oluştu; Subscription Billing eklentisi | 8051 |
| `Sub. Contract Detail Overview` | Enum |  | Faturaya eklenen sözleşme dökümü (0 Yok, 1 Fiyatsız, 2 Tam); Subscription Billing eklentisi | 8052 |
| `Auto Contract Billing` | Boolean |  | Sözleşmeleri otomatik faturalama yetkisi; Subscription Billing eklentisi | 8053 |
| `Sustainability Lines Exist` | Boolean |  | Sürdürülebilirlik satırı var; FlowField, SQL'de yok, kaynağı Sales Invoice Line; Sustainability eklentisi | 6210 |
| `Total CO2e` | Decimal |  | Toplam CO2 eşdeğeri; FlowField, SQL'de yok, kaynağı Sustainability Value Entry; Sustainability eklentisi | 6211 |
| `Applicable For Serv. Decl.` | Boolean |  | Hizmet beyanına girer; Service Declaration eklentisi | 5010 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Bill-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Code ile eşleşir; Customer No. = Sell-to Customer No. |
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
| `Sell-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir |
| `Bill-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir |
| `Bill-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Sell-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir |
| `Sell-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Ship-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Code ile eşleşir |
| `Area` | [`Area`](20-genel.md#area) | Code ile eşleşir |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Code ile eşleşir |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Code ile eşleşir |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Code ile eşleşir |
| `Pre-Assigned No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Order No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `Prepayment No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Company Bank Account Code` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Currency Code = Currency Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Direct Debit Mandate ID` | [`SEPA Direct Debit Mandate`](04-banka-odeme.md#sepa-direct-debit-mandate) | ID ile eşleşir; Customer No. = Bill-to Customer No. |
| `Cust. Ledger Entry No.` | [`Cust. Ledger Entry`](02-musteri.md#cust-ledger-entry) | Entry No. ile eşleşir |
| `Campaign No.` | [`Campaign`](16-crm.md#campaign) | No. ile eşleşir |
| `Sell-to Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Bill-to Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Opportunity No.` | [`Opportunity`](16-crm.md#opportunity) | No. ile eşleşir |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Code ile eşleşir; Shipping Agent Code = Shipping Agent Code |

## Sales Invoice Line

Kaydedilmiş satış faturası satırları

> Tablo numarası 113. SQL adı: Business Central'da `[ŞİRKET ADI$Sales Invoice Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Sales Invoice Line]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Shopify Connector `$ec255f57-31d0-4ca2-b751-f2fa7c745abb`; Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`; Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Expense Agent `$66efe10c-8033-403b-a86d-77c0887178ba`; Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`; Automatic Account Codes `$639580c8-7356-11ed-a1eb-0242ac120002`.

**Birincil anahtar:** `Document No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Sell-to Customer No.` | Code | 20 | Siparişi veren müşteri numarası | 2 |
| `Document No.` | Code | 20 | Belge numarası | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Type` | Enum |  | Tür (0 boş, 1 Ana hesap, 2 Stok, 3 Kaynak, 4 Duran varlık, 5 Ek maliyet, 10 Dağıtım hesabı, 8000 Abonelik) | 5 |
| `No.` | Code | 20 | Stok, hesap veya kaynak numarası (Type alanına göre) | 6 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 7 |
| `Posting Group` | Code | 20 | Muhasebe grubu | 8 |
| `Shipment Date` | Date |  | Sevk tarihi | 10 |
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
| `Work Type Code` | Code | 10 | İş türü kodu | 52 |
| `Shipment No.` | Code | 20 | Sevkiyat numarası | 63 |
| `Shipment Line No.` | Integer |  | Sevkiyat satır numarası | 64 |
| `Order No.` | Code | 20 | Sipariş numarası | 65 |
| `Order Line No.` | Integer |  | Sipariş satır numarası | 66 |
| `Bill-to Customer No.` | Code | 20 | Fatura kesilen müşteri numarası | 68 |
| `Inv. Discount Amount` | Decimal |  | Fatura iskontosu tutarı | 69 |
| `Drop Shipment` | Boolean |  | Doğrudan sevkiyat (satıcıdan müşteriye) | 73 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 74 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 75 |
| `VAT Calculation Type` | Enum |  | KDV hesaplama türü (0 Normal KDV, 1 Sorumlu sıfatıyla KDV, 2 Tamamı KDV, 3 Satış vergisi, 4 KDV'ye tabi değil) | 77 |
| `Transaction Type` | Code | 10 | İşlem türü (Intrastat) | 78 |
| `Transport Method` | Code | 10 | Taşıma yöntemi (Intrastat) | 79 |
| `Attached to Line No.` | Integer |  | Bağlı olduğu satır numarası | 80 |
| `Exit Point` | Code | 10 | Çıkış noktası | 81 |
| `Area` | Code | 10 | Alan (Intrastat) | 82 |
| `Transaction Specification` | Code | 10 | İşlem ayrıntısı (Intrastat) | 83 |
| `Tax Category` | Code | 10 | Vergi kategorisi | 84 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 85 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi | 86 |
| `Tax Group Code` | Code | 20 | Satış vergisi grubu kodu | 87 |
| `VAT Clause Code` | Code | 20 | KDV açıklama maddesi kodu | 88 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 89 |
| `VAT Prod. Posting Group` | Code | 20 | KDV ürün muhasebe grubu | 90 |
| `Blanket Order No.` | Code | 20 | Çerçeve sipariş numarası | 97 |
| `Blanket Order Line No.` | Integer |  | Çerçeve sipariş satır numarası | 98 |
| `VAT Base Amount` | Decimal |  | KDV matrahı | 99 |
| `Unit Cost` | Decimal |  | Birim maliyet | 100 |
| `System-Created Entry` | Boolean |  | Sistem tarafından oluşturuldu | 101 |
| `Line Amount` | Decimal |  | Satır tutarı | 103 |
| `VAT Difference` | Decimal |  | KDV farkı | 104 |
| `VAT Identifier` | Code | 20 | KDV tanımlayıcısı | 106 |
| `IC Partner Ref. Type` | Enum |  | Şirketler arası ortağın referans türü (0 boş, 1 Ana hesap, 2 Stok, 5 Ek maliyet, 6 Çapraz referans, 7 Ortak stok numarası, 8 Satıcının ürün numarası) | 107 |
| `IC Partner Reference` | Code | 20 | Şirketler arası ortağın referansı | 108 |
| `Prepayment Line` | Boolean |  | Ön ödeme satırı | 123 |
| `IC Partner Code` | Code | 20 | Şirketler arası ortak kodu | 130 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 131 |
| `IC Item Reference No.` | Code | 50 | Şirketler arası ürün referans numarası | 138 |
| `Pmt. Discount Amount` | Decimal |  | Peşin iskontosu tutarı | 145 |
| `Line Discount Calculation` | Option |  | Satır iskontosu hesaplama türü (0 Yok, 1 Yüzde, 2 Tutar) | 180 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Job Task No.` | Code | 20 | Proje görevi numarası | 1001 |
| `Job Contract Entry No.` | Integer |  | Proje sözleşme kaydı numarası | 1002 |
| `Deferral Code` | Code | 10 | Erteleme şablonu kodu | 1700 |
| `Allocation Account No.` | Code | 20 | Dağıtım hesabı numarası | 2678 |
| `Alloc. Sales Line SystemId` | Guid |  | Dağıtılan satış satırının SystemId değeri | 2679 |
| `Variant Code` | Code | 10 | Varyant kodu | 5402 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 5403 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 5404 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 5407 |
| `Quantity (Base)` | Decimal |  | Miktar (temel birimde) | 5415 |
| `FA Posting Date` | Date |  | Duran varlık kayıt tarihi | 5600 |
| `Depreciation Book Code` | Code | 10 | Amortisman defteri kodu | 5602 |
| `Depr. until FA Posting Date` | Boolean |  | Kayıt tarihine kadar amortisman ayır | 5605 |
| `Duplicate in Depreciation Book` | Code | 10 | Kopyalanacak amortisman defteri | 5612 |
| `Use Duplication List` | Boolean |  | Kopyalama listesini kullan | 5613 |
| `Responsibility Center` | Code | 10 | Sorumluluk merkezi | 5700 |
| `Item Category Code` | Code | 20 | Stok kategorisi kodu | 5709 |
| `Nonstock` | Boolean |  | Katalog ürünü | 5710 |
| `Purchasing Code` | Code | 10 | Satınalma kodu | 5711 |
| `Item Reference No.` | Code | 50 | Ürün referans numarası | 5725 |
| `Item Reference Unit of Measure` | Code | 10 | Ürün referansının ölçü birimi | 5726 |
| `Item Reference Type` | Enum |  | Ürün referansı türü (0 boş, 1 Müşteri, 2 Satıcı, 3 Barkod) | 5727 |
| `Item Reference Type No.` | Code | 30 | Ürün referansı türünün numarası | 5728 |
| `Appl.-from Item Entry` | Integer |  | Kaynak stok hareketi numarası (iadede maliyet için) | 5811 |
| `Return Reason Code` | Code | 10 | İade nedeni kodu | 6608 |
| `Price Calculation Method` | Enum |  | Fiyat hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7000 |
| `Allow Line Disc.` | Boolean |  | Satır iskontosuna izin ver | 7001 |
| `Customer Disc. Group` | Code | 20 | Müşteri iskonto grubu | 7002 |
| `Price description` | Text | 80 | Fiyat açıklaması | 7004 |
| `Sell-to Customer Name` | Text | 100 | Sipariş müşterisi: müşteri adı; FlowField, SQL'de yok, kaynağı Customer | 7012 |
| `Shpfy Order Line Id` | BigInteger |  | Shopify sipariş satırı kimliği; Shopify Connector eklentisi | 30100 |
| `Shpfy Order No.` | Code | 50 | Shopify sipariş numarası; Shopify Connector eklentisi | 30101 |
| `Subscription Contract No.` | Code | 20 | Abonelik sözleşmesi numarası; Subscription Billing eklentisi | 8051 |
| `Subscription Contract Line No.` | Integer |  | Abonelik sözleşmesi satır numarası; Subscription Billing eklentisi | 8052 |
| `Recurring Billing from` | Date |  | Faturalanan dönemin başı; Subscription Billing eklentisi | 8053 |
| `Recurring Billing to` | Date |  | Faturalanan dönemin sonu; Subscription Billing eklentisi | 8054 |
| `Discount` | Boolean |  | İskonto satırı; Subscription Billing eklentisi | 8058 |
| `Sust. Account No.` | Code | 20 | Sürdürülebilirlik hesabı numarası; Sustainability eklentisi | 6210 |
| `Sust. Account Name` | Text | 100 | Sürdürülebilirlik hesabı adı; Sustainability eklentisi | 6211 |
| `Sust. Account Category` | Code | 20 | Sürdürülebilirlik hesabı kategorisi; Sustainability eklentisi | 6212 |
| `Sust. Account Subcategory` | Code | 20 | Sürdürülebilirlik hesabı alt kategorisi; Sustainability eklentisi | 6213 |
| `CO2e per Unit` | Decimal |  | Birim başına CO2 eşdeğeri; Sustainability eklentisi | 6214 |
| `Total CO2e` | Decimal |  | Toplam CO2 eşdeğeri; Sustainability eklentisi | 6215 |
| `EPR Fee per Unit` | Decimal |  | Birim başına üretici sorumluluğu ücreti; Sustainability eklentisi | 6217 |
| `Total EPR Fee` | Decimal |  | Toplam üretici sorumluluğu ücreti; Sustainability eklentisi | 6218 |
| `EPR Reported` | Boolean |  | Üretici sorumluluğu bildirimine girdi; Sustainability eklentisi | 6250 |
| `Posted Exp. Report No.` | Code | 20 | Kaydedilmiş masraf raporu numarası; Expense Agent eklentisi | 6900 |
| `Posted Exp. Report Line No.` | Integer |  | Kaydedilmiş masraf raporu satır numarası; Expense Agent eklentisi | 6901 |
| `Service Transaction Type Code` | Code | 20 | Hizmet işlem türü kodu; Service Declaration eklentisi | 5010 |
| `Applicable For Serv. Decl.` | Boolean |  | Hizmet beyanına girer; Service Declaration eklentisi | 5011 |
| `Automatic Account Group` | Code | 10 | Otomatik hesap dağıtımı grubu; Automatic Account Codes eklentisi | 4850 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Document No.` | [`Sales Invoice Header`](#sales-invoice-header) | No. ile eşleşir |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Type = G/L Account iken |
| `No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Type = Item iken |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir; Type = Resource iken |
| `No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir; Type = Fixed Asset iken |
| `No.` | [`Item Charge`](08-stok.md#item-charge) | No. ile eşleşir; Type = Charge (Item) iken |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Posting Group` | [`Inventory Posting Group`](08-stok.md#inventory-posting-group) | Code ile eşleşir; Type = Item iken |
| `Posting Group` | [`FA Posting Group`](13-duran-varlik.md#fa-posting-group) | Code ile eşleşir; Type = Fixed Asset iken |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Code ile eşleşir |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | No. ile eşleşir |
| `Work Type Code` | [`Work Type`](12-proje-kaynak.md#work-type) | Code ile eşleşir |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Code ile eşleşir |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Code ile eşleşir |
| `Attached to Line No.` | [`Sales Invoice Line`](#sales-invoice-line) | Line No. ile eşleşir; Document No. = Document No. |
| `Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Code ile eşleşir |
| `Area` | [`Area`](20-genel.md#area) | Code ile eşleşir |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Code ile eşleşir |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Code ile eşleşir |
| `VAT Clause Code` | [`VAT Clause`](17-kdv-vergi.md#vat-clause) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Code ile eşleşir |
| `Blanket Order No.` | [`Sales Header`](#sales-header) | No. ile eşleşir |
| `Blanket Order Line No.` | [`Sales Line`](#sales-line) | Line No. ile eşleşir; Document No. = Blanket Order No. |
| `IC Partner Code` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Job Task No. ile eşleşir; Job No. = Job No. |
| `Deferral Code` | [`Deferral Template`](01-finans.md#deferral-template) | Deferral Code ile eşleşir |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code; Item Filter = No.; Variant Filter = Variant Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Depreciation Book Code` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Code ile eşleşir |
| `Duplicate in Depreciation Book` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Code ile eşleşir |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Item Category Code` | [`Item Category`](08-stok.md#item-category) | Code ile eşleşir; Type = Item iken |
| `Purchasing Code` | [`Purchasing`](08-stok.md#purchasing) | Code ile eşleşir |
| `Item Reference Unit of Measure` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Return Reason Code` | [`Return Reason`](20-genel.md#return-reason) | Code ile eşleşir |
| `Customer Disc. Group` | [`Customer Discount Group`](07-fiyat.md#customer-discount-group) | Code ile eşleşir |
| `Subscription Contract No.` | [`Customer Subscription Contract`](25-abonelik.md#customer-subscription-contract) | No. ile eşleşir |
| `Subscription Contract Line No.` | [`Cust. Sub. Contract Line`](25-abonelik.md#cust-sub-contract-line) | Line No. ile eşleşir; Subscription Contract No. = Subscription Contract No. |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | No. ile eşleşir |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Code ile eşleşir |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Code ile eşleşir; Category Code = Sust. Account Category |
| `Posted Exp. Report No.` | [`Expense Report Header`](28-masraf.md#expense-report-header) | No. ile eşleşir |
| `Service Transaction Type Code` | [`Service Transaction Type`](29-diger-eklentiler.md#service-transaction-type) | Code ile eşleşir |
| `Automatic Account Group` | [`Automatic Account Header`](29-diger-eklentiler.md#automatic-account-header) | No. ile eşleşir |

## Sales Cr.Memo Header

Kaydedilmiş satış alacak dekontu (iade faturası) başlıkları

> Tablo numarası 114. SQL adı: Business Central'da `[ŞİRKET ADI$Sales Cr_Memo Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Sales Cr_Memo Header]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: E-Document Core `$e1d97edc-c239-46b4-8d84-6368bdf67c8b`; Shopify Connector `$ec255f57-31d0-4ca2-b751-f2fa7c745abb`; Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`; Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`; E-Document Connector - Avalara `$f35c56a6-7c5f-4dbe-89c4-fef5145d00f4`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Sell-to Customer No.` | Code | 20 | Siparişi veren müşteri numarası | 2 |
| `No.` | Code | 20 | Alacak dekontu numarası | 3 |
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
| `Shipment Date` | Date |  | Sevk tarihi | 21 |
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
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Sales Comment Line | 46 |
| `No. Printed` | Integer |  | Yazdırılma sayısı | 47 |
| `On Hold` | Code | 3 | Beklemede işareti | 51 |
| `Applies-to Doc. Type` | Enum |  | Kapatılacak belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 52 |
| `Applies-to Doc. No.` | Code | 20 | Kapatılacak belge numarası | 53 |
| `Bal. Account No.` | Code | 20 | Karşı hesap numarası | 55 |
| `Amount` | Decimal |  | Tutar; FlowField, SQL'de yok, kaynağı Sales Cr.Memo Line | 60 |
| `Amount Including VAT` | Decimal |  | KDV dahil tutar; FlowField, SQL'de yok, kaynağı Sales Cr.Memo Line | 61 |
| `VAT Registration No.` | Text | 20 | Vergi kimlik numarası (KDV sicil no) | 70 |
| `Registration Number` | Text | 50 | Sicil numarası | 72 |
| `Reason Code` | Code | 10 | Neden kodu | 73 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 74 |
| `EU 3-Party Trade` | Boolean |  | AB üçlü ticareti | 75 |
| `Transaction Type` | Code | 10 | İşlem türü (Intrastat) | 76 |
| `Transport Method` | Code | 10 | Taşıma yöntemi (Intrastat) | 77 |
| `VAT Country/Region Code` | Code | 10 | KDV ülke/bölge kodu | 78 |
| `Sell-to Customer Name` | Text | 100 | Sipariş müşterisi: müşteri adı | 79 |
| `Sell-to Customer Name 2` | Text | 50 | Sipariş müşterisi: müşteri adının devamı | 80 |
| `Sell-to Address` | Text | 100 | Sipariş müşterisi: adres | 81 |
| `Sell-to Address 2` | Text | 50 | Sipariş müşterisi: adresin devamı | 82 |
| `Sell-to City` | Text | 30 | Sipariş müşterisi: il/ilçe | 83 |
| `Sell-to Contact` | Text | 100 | Sipariş müşterisi: ilgili kişi | 84 |
| `Bill-to Post Code` | Code | 20 | Fatura müşterisi: posta kodu | 85 |
| `Bill-to County` | Text | 30 | Fatura müşterisi: bölge/eyalet | 86 |
| `Bill-to Country/Region Code` | Code | 10 | Fatura müşterisi: ülke/bölge kodu | 87 |
| `Sell-to Post Code` | Code | 20 | Sipariş müşterisi: posta kodu | 88 |
| `Sell-to County` | Text | 30 | Sipariş müşterisi: bölge/eyalet | 89 |
| `Sell-to Country/Region Code` | Code | 10 | Sipariş müşterisi: ülke/bölge kodu | 90 |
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
| `Package Tracking No.` | Text | 50 | Kargo takip numarası | 106 |
| `Pre-Assigned No. Series` | Code | 20 | Taslak belgenin numara serisi | 107 |
| `No. Series` | Code | 20 | Numara serisi | 108 |
| `Pre-Assigned No.` | Code | 20 | Taslak belge numarası | 111 |
| `User ID` | Code | 50 | Kullanıcı | 112 |
| `Source Code` | Code | 10 | Kaynak kodu | 113 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 114 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi | 115 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 116 |
| `VAT Base Discount %` | Decimal |  | KDV matrahı iskontosu (%) | 119 |
| `Prepmt. Cr. Memo No. Series` | Code | 20 | Ön ödeme alacak dekontu numara serisi | 134 |
| `Prepayment Credit Memo` | Boolean |  | Ön ödeme alacak dekontu | 136 |
| `Prepayment Order No.` | Code | 20 | Ön ödemenin sipariş numarası | 137 |
| `Company Bank Account Code` | Code | 20 | Şirketin banka hesabı kodu | 163 |
| `Alt. VAT Registration No.` | Boolean |  | Alternatif vergi numarası kullanılıyor | 166 |
| `Alt. Gen. Bus Posting Group` | Boolean |  | Alternatif genel iş muhasebe grubu kullanılıyor | 167 |
| `Alt. VAT Bus Posting Group` | Boolean |  | Alternatif KDV iş muhasebe grubu kullanılıyor | 168 |
| `Sell-to Phone No.` | Text | 30 | Sipariş müşterisi: telefon | 171 |
| `Sell-to E-Mail` | Text | 80 | Sipariş müşterisi: e-posta | 172 |
| `VAT Reporting Date` | Date |  | KDV raporlama tarihi | 179 |
| `Rcvd.-from Count./Region Code` | Code | 10 | Teslim alınan ülke/bölge kodu | 181 |
| `Work Description` | Blob |  | İş açıklaması | 200 |
| `Ship-to Phone No.` | Text | 30 | Sevk adresi: telefon | 210 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Document Exchange Identifier` | Text | 50 | Belge alışverişi tanımlayıcısı | 710 |
| `Document Exchange Status` | Enum |  | Belge alışverişi durumu (0 Gönderilmedi, 1 Belge alışverişi hizmetine gönderildi, 2 Alıcıya teslim edildi, 3 Teslim edilemedi, 4 Alıcı bağlantısı bekliyor) | 711 |
| `Doc. Exch. Original Identifier` | Text | 50 | Belge alışverişi özgün tanımlayıcısı | 712 |
| `Paid` | Boolean |  | Ödendi; FlowField, SQL'de yok, kaynağı Cust. Ledger Entry | 1302 |
| `Remaining Amount` | Decimal |  | Kalan tutar; FlowField, SQL'de yok, kaynağı Detailed Cust. Ledg. Entry | 1303 |
| `Cust. Ledger Entry No.` | Integer |  | Müşteri hareketi numarası | 1304 |
| `Invoice Discount Amount` | Decimal |  | Fatura iskontosu tutarı; FlowField, SQL'de yok, kaynağı Sales Cr.Memo Line | 1305 |
| `Cancelled` | Boolean |  | İptal edildi; FlowField, SQL'de yok, kaynağı Cancelled Document | 1310 |
| `Corrective` | Boolean |  | Düzeltme belgesi; FlowField, SQL'de yok, kaynağı Cancelled Document | 1311 |
| `Campaign No.` | Code | 20 | Kampanya numarası | 5050 |
| `Sell-to Contact No.` | Code | 20 | Siparişi veren ilgili kişi numarası | 5052 |
| `Bill-to Contact No.` | Code | 20 | Fatura kesilen ilgili kişi numarası | 5053 |
| `Opportunity No.` | Code | 20 | Fırsat numarası | 5055 |
| `Responsibility Center` | Code | 10 | Sorumluluk merkezi | 5700 |
| `Shipping Agent Service Code` | Code | 10 | Nakliyeci hizmet kodu | 5794 |
| `Return Order No.` | Code | 20 | İade siparişi numarası | 6601 |
| `Return Order No. Series` | Code | 20 | İade siparişi numara serisi | 6602 |
| `Price Calculation Method` | Enum |  | Fiyat hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7000 |
| `Allow Line Disc.` | Boolean |  | Satır iskontosuna izin ver | 7001 |
| `Get Return Receipt Used` | Boolean |  | İade girişi satırı getirme kullanıldı | 7200 |
| `Draft Cr. Memo SystemId` | Guid |  | Taslak alacak dekontunun SystemId değeri | 8001 |
| `QR Code Image` | MediaSet |  | Karekod resmi; E-Document Core eklentisi | 6167 |
| `QR Code Base64` | Blob |  | Karekod (Base64 metin); E-Document Core eklentisi | 6168 |
| `Shpfy Refund Id` | BigInteger |  | Shopify geri ödeme kimliği; Shopify Connector eklentisi | 30103 |
| `Recurring Billing` | Boolean |  | Abonelik faturalamasından oluştu; Subscription Billing eklentisi | 8051 |
| `Sub. Contract Detail Overview` | Enum |  | Faturaya eklenen sözleşme dökümü (0 Yok, 1 Fiyatsız, 2 Tam); Subscription Billing eklentisi | 8052 |
| `Auto Contract Billing` | Boolean |  | Sözleşmeleri otomatik faturalama yetkisi; Subscription Billing eklentisi | 8053 |
| `Sustainability Lines Exist` | Boolean |  | Sürdürülebilirlik satırı var; FlowField, SQL'de yok, kaynağı Sales Cr.Memo Line; Sustainability eklentisi | 6210 |
| `Total CO2e` | Decimal |  | Toplam CO2 eşdeğeri; FlowField, SQL'de yok, kaynağı Sustainability Value Entry; Sustainability eklentisi | 6211 |
| `Applicable For Serv. Decl.` | Boolean |  | Hizmet beyanına girer; Service Declaration eklentisi | 5010 |
| `Avalara Doc. ID` | Text | 50 | Avalara belge kimliği; E-Document Connector - Avalara eklentisi | 6370 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Bill-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Code ile eşleşir; Customer No. = Sell-to Customer No. |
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
| `Sell-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir |
| `Bill-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir |
| `Bill-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Sell-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir |
| `Sell-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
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
| `Prepmt. Cr. Memo No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Company Bank Account Code` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Currency Code = Currency Code |
| `Rcvd.-from Count./Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Cust. Ledger Entry No.` | [`Cust. Ledger Entry`](02-musteri.md#cust-ledger-entry) | Entry No. ile eşleşir |
| `Campaign No.` | [`Campaign`](16-crm.md#campaign) | No. ile eşleşir |
| `Sell-to Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Bill-to Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Opportunity No.` | [`Opportunity`](16-crm.md#opportunity) | No. ile eşleşir |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Code ile eşleşir; Shipping Agent Code = Shipping Agent Code |
| `Return Order No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Shpfy Refund Id` | [`Shpfy Refund Header`](24-shopify.md#shpfy-refund-header) | Refund Id ile eşleşir |

## Sales Cr.Memo Line

Kaydedilmiş satış alacak dekontu (iade faturası) satırları

> Tablo numarası 115. SQL adı: Business Central'da `[ŞİRKET ADI$Sales Cr_Memo Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Sales Cr_Memo Line]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Shopify Connector `$ec255f57-31d0-4ca2-b751-f2fa7c745abb`; Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`; Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`; Automatic Account Codes `$639580c8-7356-11ed-a1eb-0242ac120002`.

**Birincil anahtar:** `Document No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Sell-to Customer No.` | Code | 20 | Siparişi veren müşteri numarası | 2 |
| `Document No.` | Code | 20 | Belge numarası | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Type` | Enum |  | Tür (0 boş, 1 Ana hesap, 2 Stok, 3 Kaynak, 4 Duran varlık, 5 Ek maliyet, 10 Dağıtım hesabı, 8000 Abonelik) | 5 |
| `No.` | Code | 20 | Stok, hesap veya kaynak numarası (Type alanına göre) | 6 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 7 |
| `Posting Group` | Code | 20 | Muhasebe grubu | 8 |
| `Shipment Date` | Date |  | Sevk tarihi | 10 |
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
| `Work Type Code` | Code | 10 | İş türü kodu | 52 |
| `Order No.` | Code | 20 | Sipariş numarası | 65 |
| `Order Line No.` | Integer |  | Sipariş satır numarası | 66 |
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
| `Tax Category` | Code | 10 | Vergi kategorisi | 84 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 85 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi | 86 |
| `Tax Group Code` | Code | 20 | Satış vergisi grubu kodu | 87 |
| `VAT Clause Code` | Code | 20 | KDV açıklama maddesi kodu | 88 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 89 |
| `VAT Prod. Posting Group` | Code | 20 | KDV ürün muhasebe grubu | 90 |
| `Blanket Order No.` | Code | 20 | Çerçeve sipariş numarası | 97 |
| `Blanket Order Line No.` | Integer |  | Çerçeve sipariş satır numarası | 98 |
| `VAT Base Amount` | Decimal |  | KDV matrahı | 99 |
| `Unit Cost` | Decimal |  | Birim maliyet | 100 |
| `System-Created Entry` | Boolean |  | Sistem tarafından oluşturuldu | 101 |
| `Line Amount` | Decimal |  | Satır tutarı | 103 |
| `VAT Difference` | Decimal |  | KDV farkı | 104 |
| `VAT Identifier` | Code | 20 | KDV tanımlayıcısı | 106 |
| `IC Partner Ref. Type` | Enum |  | Şirketler arası ortağın referans türü (0 boş, 1 Ana hesap, 2 Stok, 5 Ek maliyet, 6 Çapraz referans, 7 Ortak stok numarası, 8 Satıcının ürün numarası) | 107 |
| `IC Partner Reference` | Code | 20 | Şirketler arası ortağın referansı | 108 |
| `Prepayment Line` | Boolean |  | Ön ödeme satırı | 123 |
| `IC Partner Code` | Code | 20 | Şirketler arası ortak kodu | 130 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 131 |
| `IC Item Reference No.` | Code | 50 | Şirketler arası ürün referans numarası | 138 |
| `Pmt. Discount Amount` | Decimal |  | Peşin iskontosu tutarı | 145 |
| `Line Discount Calculation` | Option |  | Satır iskontosu hesaplama türü (0 Yok, 1 Yüzde, 2 Tutar) | 180 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Job Task No.` | Code | 20 | Proje görevi numarası | 1001 |
| `Job Contract Entry No.` | Integer |  | Proje sözleşme kaydı numarası | 1002 |
| `Deferral Code` | Code | 10 | Erteleme şablonu kodu | 1700 |
| `Variant Code` | Code | 10 | Varyant kodu | 5402 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 5403 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 5404 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 5407 |
| `Quantity (Base)` | Decimal |  | Miktar (temel birimde) | 5415 |
| `FA Posting Date` | Date |  | Duran varlık kayıt tarihi | 5600 |
| `Depreciation Book Code` | Code | 10 | Amortisman defteri kodu | 5602 |
| `Depr. until FA Posting Date` | Boolean |  | Kayıt tarihine kadar amortisman ayır | 5605 |
| `Duplicate in Depreciation Book` | Code | 10 | Kopyalanacak amortisman defteri | 5612 |
| `Use Duplication List` | Boolean |  | Kopyalama listesini kullan | 5613 |
| `Responsibility Center` | Code | 10 | Sorumluluk merkezi | 5700 |
| `Item Category Code` | Code | 20 | Stok kategorisi kodu | 5709 |
| `Nonstock` | Boolean |  | Katalog ürünü | 5710 |
| `Purchasing Code` | Code | 10 | Satınalma kodu | 5711 |
| `Item Reference No.` | Code | 50 | Ürün referans numarası | 5725 |
| `Item Reference Unit of Measure` | Code | 10 | Ürün referansının ölçü birimi | 5726 |
| `Item Reference Type` | Enum |  | Ürün referansı türü (0 boş, 1 Müşteri, 2 Satıcı, 3 Barkod) | 5727 |
| `Item Reference Type No.` | Code | 30 | Ürün referansı türünün numarası | 5728 |
| `Appl.-from Item Entry` | Integer |  | Kaynak stok hareketi numarası (iadede maliyet için) | 5811 |
| `Return Receipt No.` | Code | 20 | İade girişi numarası | 6600 |
| `Return Receipt Line No.` | Integer |  | İade girişi satır numarası | 6601 |
| `Return Reason Code` | Code | 10 | İade nedeni kodu | 6608 |
| `Price Calculation Method` | Enum |  | Fiyat hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7000 |
| `Allow Line Disc.` | Boolean |  | Satır iskontosuna izin ver | 7001 |
| `Customer Disc. Group` | Code | 20 | Müşteri iskonto grubu | 7002 |
| `Sell-to Customer Name` | Text | 100 | Sipariş müşterisi: müşteri adı; FlowField, SQL'de yok, kaynağı Customer | 7012 |
| `Shpfy Refund Id` | BigInteger |  | Shopify geri ödeme kimliği; Shopify Connector eklentisi | 30103 |
| `Shpfy Refund Line Id` | BigInteger |  | Shopify geri ödeme satırı kimliği; Shopify Connector eklentisi | 30104 |
| `Subscription Contract No.` | Code | 20 | Abonelik sözleşmesi numarası; Subscription Billing eklentisi | 8051 |
| `Subscription Contract Line No.` | Integer |  | Abonelik sözleşmesi satır numarası; Subscription Billing eklentisi | 8052 |
| `Recurring Billing from` | Date |  | Faturalanan dönemin başı; Subscription Billing eklentisi | 8053 |
| `Recurring Billing to` | Date |  | Faturalanan dönemin sonu; Subscription Billing eklentisi | 8054 |
| `Sust. Account No.` | Code | 20 | Sürdürülebilirlik hesabı numarası; Sustainability eklentisi | 6210 |
| `Sust. Account Name` | Text | 100 | Sürdürülebilirlik hesabı adı; Sustainability eklentisi | 6211 |
| `Sust. Account Category` | Code | 20 | Sürdürülebilirlik hesabı kategorisi; Sustainability eklentisi | 6212 |
| `Sust. Account Subcategory` | Code | 20 | Sürdürülebilirlik hesabı alt kategorisi; Sustainability eklentisi | 6213 |
| `CO2e per Unit` | Decimal |  | Birim başına CO2 eşdeğeri; Sustainability eklentisi | 6214 |
| `Total CO2e` | Decimal |  | Toplam CO2 eşdeğeri; Sustainability eklentisi | 6215 |
| `EPR Fee per Unit` | Decimal |  | Birim başına üretici sorumluluğu ücreti; Sustainability eklentisi | 6217 |
| `Total EPR Fee` | Decimal |  | Toplam üretici sorumluluğu ücreti; Sustainability eklentisi | 6218 |
| `Service Transaction Type Code` | Code | 20 | Hizmet işlem türü kodu; Service Declaration eklentisi | 5010 |
| `Applicable For Serv. Decl.` | Boolean |  | Hizmet beyanına girer; Service Declaration eklentisi | 5011 |
| `Automatic Account Group` | Code | 10 | Otomatik hesap dağıtımı grubu; Automatic Account Codes eklentisi | 4850 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Document No.` | [`Sales Cr.Memo Header`](#sales-crmemo-header) | No. ile eşleşir |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Type = G/L Account iken |
| `No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Type = Item iken |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir; Type = Resource iken |
| `No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir; Type = Fixed Asset iken |
| `No.` | [`Item Charge`](08-stok.md#item-charge) | No. ile eşleşir; Type = Charge (Item) iken |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Posting Group` | [`Inventory Posting Group`](08-stok.md#inventory-posting-group) | Code ile eşleşir; Type = Item iken |
| `Posting Group` | [`FA Posting Group`](13-duran-varlik.md#fa-posting-group) | Code ile eşleşir; Type = Fixed Asset iken |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Code ile eşleşir |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | No. ile eşleşir |
| `Work Type Code` | [`Work Type`](12-proje-kaynak.md#work-type) | Code ile eşleşir |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Code ile eşleşir |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Code ile eşleşir |
| `Attached to Line No.` | [`Sales Cr.Memo Line`](#sales-crmemo-line) | Line No. ile eşleşir; Document No. = Document No. |
| `Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Code ile eşleşir |
| `Area` | [`Area`](20-genel.md#area) | Code ile eşleşir |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Code ile eşleşir |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Code ile eşleşir |
| `VAT Clause Code` | [`VAT Clause`](17-kdv-vergi.md#vat-clause) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Code ile eşleşir |
| `Blanket Order No.` | [`Sales Header`](#sales-header) | No. ile eşleşir |
| `Blanket Order Line No.` | [`Sales Line`](#sales-line) | Line No. ile eşleşir; Document No. = Blanket Order No. |
| `IC Partner Code` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Job Task No. ile eşleşir; Job No. = Job No. |
| `Deferral Code` | [`Deferral Template`](01-finans.md#deferral-template) | Deferral Code ile eşleşir |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code; Item Filter = No.; Variant Filter = Variant Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Depreciation Book Code` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Code ile eşleşir |
| `Duplicate in Depreciation Book` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Code ile eşleşir |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Item Category Code` | [`Item Category`](08-stok.md#item-category) | Code ile eşleşir; Type = Item iken |
| `Purchasing Code` | [`Purchasing`](08-stok.md#purchasing) | Code ile eşleşir |
| `Item Reference Unit of Measure` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Return Reason Code` | [`Return Reason`](20-genel.md#return-reason) | Code ile eşleşir |
| `Customer Disc. Group` | [`Customer Discount Group`](07-fiyat.md#customer-discount-group) | Code ile eşleşir |
| `Shpfy Refund Id` | [`Shpfy Refund Header`](24-shopify.md#shpfy-refund-header) | Refund Id ile eşleşir |
| `Subscription Contract No.` | [`Customer Subscription Contract`](25-abonelik.md#customer-subscription-contract) | No. ile eşleşir |
| `Subscription Contract Line No.` | [`Cust. Sub. Contract Line`](25-abonelik.md#cust-sub-contract-line) | Line No. ile eşleşir; Subscription Contract No. = Subscription Contract No. |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | No. ile eşleşir |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Code ile eşleşir |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Code ile eşleşir; Category Code = Sust. Account Category |
| `Service Transaction Type Code` | [`Service Transaction Type`](29-diger-eklentiler.md#service-transaction-type) | Code ile eşleşir |
| `Automatic Account Group` | [`Automatic Account Header`](29-diger-eklentiler.md#automatic-account-header) | No. ile eşleşir |

## Return Receipt Header

Kaydedilmiş müşteri iade girişi başlıkları

> Tablo numarası 6660. SQL adı: Business Central'da `[ŞİRKET ADI$Return Receipt Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Return Receipt Header]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Shopify Connector `$ec255f57-31d0-4ca2-b751-f2fa7c745abb`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Sell-to Customer No.` | Code | 20 | Siparişi veren müşteri numarası | 2 |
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
| `Shipment Date` | Date |  | Sevk tarihi | 21 |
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
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Sales Comment Line | 46 |
| `No. Printed` | Integer |  | Yazdırılma sayısı | 47 |
| `On Hold` | Code | 3 | Beklemede işareti | 51 |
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
| `Sell-to Customer Name` | Text | 100 | Sipariş müşterisi: müşteri adı | 79 |
| `Sell-to Customer Name 2` | Text | 50 | Sipariş müşterisi: müşteri adının devamı | 80 |
| `Sell-to Address` | Text | 100 | Sipariş müşterisi: adres | 81 |
| `Sell-to Address 2` | Text | 50 | Sipariş müşterisi: adresin devamı | 82 |
| `Sell-to City` | Text | 30 | Sipariş müşterisi: il/ilçe | 83 |
| `Sell-to Contact` | Text | 100 | Sipariş müşterisi: ilgili kişi | 84 |
| `Bill-to Post Code` | Code | 20 | Fatura müşterisi: posta kodu | 85 |
| `Bill-to County` | Text | 30 | Fatura müşterisi: bölge/eyalet | 86 |
| `Bill-to Country/Region Code` | Code | 10 | Fatura müşterisi: ülke/bölge kodu | 87 |
| `Sell-to Post Code` | Code | 20 | Sipariş müşterisi: posta kodu | 88 |
| `Sell-to County` | Text | 30 | Sipariş müşterisi: bölge/eyalet | 89 |
| `Sell-to Country/Region Code` | Code | 10 | Sipariş müşterisi: ülke/bölge kodu | 90 |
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
| `Package Tracking No.` | Text | 50 | Kargo takip numarası | 106 |
| `No. Series` | Code | 20 | Numara serisi | 109 |
| `User ID` | Code | 50 | Kullanıcı | 112 |
| `Source Code` | Code | 10 | Kaynak kodu | 113 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 114 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi | 115 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 116 |
| `VAT Base Discount %` | Decimal |  | KDV matrahı iskontosu (%) | 119 |
| `Rcvd.-from Count./Region Code` | Code | 10 | Teslim alınan ülke/bölge kodu | 181 |
| `Ship-to Phone No.` | Text | 30 | Sevk adresi: telefon | 210 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Campaign No.` | Code | 20 | Kampanya numarası | 5050 |
| `Sell-to Contact No.` | Code | 20 | Siparişi veren ilgili kişi numarası | 5052 |
| `Bill-to Contact No.` | Code | 20 | Fatura kesilen ilgili kişi numarası | 5053 |
| `Opportunity No.` | Code | 20 | Fırsat numarası | 5055 |
| `Responsibility Center` | Code | 10 | Sorumluluk merkezi | 5700 |
| `Requested Delivery Date` | Date |  | İstenen teslim tarihi | 5790 |
| `Promised Delivery Date` | Date |  | Söz verilen teslim tarihi | 5791 |
| `Shipping Time` | DateFormula |  | Nakliye süresi | 5792 |
| `Warehouse Handling Time` | DateFormula |  | Depo hazırlık süresi | 5793 |
| `Late Order Shipping` | Boolean |  | Geciken sevkiyat var | 5797 |
| `Return Order No.` | Code | 20 | İade siparişi numarası | 6601 |
| `Return Order No. Series` | Code | 20 | İade siparişi numara serisi | 6602 |
| `Price Calculation Method` | Enum |  | Fiyat hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7000 |
| `Allow Line Disc.` | Boolean |  | Satır iskontosuna izin ver | 7001 |
| `Shpfy Refund Id` | BigInteger |  | Shopify geri ödeme kimliği; Shopify Connector eklentisi | 30103 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Bill-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Bill-to Country/Region Code = '' iken |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Code ile eşleşir; Customer No. = Sell-to Customer No. |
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
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Code ile eşleşir |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Code ile eşleşir |
| `VAT Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Sell-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Sell-to Country/Region Code = '' iken |
| `Bill-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir; Bill-to Country/Region Code = '' iken |
| `Bill-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Sell-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir; Sell-to Country/Region Code = '' iken |
| `Sell-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Ship-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir; Ship-to Country/Region Code = '' iken |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Code ile eşleşir |
| `Area` | [`Area`](20-genel.md#area) | Code ile eşleşir |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Code ile eşleşir |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Code ile eşleşir |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `Rcvd.-from Count./Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Campaign No.` | [`Campaign`](16-crm.md#campaign) | No. ile eşleşir |
| `Sell-to Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Bill-to Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Opportunity No.` | [`Opportunity`](16-crm.md#opportunity) | No. ile eşleşir |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Return Order No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Shpfy Refund Id` | [`Shpfy Refund Header`](24-shopify.md#shpfy-refund-header) | Refund Id ile eşleşir |

## Return Receipt Line

Kaydedilmiş müşteri iade girişi satırları

> Tablo numarası 6661. SQL adı: Business Central'da `[ŞİRKET ADI$Return Receipt Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Return Receipt Line]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Shopify Connector `$ec255f57-31d0-4ca2-b751-f2fa7c745abb`; Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`.

**Birincil anahtar:** `Document No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Sell-to Customer No.` | Code | 20 | Siparişi veren müşteri numarası | 2 |
| `Document No.` | Code | 20 | Belge numarası | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Type` | Enum |  | Tür (0 boş, 1 Ana hesap, 2 Stok, 3 Kaynak, 4 Duran varlık, 5 Ek maliyet, 10 Dağıtım hesabı, 8000 Abonelik) | 5 |
| `No.` | Code | 20 | Numara | 6 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 7 |
| `Posting Group` | Code | 20 | Muhasebe grubu | 8 |
| `Shipment Date` | Date |  | Sevk tarihi | 10 |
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
| `Item Rcpt. Entry No.` | Integer |  | Girişin stok hareketi numarası | 39 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 40 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 41 |
| `Customer Price Group` | Code | 10 | Müşteri fiyat grubu | 42 |
| `Job No.` | Code | 20 | Proje numarası | 45 |
| `Work Type Code` | Code | 10 | İş türü kodu | 52 |
| `Quantity Invoiced` | Decimal |  | Faturalanan miktar | 61 |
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
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi); FlowField, SQL'de yok, kaynağı Return Receipt Header | 91 |
| `Blanket Order No.` | Code | 20 | Çerçeve sipariş numarası | 97 |
| `Blanket Order Line No.` | Integer |  | Çerçeve sipariş satır numarası | 98 |
| `VAT Base Amount` | Decimal |  | KDV matrahı | 99 |
| `Unit Cost` | Decimal |  | Birim maliyet | 100 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 131 |
| `IC Item Reference No.` | Code | 50 | Şirketler arası ürün referans numarası | 138 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Job Task No.` | Code | 20 | Proje görevi numarası | 1001 |
| `Job Contract Entry No.` | Integer |  | Proje sözleşme kaydı numarası | 1002 |
| `Variant Code` | Code | 10 | Varyant kodu | 5402 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 5403 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 5404 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 5407 |
| `Quantity (Base)` | Decimal |  | Miktar (temel birimde) | 5415 |
| `Qty. Invoiced (Base)` | Decimal |  | Faturalanan miktar (temel birimde) | 5461 |
| `FA Posting Date` | Date |  | Duran varlık kayıt tarihi | 5600 |
| `Depreciation Book Code` | Code | 10 | Amortisman defteri kodu | 5602 |
| `Depr. until FA Posting Date` | Boolean |  | Kayıt tarihine kadar amortisman ayır | 5605 |
| `Duplicate in Depreciation Book` | Code | 10 | Kopyalanacak amortisman defteri | 5612 |
| `Use Duplication List` | Boolean |  | Kopyalama listesini kullan | 5613 |
| `Responsibility Center` | Code | 10 | Sorumluluk merkezi | 5700 |
| `Item Category Code` | Code | 20 | Stok kategorisi kodu | 5709 |
| `Nonstock` | Boolean |  | Katalog ürünü | 5710 |
| `Purchasing Code` | Code | 10 | Satınalma kodu | 5711 |
| `Item Reference No.` | Code | 50 | Ürün referans numarası | 5725 |
| `Item Reference Unit of Measure` | Code | 10 | Ürün referansının ölçü birimi | 5726 |
| `Item Reference Type` | Enum |  | Ürün referansı türü (0 boş, 1 Müşteri, 2 Satıcı, 3 Barkod) | 5727 |
| `Item Reference Type No.` | Code | 30 | Ürün referansı türünün numarası | 5728 |
| `Return Qty. Rcd. Not Invd.` | Decimal |  | Alınıp faturalanmayan iade miktarı | 5805 |
| `Appl.-from Item Entry` | Integer |  | Kaynak stok hareketi numarası (iadede maliyet için) | 5811 |
| `Item Charge Base Amount` | Decimal |  | Ek maliyet matrahı | 5812 |
| `Correction` | Boolean |  | Düzeltme kaydı (borç/alacak eksi tutarla) | 5817 |
| `Return Order No.` | Code | 20 | İade siparişi numarası | 6602 |
| `Return Order Line No.` | Integer |  | İade siparişi satır numarası | 6603 |
| `Return Reason Code` | Code | 10 | İade nedeni kodu | 6608 |
| `Price Calculation Method` | Enum |  | Fiyat hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7000 |
| `Allow Line Disc.` | Boolean |  | Satır iskontosuna izin ver | 7001 |
| `Customer Disc. Group` | Code | 20 | Müşteri iskonto grubu | 7002 |
| `Sell-to Customer Name` | Text | 100 | Sipariş müşterisi: müşteri adı; FlowField, SQL'de yok, kaynağı Customer | 7012 |
| `Shpfy Refund Id` | BigInteger |  | Shopify geri ödeme kimliği; Shopify Connector eklentisi | 30103 |
| `Shpfy Refund Line Id` | BigInteger |  | Shopify geri ödeme satırı kimliği; Shopify Connector eklentisi | 30104 |
| `Sust. Account No.` | Code | 20 | Sürdürülebilirlik hesabı numarası; Sustainability eklentisi | 6210 |
| `Sust. Account Name` | Text | 100 | Sürdürülebilirlik hesabı adı; Sustainability eklentisi | 6211 |
| `Sust. Account Category` | Code | 20 | Sürdürülebilirlik hesabı kategorisi; Sustainability eklentisi | 6212 |
| `Sust. Account Subcategory` | Code | 20 | Sürdürülebilirlik hesabı alt kategorisi; Sustainability eklentisi | 6213 |
| `CO2e per Unit` | Decimal |  | Birim başına CO2 eşdeğeri; Sustainability eklentisi | 6214 |
| `Total CO2e` | Decimal |  | Toplam CO2 eşdeğeri; Sustainability eklentisi | 6215 |
| `EPR Fee per Unit` | Decimal |  | Birim başına üretici sorumluluğu ücreti; Sustainability eklentisi | 6217 |
| `Total EPR Fee` | Decimal |  | Toplam üretici sorumluluğu ücreti; Sustainability eklentisi | 6218 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Document No.` | [`Return Receipt Header`](#return-receipt-header) | No. ile eşleşir |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Type = G/L Account iken |
| `No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Type = Item iken |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir; Type = Resource iken |
| `No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir; Type = Fixed Asset iken |
| `No.` | [`Item Charge`](08-stok.md#item-charge) | No. ile eşleşir; Type = Charge (Item) iken |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Posting Group` | [`Inventory Posting Group`](08-stok.md#inventory-posting-group) | Code ile eşleşir; Type = Item iken |
| `Posting Group` | [`FA Posting Group`](13-duran-varlik.md#fa-posting-group) | Code ile eşleşir; Type = Fixed Asset iken |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Code ile eşleşir |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | No. ile eşleşir |
| `Work Type Code` | [`Work Type`](12-proje-kaynak.md#work-type) | Code ile eşleşir |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Code ile eşleşir |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Code ile eşleşir |
| `Attached to Line No.` | [`Return Receipt Line`](#return-receipt-line) | Line No. ile eşleşir; Document No. = Document No. |
| `Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Code ile eşleşir |
| `Area` | [`Area`](20-genel.md#area) | Code ile eşleşir |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Code ile eşleşir |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Code ile eşleşir |
| `Blanket Order No.` | [`Sales Header`](#sales-header) | No. ile eşleşir |
| `Blanket Order Line No.` | [`Sales Line`](#sales-line) | Line No. ile eşleşir; Document No. = Blanket Order No. |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Job Task No. ile eşleşir; Job No. = Job No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code; Item Filter = No.; Variant Filter = Variant Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Depreciation Book Code` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Code ile eşleşir |
| `Duplicate in Depreciation Book` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Code ile eşleşir |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Item Category Code` | [`Item Category`](08-stok.md#item-category) | Code ile eşleşir; Type = Item iken |
| `Purchasing Code` | [`Purchasing`](08-stok.md#purchasing) | Code ile eşleşir |
| `Item Reference Unit of Measure` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Return Reason Code` | [`Return Reason`](20-genel.md#return-reason) | Code ile eşleşir |
| `Customer Disc. Group` | [`Customer Discount Group`](07-fiyat.md#customer-discount-group) | Code ile eşleşir |
| `Shpfy Refund Id` | [`Shpfy Refund Header`](24-shopify.md#shpfy-refund-header) | Refund Id ile eşleşir |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | No. ile eşleşir |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Code ile eşleşir |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Code ile eşleşir; Category Code = Sust. Account Category |

## Sales Header Archive

Arşivlenen satış belgesi sürümlerinin başlıkları

> Tablo numarası 5107. SQL adı: Business Central'da `[ŞİRKET ADI$Sales Header Archive$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Sales Header Archive]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Shopify Connector `$ec255f57-31d0-4ca2-b751-f2fa7c745abb`.

**Birincil anahtar:** `Document Type`, `No.`, `Doc. No. Occurrence`, `Version No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document Type` | Enum |  | Belge türü (0 Teklif, 1 Sipariş, 2 Fatura, 3 Alacak dekontu, 4 Çerçeve sipariş, 5 İade siparişi) | 1 |
| `Sell-to Customer No.` | Code | 20 | Siparişi veren müşteri numarası | 2 |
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
| `Shipment Date` | Date |  | Sevk tarihi | 21 |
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
| `Price Group Code` | Code | 10 | Fiyat grubu kodu | 34 |
| `Prices Including VAT` | Boolean |  | Fiyatlar KDV dahil | 35 |
| `Invoice Disc. Code` | Code | 20 | Fatura iskontosu kodu | 37 |
| `Cust./Item Disc. Gr.` | Code | 20 | Müşteri/ürün iskonto grubu | 40 |
| `Language Code` | Code | 10 | Dil kodu | 41 |
| `Format Region` | Text | 80 | Sayı ve tarih biçimi bölgesi | 42 |
| `Salesperson Code` | Code | 20 | Satış temsilcisi kodu | 43 |
| `Order Class` | Code | 10 | Sipariş sınıfı | 45 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Sales Comment Line Archive | 46 |
| `No. Printed` | Integer |  | Yazdırılma sayısı | 47 |
| `On Hold` | Code | 3 | Beklemede işareti | 51 |
| `Applies-to Doc. Type` | Enum |  | Kapatılacak belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 52 |
| `Applies-to Doc. No.` | Code | 20 | Kapatılacak belge numarası | 53 |
| `Bal. Account No.` | Code | 20 | Karşı hesap numarası | 55 |
| `Ship` | Boolean |  | Sevk edilecek (kayıt seçeneği) | 57 |
| `Invoice` | Boolean |  | Faturalanacak (kayıt seçeneği) | 58 |
| `Amount` | Decimal |  | Tutar; FlowField, SQL'de yok, kaynağı Sales Line Archive | 60 |
| `Amount Including VAT` | Decimal |  | KDV dahil tutar; FlowField, SQL'de yok, kaynağı Sales Line Archive | 61 |
| `Shipping No.` | Code | 20 | Oluşacak sevkiyat numarası | 62 |
| `Posting No.` | Code | 20 | Oluşacak kayıtlı belge numarası | 63 |
| `Last Shipping No.` | Code | 20 | Son sevkiyat numarası | 64 |
| `Last Posting No.` | Code | 20 | Son kayıtlı belge numarası | 65 |
| `Prepayment No.` | Code | 20 | Ön ödeme faturası numarası | 66 |
| `Last Prepayment No.` | Code | 20 | Son ön ödeme faturası numarası | 67 |
| `Prepmt. Cr. Memo No.` | Code | 20 | Ön ödeme alacak dekontu numarası | 68 |
| `Last Prepmt. Cr. Memo No.` | Code | 20 | Son ön ödeme alacak dekontu numarası | 69 |
| `VAT Registration No.` | Text | 20 | Vergi kimlik numarası (KDV sicil no) | 70 |
| `Combine Shipments` | Boolean |  | Sevkiyatlar tek faturada birleştirilsin | 71 |
| `Reason Code` | Code | 10 | Neden kodu | 73 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 74 |
| `EU 3-Party Trade` | Boolean |  | AB üçlü ticareti | 75 |
| `Transaction Type` | Code | 10 | İşlem türü (Intrastat) | 76 |
| `Transport Method` | Code | 10 | Taşıma yöntemi (Intrastat) | 77 |
| `VAT Country/Region Code` | Code | 10 | KDV ülke/bölge kodu | 78 |
| `Sell-to Customer Name` | Text | 100 | Sipariş müşterisi: müşteri adı | 79 |
| `Sell-to Customer Name 2` | Text | 50 | Sipariş müşterisi: müşteri adının devamı | 80 |
| `Sell-to Address` | Text | 100 | Sipariş müşterisi: adres | 81 |
| `Sell-to Address 2` | Text | 50 | Sipariş müşterisi: adresin devamı | 82 |
| `Sell-to City` | Text | 30 | Sipariş müşterisi: il/ilçe | 83 |
| `Sell-to Contact` | Text | 100 | Sipariş müşterisi: ilgili kişi | 84 |
| `Bill-to Post Code` | Code | 20 | Fatura müşterisi: posta kodu | 85 |
| `Bill-to County` | Text | 30 | Fatura müşterisi: bölge/eyalet | 86 |
| `Bill-to Country/Region Code` | Code | 10 | Fatura müşterisi: ülke/bölge kodu | 87 |
| `Sell-to Post Code` | Code | 20 | Sipariş müşterisi: posta kodu | 88 |
| `Sell-to County` | Text | 30 | Sipariş müşterisi: bölge/eyalet | 89 |
| `Sell-to Country/Region Code` | Code | 10 | Sipariş müşterisi: ülke/bölge kodu | 90 |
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
| `Package Tracking No.` | Text | 50 | Kargo takip numarası | 106 |
| `No. Series` | Code | 20 | Numara serisi | 107 |
| `Posting No. Series` | Code | 20 | Kayıt numara serisi | 108 |
| `Shipping No. Series` | Code | 20 | Sevkiyat numara serisi | 109 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 114 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi | 115 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 116 |
| `Reserve` | Enum |  | Rezervasyon ayarı (0 Hiçbir zaman, 1 İsteğe bağlı, 2 Her zaman) | 117 |
| `Applies-to ID` | Code | 50 | Kapama işareti (aynı değeri taşıyan kayıtlar birlikte kapatılır) | 118 |
| `VAT Base Discount %` | Decimal |  | KDV matrahı iskontosu (%) | 119 |
| `Status` | Enum |  | Durum (0 Açık, 1 Serbest bırakıldı, 2 Onay bekliyor, 3 Ön ödeme bekliyor) | 120 |
| `Invoice Discount Calculation` | Option |  | Fatura iskontosu hesaplama türü (0 Yok, 1 Yüzde, 2 Tutar) | 121 |
| `Invoice Discount Value` | Decimal |  | Fatura iskontosu değeri | 122 |
| `Send IC Document` | Boolean |  | Şirketler arası belge gönder | 123 |
| `IC Status` | Enum |  | Şirketler arası durum (0 Yeni, 1 Bekliyor, 2 Gönderildi) | 124 |
| `Sell-to IC Partner Code` | Code | 20 | Sipariş müşterisi: şirketler arası ortak kodu | 125 |
| `Bill-to IC Partner Code` | Code | 20 | Fatura müşterisi: şirketler arası ortak kodu | 126 |
| `IC Reference Document No.` | Code | 20 | Şirketler arası referans belge numarası | 127 |
| `IC Direction` | Enum |  | Şirketler arası yön (0 Giden, 1 Gelen) | 129 |
| `Prepayment %` | Decimal |  | Ön ödeme (avans) oranı (%) | 130 |
| `Prepayment No. Series` | Code | 20 | Ön ödeme numara serisi | 131 |
| `Compress Prepayment` | Boolean |  | Ön ödeme satırlarını birleştir | 132 |
| `Prepayment Due Date` | Date |  | Ön ödeme vade tarihi | 133 |
| `Prepmt. Cr. Memo No. Series` | Code | 20 | Ön ödeme alacak dekontu numara serisi | 134 |
| `Prepmt. Posting Description` | Text | 100 | Ön ödeme kayıt açıklaması | 135 |
| `Prepmt. Pmt. Discount Date` | Date |  | Ön ödeme peşin iskontosu tarihi | 138 |
| `Prepmt. Payment Terms Code` | Code | 10 | Ön ödemenin ödeme koşulu kodu | 139 |
| `Prepmt. Payment Discount %` | Decimal |  | Ön ödeme peşin iskontosu (%) | 140 |
| `No. of Archived Versions` | Integer |  | Arşivlenen sürüm sayısı; FlowField, SQL'de yok, kaynağı Sales Header Archive | 145 |
| `Sales Quote No.` | Code | 20 | Satış teklifi numarası | 151 |
| `Quote Valid Until Date` | Date |  | Teklifin son geçerlilik tarihi | 152 |
| `Quote Sent to Customer` | DateTime |  | Teklifin müşteriye gönderildiği zaman | 153 |
| `Quote Accepted` | Boolean |  | Teklif kabul edildi | 154 |
| `Quote Accepted Date` | Date |  | Teklifin kabul tarihi | 155 |
| `Company Bank Account Code` | Code | 20 | Şirketin banka hesabı kodu | 163 |
| `Incoming Document Entry No.` | Integer |  | Gelen belge kayıt numarası | 165 |
| `Sell-to Phone No.` | Text | 30 | Sipariş müşterisi: telefon | 171 |
| `Sell-to E-Mail` | Text | 80 | Sipariş müşterisi: e-posta | 172 |
| `VAT Reporting Date` | Date |  | KDV raporlama tarihi | 179 |
| `Rcvd.-from Count./Region Code` | Code | 10 | Teslim alınan ülke/bölge kodu | 181 |
| `Work Description` | Blob |  | İş açıklaması | 200 |
| `Ship-to Phone No.` | Text | 30 | Sevk adresi: telefon | 210 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Source Doc. Exists` | Boolean |  | Kaynak belge duruyor; FlowField, SQL'de yok, kaynağı Sales Header | 3998 |
| `Last Archived Date` | DateTime |  | Son arşivleme tarihi; FlowField, SQL'de yok, kaynağı Sales Header Archive | 3999 |
| `Interaction Exist` | Boolean |  | Etkileşim kaydı var | 5043 |
| `Time Archived` | Time |  | Arşivleme saati | 5044 |
| `Date Archived` | Date |  | Arşivleme tarihi | 5045 |
| `Archived By` | Code | 50 | Arşivleyen kullanıcı | 5046 |
| `Version No.` | Integer |  | Sürüm numarası | 5047 |
| `Doc. No. Occurrence` | Integer |  | Belge numarasının kaçıncı kullanımı | 5048 |
| `Campaign No.` | Code | 20 | Kampanya numarası | 5050 |
| `Sell-to Contact No.` | Code | 20 | Siparişi veren ilgili kişi numarası | 5052 |
| `Bill-to Contact No.` | Code | 20 | Fatura kesilen ilgili kişi numarası | 5053 |
| `Opportunity No.` | Code | 20 | Fırsat numarası | 5055 |
| `Sell-to Customer Templ. Code` | Code | 20 | Sipariş müşterisi: müşteri şablonu kodu | 5056 |
| `Bill-to Customer Templ. Code` | Code | 20 | Fatura müşterisi: müşteri şablonu kodu | 5057 |
| `Responsibility Center` | Code | 10 | Sorumluluk merkezi | 5700 |
| `Shipping Advice` | Enum |  | Sevk şekli (0 Kısmi, 1 Tam) | 5750 |
| `Completely Shipped` | Boolean |  | Tamamı sevk edildi; FlowField, SQL'de yok, kaynağı Sales Line Archive | 5752 |
| `Posting from Whse. Ref.` | Integer |  | Kayıt depodan yapılıyor | 5753 |
| `Location Filter` | Code | 10 | Lokasyon süzgeci; FlowFilter, SQL'de yok | 5754 |
| `Requested Delivery Date` | Date |  | İstenen teslim tarihi | 5790 |
| `Promised Delivery Date` | Date |  | Söz verilen teslim tarihi | 5791 |
| `Shipping Time` | DateFormula |  | Nakliye süresi | 5792 |
| `Outbound Whse. Handling Time` | DateFormula |  | Depo çıkış hazırlık süresi | 5793 |
| `Shipping Agent Service Code` | Code | 10 | Nakliyeci hizmet kodu | 5794 |
| `Late Order Shipping` | Boolean |  | Geciken sevkiyat var; FlowField, SQL'de yok, kaynağı Sales Line Archive | 5795 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 5796 |
| `Receive` | Boolean |  | Teslim alınacak (kayıt seçeneği) | 5800 |
| `Return Receipt No.` | Code | 20 | İade girişi numarası | 5801 |
| `Return Receipt No. Series` | Code | 20 | İade girişi numara serisi | 5802 |
| `Last Return Receipt No.` | Code | 20 | Son iade girişi numarası | 5803 |
| `Price Calculation Method` | Enum |  | Fiyat hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7000 |
| `Allow Line Disc.` | Boolean |  | Satır iskontosuna izin ver | 7001 |
| `Get Shipment Used` | Boolean |  | Sevkiyat satırı getirme kullanıldı | 7200 |
| `Assigned User ID` | Code | 50 | Atanan kullanıcı | 9000 |
| `Shpfy Order Id` | BigInteger |  | Shopify sipariş kimliği; Shopify Connector eklentisi | 30100 |
| `Shpfy Order No.` | Code | 50 | Shopify sipariş numarası; Shopify Connector eklentisi | 30101 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Bill-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Code ile eşleşir; Customer No. = Sell-to Customer No. |
| `Ship-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Code ile eşleşir |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Code ile eşleşir |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Customer Posting Group` | [`Customer Posting Group`](02-musteri.md#customer-posting-group) | Code ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Price Group Code` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Code ile eşleşir |
| `Cust./Item Disc. Gr.` | [`Customer Discount Group`](07-fiyat.md#customer-discount-group) | Code ile eşleşir |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |
| `Salesperson Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Code ile eşleşir |
| `Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Bal. Account Type = G/L Account iken |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Bal. Account Type = Bank Account iken |
| `Last Shipping No.` | [`Sales Shipment Header`](#sales-shipment-header) | No. ile eşleşir |
| `Last Posting No.` | [`Sales Invoice Header`](#sales-invoice-header) | No. ile eşleşir |
| `Last Prepayment No.` | [`Sales Invoice Header`](#sales-invoice-header) | No. ile eşleşir |
| `Last Prepmt. Cr. Memo No.` | [`Sales Invoice Header`](#sales-invoice-header) | No. ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Code ile eşleşir |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Code ile eşleşir |
| `VAT Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Sell-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir |
| `Bill-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir |
| `Bill-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Sell-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir |
| `Sell-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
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
| `Sell-to IC Partner Code` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Code ile eşleşir |
| `Bill-to IC Partner Code` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Code ile eşleşir |
| `Prepayment No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Prepmt. Cr. Memo No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Prepmt. Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Code ile eşleşir |
| `Sales Quote No.` | [`Sales Header`](#sales-header) | No. ile eşleşir; No. = Sales Quote No. |
| `Company Bank Account Code` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Currency Code = Currency Code |
| `Incoming Document Entry No.` | [`Incoming Document`](21-sistem.md#incoming-document) | Entry No. ile eşleşir |
| `Rcvd.-from Count./Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Archived By` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Campaign No.` | [`Campaign`](16-crm.md#campaign) | No. ile eşleşir |
| `Sell-to Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Bill-to Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Opportunity No.` | [`Opportunity`](16-crm.md#opportunity) | No. ile eşleşir; Contact No. = Sell-to Contact No. |
| `Sell-to Customer Templ. Code` | [`Customer Templ.`](02-musteri.md#customer-templ) | Code ile eşleşir |
| `Bill-to Customer Templ. Code` | [`Customer Templ.`](02-musteri.md#customer-templ) | Code ile eşleşir |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Code ile eşleşir; Shipping Agent Code = Shipping Agent Code |
| `Return Receipt No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Last Return Receipt No.` | [`Return Receipt Header`](#return-receipt-header) | No. ile eşleşir |
| `Assigned User ID` | [`User Setup`](21-sistem.md#user-setup) | User ID ile eşleşir |

## Sales Line Archive

Arşivlenen satış belgesi sürümlerinin satırları

> Tablo numarası 5108. SQL adı: Business Central'da `[ŞİRKET ADI$Sales Line Archive$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Sales Line Archive]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Shopify Connector `$ec255f57-31d0-4ca2-b751-f2fa7c745abb`; Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`.

**Birincil anahtar:** `Document Type`, `Document No.`, `Doc. No. Occurrence`, `Version No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document Type` | Enum |  | Belge türü (0 Teklif, 1 Sipariş, 2 Fatura, 3 Alacak dekontu, 4 Çerçeve sipariş, 5 İade siparişi) | 1 |
| `Sell-to Customer No.` | Code | 20 | Siparişi veren müşteri numarası | 2 |
| `Document No.` | Code | 20 | Belge numarası | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Type` | Enum |  | Tür (0 boş, 1 Ana hesap, 2 Stok, 3 Kaynak, 4 Duran varlık, 5 Ek maliyet, 10 Dağıtım hesabı, 8000 Abonelik) | 5 |
| `No.` | Code | 20 | Numara | 6 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 7 |
| `Posting Group` | Code | 20 | Muhasebe grubu | 8 |
| `Quantity Disc. Code` | Code | 20 | Miktar iskontosu kodu | 9 |
| `Shipment Date` | Date |  | Sevk tarihi | 10 |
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
| `Quantity Disc. %` | Decimal |  | Miktar iskontosu (%) | 26 |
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
| `Price Group Code` | Code | 10 | Fiyat grubu kodu | 42 |
| `Allow Quantity Disc.` | Boolean |  | Miktar iskontosuna izin ver | 43 |
| `Job No.` | Code | 20 | Proje numarası | 45 |
| `Work Type Code` | Code | 10 | İş türü kodu | 52 |
| `Cust./Item Disc. %` | Decimal |  | Müşteri/ürün iskontosu (%) | 55 |
| `Outstanding Amount` | Decimal |  | Açık (bekleyen) tutar | 57 |
| `Qty. Shipped Not Invoiced` | Decimal |  | Sevk edilip faturalanmayan miktar | 58 |
| `Shipped Not Invoiced` | Decimal |  | Sevk edilip faturalanmayan tutar | 59 |
| `Quantity Shipped` | Decimal |  | Sevk edilen miktar | 60 |
| `Quantity Invoiced` | Decimal |  | Faturalanan miktar | 61 |
| `Shipment No.` | Code | 20 | Sevkiyat numarası | 63 |
| `Shipment Line No.` | Integer |  | Sevkiyat satır numarası | 64 |
| `Profit %` | Decimal |  | Kâr oranı (%) | 67 |
| `Bill-to Customer No.` | Code | 20 | Fatura kesilen müşteri numarası | 68 |
| `Inv. Discount Amount` | Decimal |  | Fatura iskontosu tutarı | 69 |
| `Purchase Order No.` | Code | 20 | Satınalma siparişi numarası | 71 |
| `Purch. Order Line No.` | Integer |  | Satınalma siparişi satır numarası | 72 |
| `Drop Shipment` | Boolean |  | Doğrudan sevkiyat (satıcıdan müşteriye) | 73 |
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
| `Blanket Order No.` | Code | 20 | Çerçeve sipariş numarası | 97 |
| `Blanket Order Line No.` | Integer |  | Çerçeve sipariş satır numarası | 98 |
| `VAT Base Amount` | Decimal |  | KDV matrahı | 99 |
| `Unit Cost` | Decimal |  | Birim maliyet | 100 |
| `System-Created Entry` | Boolean |  | Sistem tarafından oluşturuldu | 101 |
| `Line Amount` | Decimal |  | Satır tutarı | 103 |
| `VAT Difference` | Decimal |  | KDV farkı | 104 |
| `Inv. Disc. Amount to Invoice` | Decimal |  | Faturalanacak fatura iskontosu tutarı | 105 |
| `VAT Identifier` | Code | 20 | KDV tanımlayıcısı | 106 |
| `IC Partner Ref. Type` | Enum |  | Şirketler arası ortağın referans türü (0 boş, 1 Ana hesap, 2 Stok, 5 Ek maliyet, 6 Çapraz referans, 7 Ortak stok numarası, 8 Satıcının ürün numarası) | 107 |
| `IC Partner Reference` | Code | 20 | Şirketler arası ortağın referansı | 108 |
| `Prepayment %` | Decimal |  | Ön ödeme (avans) oranı (%) | 109 |
| `Prepmt. Line Amount` | Decimal |  | Ön ödeme satır tutarı | 110 |
| `Prepmt. Amt. Inv.` | Decimal |  | Faturalanan ön ödeme satır tutarı | 111 |
| `Prepmt. Amt. Incl. VAT` | Decimal |  | KDV dahil ön ödeme tutarı | 112 |
| `Prepayment Amount` | Decimal |  | Ön ödeme tutarı | 113 |
| `Prepmt. VAT Base Amt.` | Decimal |  | Ön ödeme KDV matrahı | 114 |
| `Prepayment VAT %` | Decimal |  | Ön ödeme KDV oranı (%) | 115 |
| `Prepmt. VAT Calc. Type` | Enum |  | Ön ödeme KDV hesaplama türü (0 Normal KDV, 1 Sorumlu sıfatıyla KDV, 2 Tamamı KDV, 3 Satış vergisi, 4 KDV'ye tabi değil) | 116 |
| `Prepayment VAT Identifier` | Code | 20 | Ön ödeme KDV tanımlayıcısı | 117 |
| `Prepayment Tax Area Code` | Code | 20 | Ön ödeme satış vergisi bölgesi kodu | 118 |
| `Prepayment Tax Liable` | Boolean |  | Ön ödeme satış vergisine tabi | 119 |
| `Prepayment Tax Group Code` | Code | 20 | Ön ödeme satış vergisi grubu kodu | 120 |
| `Prepmt Amt to Deduct` | Decimal |  | Düşülecek ön ödeme tutarı | 121 |
| `Prepmt Amt Deducted` | Decimal |  | Düşülen ön ödeme tutarı | 122 |
| `Prepayment Line` | Boolean |  | Ön ödeme satırı | 123 |
| `Prepmt. Amount Inv. Incl. VAT` | Decimal |  | KDV dahil faturalanan ön ödeme tutarı | 124 |
| `IC Partner Code` | Code | 20 | Şirketler arası ortak kodu | 130 |
| `IC Item Reference No.` | Code | 50 | Şirketler arası ürün referans numarası | 138 |
| `Pmt. Discount Amount` | Decimal |  | Peşin iskontosu tutarı | 145 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Job Task No.` | Code | 20 | Proje görevi numarası | 1001 |
| `Job Contract Entry No.` | Integer |  | Proje sözleşme kaydı numarası | 1002 |
| `Deferral Code` | Code | 10 | Erteleme şablonu kodu | 1700 |
| `Returns Deferral Start Date` | Date |  | İadede erteleme başlangıç tarihi | 1702 |
| `Version No.` | Integer |  | Sürüm numarası | 5047 |
| `Doc. No. Occurrence` | Integer |  | Belge numarasının kaçıncı kullanımı | 5048 |
| `Variant Code` | Code | 10 | Varyant kodu | 5402 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 5403 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 5404 |
| `Planned` | Boolean |  | Planlandı | 5405 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 5407 |
| `Quantity (Base)` | Decimal |  | Miktar (temel birimde) | 5415 |
| `Outstanding Qty. (Base)` | Decimal |  | Açık (bekleyen) miktar (temel birimde) | 5416 |
| `Qty. to Invoice (Base)` | Decimal |  | Faturalanacak miktar (temel birimde) | 5417 |
| `Qty. to Ship (Base)` | Decimal |  | Sevk edilecek miktar (temel birimde) | 5418 |
| `Qty. Shipped Not Invd. (Base)` | Decimal |  | Sevk edilip faturalanmayan miktar (temel birimde) | 5458 |
| `Qty. Shipped (Base)` | Decimal |  | Sevk edilen miktar (temel birimde) | 5460 |
| `Qty. Invoiced (Base)` | Decimal |  | Faturalanan miktar (temel birimde) | 5461 |
| `FA Posting Date` | Date |  | Duran varlık kayıt tarihi | 5600 |
| `Depreciation Book Code` | Code | 10 | Amortisman defteri kodu | 5602 |
| `Depr. until FA Posting Date` | Boolean |  | Kayıt tarihine kadar amortisman ayır | 5605 |
| `Duplicate in Depreciation Book` | Code | 10 | Kopyalanacak amortisman defteri | 5612 |
| `Use Duplication List` | Boolean |  | Kopyalama listesini kullan | 5613 |
| `Responsibility Center` | Code | 10 | Sorumluluk merkezi | 5700 |
| `Out-of-Stock Substitution` | Boolean |  | Stokta olmadığı için ikame kullanıldı | 5701 |
| `Substitution Available` | Boolean |  | İkamesi var; FlowField, SQL'de yok, kaynağı Item Substitution | 5702 |
| `Originally Ordered No.` | Code | 20 | İlk istenen ürün numarası | 5703 |
| `Originally Ordered Var. Code` | Code | 10 | İlk istenen varyant kodu | 5704 |
| `Item Category Code` | Code | 20 | Stok kategorisi kodu | 5709 |
| `Nonstock` | Boolean |  | Katalog ürünü | 5710 |
| `Purchasing Code` | Code | 10 | Satınalma kodu | 5711 |
| `Special Order` | Boolean |  | Özel sipariş | 5713 |
| `Special Order Purchase No.` | Code | 20 | Özel sipariş satınalma numarası | 5714 |
| `Special Order Purch. Line No.` | Integer |  | Özel sipariş satınalma satır numarası | 5715 |
| `Item Reference No.` | Code | 50 | Ürün referans numarası | 5725 |
| `Item Reference Unit of Measure` | Code | 10 | Ürün referansının ölçü birimi | 5726 |
| `Item Reference Type` | Enum |  | Ürün referansı türü (0 boş, 1 Müşteri, 2 Satıcı, 3 Barkod) | 5727 |
| `Item Reference Type No.` | Code | 30 | Ürün referansı türünün numarası | 5728 |
| `Completely Shipped` | Boolean |  | Tamamı sevk edildi | 5752 |
| `Requested Delivery Date` | Date |  | İstenen teslim tarihi | 5790 |
| `Promised Delivery Date` | Date |  | Söz verilen teslim tarihi | 5791 |
| `Shipping Time` | DateFormula |  | Nakliye süresi | 5792 |
| `Outbound Whse. Handling Time` | DateFormula |  | Depo çıkış hazırlık süresi | 5793 |
| `Planned Delivery Date` | Date |  | Planlanan teslim tarihi | 5794 |
| `Planned Shipment Date` | Date |  | Planlanan sevk tarihi | 5795 |
| `Shipping Agent Code` | Code | 10 | Nakliyeci kodu | 5796 |
| `Shipping Agent Service Code` | Code | 10 | Nakliyeci hizmet kodu | 5797 |
| `Allow Item Charge Assignment` | Boolean |  | Ek maliyet atamasına izin ver | 5800 |
| `Return Qty. to Receive` | Decimal |  | Teslim alınacak iade miktarı | 5803 |
| `Return Qty. to Receive (Base)` | Decimal |  | Teslim alınacak iade miktarı (temel birimde) | 5804 |
| `Return Qty. Rcd. Not Invd.` | Decimal |  | Alınıp faturalanmayan iade miktarı | 5805 |
| `Ret. Qty. Rcd. Not Invd.(Base)` | Decimal |  | Alınıp faturalanmayan iade miktarı (temel birimde) | 5806 |
| `Return Amt. Rcd. Not Invd.` | Decimal |  | Alınıp faturalanmayan iade tutarı | 5807 |
| `Ret. Amt. Rcd. Not Invd. (LCY)` | Decimal |  | Alınıp faturalanmayan iade tutarı, yerel para biriminde | 5808 |
| `Return Qty. Received` | Decimal |  | Teslim alınan iade miktarı | 5809 |
| `Return Qty. Received (Base)` | Decimal |  | Teslim alınan iade miktarı (temel birimde) | 5810 |
| `Appl.-from Item Entry` | Integer |  | Kaynak stok hareketi numarası (iadede maliyet için) | 5811 |
| `BOM Item No.` | Code | 20 | Bağlı ürün ağacı stok numarası | 5909 |
| `Return Receipt No.` | Code | 20 | İade girişi numarası | 6600 |
| `Return Receipt Line No.` | Integer |  | İade girişi satır numarası | 6601 |
| `Return Reason Code` | Code | 10 | İade nedeni kodu | 6608 |
| `Price Calculation Method` | Enum |  | Fiyat hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7000 |
| `Allow Line Disc.` | Boolean |  | Satır iskontosuna izin ver | 7001 |
| `Customer Disc. Group` | Code | 20 | Müşteri iskonto grubu | 7002 |
| `Service Contract No.` | Code | 20 | Servis sözleşmesi numarası | 5900 |
| `Service Order No.` | Code | 20 | Servis siparişi numarası | 5901 |
| `Service Item No.` | Code | 20 | Servis ürünü numarası | 5902 |
| `Appl.-to Service Entry` | Integer |  | Kapatılacak servis hareketi numarası | 5903 |
| `Service Item Line No.` | Integer |  | Servis ürünü satır numarası | 5904 |
| `Serv. Price Adjmt. Gr. Code` | Code | 10 | Servis fiyat düzeltme grubu kodu | 5907 |
| `Shpfy Order Line Id` | BigInteger |  | Shopify sipariş satırı kimliği; Shopify Connector eklentisi | 30100 |
| `Shpfy Order No.` | Code | 50 | Shopify sipariş numarası; Shopify Connector eklentisi | 30101 |
| `Exclude from Doc. Total` | Boolean |  | Belge toplamına katma; Subscription Billing eklentisi | 8059 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Document No.` | [`Sales Header Archive`](#sales-header-archive) | No. ile eşleşir; Document Type = Document Type; Version No. = Version No. |
| `No.` | [`Standard Text`](20-genel.md#standard-text) | Code ile eşleşir; Type = boş iken |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Type = G/L Account iken |
| `No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Type = Item iken |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir; Type = Resource iken |
| `No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir; Type = Fixed Asset iken |
| `No.` | [`Item Charge`](08-stok.md#item-charge) | No. ile eşleşir; Type = Charge (Item) iken |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Posting Group` | [`Inventory Posting Group`](08-stok.md#inventory-posting-group) | Code ile eşleşir; Type = Item iken |
| `Posting Group` | [`FA Posting Group`](13-duran-varlik.md#fa-posting-group) | Code ile eşleşir; Type = Fixed Asset iken |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Price Group Code` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Code ile eşleşir |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | No. ile eşleşir |
| `Work Type Code` | [`Work Type`](12-proje-kaynak.md#work-type) | Code ile eşleşir |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Purchase Order No.` | [`Purchase Header`](06-satinalma.md#purchase-header) | No. ile eşleşir; Drop Shipment = true iken |
| `Purch. Order Line No.` | [`Purchase Line`](06-satinalma.md#purchase-line) | Line No. ile eşleşir; Document No. = Purchase Order No.; Drop Shipment = true iken |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Code ile eşleşir |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Code ile eşleşir |
| `Attached to Line No.` | [`Sales Line Archive`](#sales-line-archive) | Line No. ile eşleşir; Document Type = Document Type; Document No. = Document No.; Doc. No. Occurrence = Doc. No. Occurrence; Version No. = Version No. |
| `Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Code ile eşleşir |
| `Area` | [`Area`](20-genel.md#area) | Code ile eşleşir |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Code ile eşleşir |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Code ile eşleşir |
| `VAT Clause Code` | [`VAT Clause`](17-kdv-vergi.md#vat-clause) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Code ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Blanket Order No.` | [`Sales Header`](#sales-header) | No. ile eşleşir |
| `Blanket Order Line No.` | [`Sales Line`](#sales-line) | Line No. ile eşleşir; Document No. = Blanket Order No. |
| `Prepayment Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `Prepayment Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Code ile eşleşir |
| `IC Partner Code` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Job Task No. ile eşleşir; Job No. = Job No. |
| `Deferral Code` | [`Deferral Template`](01-finans.md#deferral-template) | Deferral Code ile eşleşir |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Depreciation Book Code` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Code ile eşleşir |
| `Duplicate in Depreciation Book` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Code ile eşleşir |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Originally Ordered No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Type = Item iken |
| `Originally Ordered Var. Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Originally Ordered No.; Type = Item iken |
| `Item Category Code` | [`Item Category`](08-stok.md#item-category) | Code ile eşleşir |
| `Purchasing Code` | [`Purchasing`](08-stok.md#purchasing) | Code ile eşleşir |
| `Special Order Purchase No.` | [`Purchase Header`](06-satinalma.md#purchase-header) | No. ile eşleşir; Special Order = true iken |
| `Special Order Purch. Line No.` | [`Purchase Line`](06-satinalma.md#purchase-line) | Line No. ile eşleşir; Document No. = Special Order Purchase No.; Special Order = true iken |
| `Item Reference Unit of Measure` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Code ile eşleşir |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Code ile eşleşir; Shipping Agent Code = Shipping Agent Code |
| `BOM Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Return Reason Code` | [`Return Reason`](20-genel.md#return-reason) | Code ile eşleşir |
| `Customer Disc. Group` | [`Customer Discount Group`](07-fiyat.md#customer-discount-group) | Code ile eşleşir |
| `Service Contract No.` | [`Service Contract Header`](15-servis.md#service-contract-header) | Contract No. ile eşleşir; Customer No. = Sell-to Customer No.; Bill-to Customer No. = Bill-to Customer No. |
| `Service Item No.` | [`Service Item`](15-servis.md#service-item) | No. ile eşleşir; Customer No. = Sell-to Customer No. |
| `Serv. Price Adjmt. Gr. Code` | [`Service Price Adjustment Group`](15-servis.md#service-price-adjustment-group) | Code ile eşleşir |

## Sales Comment Line

Satış belgelerinin yorumları

> Tablo numarası 44. SQL adı: Business Central'da `[ŞİRKET ADI$Sales Comment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Sales Comment Line]`.

**Birincil anahtar:** `Document Type`, `No.`, `Document Line No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document Type` | Enum |  | Belge türü (0 Teklif, 1 Sipariş, 2 Fatura, 3 Alacak dekontu, 4 Çerçeve sipariş, 5 İade siparişi, 6 Sevkiyat, 7 Kaydedilmiş fatura, 8 Kaydedilmiş alacak dekontu, 9 Kaydedilmiş iade girişi) | 1 |
| `No.` | Code | 20 | Numara | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Date` | Date |  | Tarih | 4 |
| `Code` | Code | 10 | Kod | 5 |
| `Comment` | Text | 80 | Yorum | 6 |
| `Document Line No.` | Integer |  | Belge satır numarası | 7 |

## Item Charge Assignment (Sales)

Satışta ek maliyetlerin satırlara dağıtımı

> Tablo numarası 5809. SQL adı: Business Central'da `[ŞİRKET ADI$Item Charge Assignment (Sales)$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Item Charge Assignment (Sales)]`.

**Birincil anahtar:** `Document Type`, `Document No.`, `Document Line No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document Type` | Enum |  | Belge türü (0 Teklif, 1 Sipariş, 2 Fatura, 3 Alacak dekontu, 4 Çerçeve sipariş, 5 İade siparişi) | 1 |
| `Document No.` | Code | 20 | Belge numarası | 2 |
| `Document Line No.` | Integer |  | Belge satır numarası | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Item Charge No.` | Code | 20 | Ek maliyet numarası | 5 |
| `Item No.` | Code | 20 | Stok numarası | 6 |
| `Description` | Text | 100 | Açıklama | 7 |
| `Qty. to Assign` | Decimal |  | Atanacak miktar | 8 |
| `Qty. Assigned` | Decimal |  | Atanan miktar | 9 |
| `Unit Cost` | Decimal |  | Birim maliyet | 10 |
| `Amount to Assign` | Decimal |  | Atanacak tutar | 11 |
| `Applies-to Doc. Type` | Enum |  | Kapatılacak belge türü (0 Teklif, 1 Sipariş, 2 Fatura, 3 Alacak dekontu, 4 Çerçeve sipariş, 5 İade siparişi, 6 Sevkiyat, 7 İade girişi) | 12 |
| `Applies-to Doc. No.` | Code | 20 | Kapatılacak belge numarası | 13 |
| `Applies-to Doc. Line No.` | Integer |  | Atanan belgenin satır numarası | 14 |
| `Applies-to Doc. Line Amount` | Decimal |  | Atanan belge satırının tutarı | 15 |
| `Qty. to Handle` | Decimal |  | İşlenecek miktar | 16 |
| `Amount to Handle` | Decimal |  | İşlenecek tutar | 17 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Document No.` | [`Sales Header`](#sales-header) | No. ile eşleşir; Document Type = Document Type |
| `Document Line No.` | [`Sales Line`](#sales-line) | Line No. ile eşleşir; Document Type = Document Type; Document No. = Document No. |
| `Item Charge No.` | [`Item Charge`](08-stok.md#item-charge) | No. ile eşleşir |
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Applies-to Doc. No.` | [`Sales Header`](#sales-header) | No. ile eşleşir; Applies-to Doc. Type = Order iken |
| `Applies-to Doc. No.` | [`Sales Shipment Header`](#sales-shipment-header) | No. ile eşleşir; Applies-to Doc. Type = Shipment iken |
| `Applies-to Doc. No.` | [`Return Receipt Header`](#return-receipt-header) | No. ile eşleşir; Applies-to Doc. Type = Return Receipt iken |
| `Applies-to Doc. Line No.` | [`Sales Line`](#sales-line) | Line No. ile eşleşir; Document No. = Applies-to Doc. No.; Applies-to Doc. Type = Order iken |
| `Applies-to Doc. Line No.` | [`Sales Shipment Line`](#sales-shipment-line) | Line No. ile eşleşir; Document No. = Applies-to Doc. No.; Applies-to Doc. Type = Shipment iken |
| `Applies-to Doc. Line No.` | [`Return Receipt Line`](#return-receipt-line) | Line No. ile eşleşir; Document No. = Applies-to Doc. No.; Applies-to Doc. Type = Return Receipt iken |

## Standard Sales Code

Tekrar kullanılan satış satırı kümeleri

> Tablo numarası 170. SQL adı: Business Central'da `[ŞİRKET ADI$Standard Sales Code$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Standard Sales Code]`.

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

## Standard Sales Line

Tekrar kullanılan satış satırları

> Tablo numarası 171. SQL adı: Business Central'da `[ŞİRKET ADI$Standard Sales Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Standard Sales Line]`.

**Birincil anahtar:** `Standard Sales Code`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Standard Sales Code` | Code | 10 | Standart satış kodu | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Type` | Enum |  | Tür (0 boş, 1 Ana hesap, 2 Stok, 3 Kaynak, 4 Duran varlık, 5 Ek maliyet, 10 Dağıtım hesabı, 8000 Abonelik) | 3 |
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
| `Standard Sales Code` | [`Standard Sales Code`](#standard-sales-code) | Code ile eşleşir |
| `No.` | [`Standard Text`](20-genel.md#standard-text) | Code ile eşleşir; Type = boş iken |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Type = G/L Account iken |
| `No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Type = Item iken |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir; Type = Resource iken |
| `No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir; Type = Fixed Asset iken |
| `No.` | [`Item Charge`](08-stok.md#item-charge) | No. ile eşleşir; Type = Charge (Item) iken |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Unit of Measure Code` | [`Resource Unit of Measure`](12-proje-kaynak.md#resource-unit-of-measure) | Code ile eşleşir; Resource No. = No.; Type = Resource iken |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |

## Standard Customer Sales Code

Müşterilere bağlanan standart satış kümeleri

> Tablo numarası 172. SQL adı: Business Central'da `[ŞİRKET ADI$Standard Customer Sales Code$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Standard Customer Sales Code]`.

**Birincil anahtar:** `Customer No.`, `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Customer No.` | Code | 20 | Müşteri numarası | 1 |
| `Code` | Code | 10 | Kod | 2 |
| `Description` | Text | 100 | Açıklama | 3 |
| `Valid From Date` | Date |  | Geçerlilik başlangıcı | 4 |
| `Valid To date` | Date |  | Geçerlilik bitişi | 5 |
| `Payment Method Code` | Code | 10 | Ödeme yöntemi kodu | 6 |
| `Payment Terms Code` | Code | 10 | Ödeme koşulu kodu | 7 |
| `Direct Debit Mandate ID` | Code | 35 | Otomatik tahsilat talimatı numarası | 8 |
| `Blocked` | Boolean |  | Bloke | 9 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 13 |
| `Insert Rec. Lines On Quotes` | Option |  | Teklife yinelenen satır ekleme (0 Elle, 1 Otomatik, 2 Her zaman sor) | 15 |
| `Insert Rec. Lines On Orders` | Option |  | Siparişe yinelenen satır ekleme (0 Elle, 1 Otomatik, 2 Her zaman sor) | 16 |
| `Insert Rec. Lines On Invoices` | Option |  | Faturaya yinelenen satır ekleme (0 Elle, 1 Otomatik, 2 Her zaman sor) | 17 |
| `Insert Rec. Lines On Cr. Memos` | Option |  | Alacak dekontuna yinelenen satır ekleme (0 Elle, 1 Otomatik, 2 Her zaman sor) | 18 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Code` | [`Standard Sales Code`](#standard-sales-code) | Code ile eşleşir |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Code ile eşleşir |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Code ile eşleşir |
| `Direct Debit Mandate ID` | [`SEPA Direct Debit Mandate`](04-banka-odeme.md#sepa-direct-debit-mandate) | ID ile eşleşir; Customer No. = Customer No. |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |

## Sales Prepayment %

Satışta ön ödeme oranları

> Tablo numarası 459. SQL adı: Business Central'da `[ŞİRKET ADI$Sales Prepayment _$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Sales Prepayment _]`.

**Birincil anahtar:** `Item No.`, `Sales Type`, `Sales Code`, `Starting Date`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Item No.` | Code | 20 | Stok numarası | 1 |
| `Sales Type` | Option |  | Satış türü (0 Müşteri, 1 Müşteri fiyat grubu, 2 Bütün müşteriler) | 2 |
| `Sales Code` | Code | 20 | Satış kodu | 3 |
| `Starting Date` | Date |  | Başlangıç tarihi | 4 |
| `Ending Date` | Date |  | Bitiş tarihi | 5 |
| `Prepayment %` | Decimal |  | Ön ödeme (avans) oranı (%) | 6 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Sales Code` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Sales Type = Customer iken |
| `Sales Code` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Code ile eşleşir; Sales Type = Customer Price Group iken |

## Sales & Receivables Setup

Satış ve alacak kurulumu (tek satır)

> Tablo numarası 311. SQL adı: Business Central'da `[ŞİRKET ADI$Sales & Receivables Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Sales & Receivables Setup]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Bank Deposits `$7a129d06-5fd6-4fb6-b82b-0bf539c779d0`.

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Code | 10 | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `Discount Posting` | Option |  | İskonto kaydı kuralı (0 İskonto yok, 1 Fatura iskontoları, 2 Satır iskontoları, 3 Bütün iskontolar) | 2 |
| `Credit Warnings` | Option |  | Kredi limiti uyarıları (0 İki uyarı, 1 Kredi limiti, 2 Geciken bakiye, 3 Uyarı yok) | 4 |
| `Stockout Warning` | Boolean |  | Stok yetersizliği uyarısı | 5 |
| `Shipment on Invoice` | Boolean |  | Fatura kaydında sevkiyat oluştur | 6 |
| `Invoice Rounding` | Boolean |  | Fatura yuvarlama | 7 |
| `Ext. Doc. No. Mandatory` | Boolean |  | Dış belge numarası zorunlu | 8 |
| `Customer Nos.` | Code | 20 | Müşteri numara serisi | 9 |
| `Quote Nos.` | Code | 20 | Teklif numara serisi | 10 |
| `Order Nos.` | Code | 20 | Sipariş numara serisi | 11 |
| `Invoice Nos.` | Code | 20 | Fatura numara serisi | 12 |
| `Posted Invoice Nos.` | Code | 20 | Kaydedilmiş fatura numara serisi | 13 |
| `Credit Memo Nos.` | Code | 20 | Alacak dekontu numara serisi | 14 |
| `Posted Credit Memo Nos.` | Code | 20 | Kaydedilmiş alacak dekontu numara serisi | 15 |
| `Posted Shipment Nos.` | Code | 20 | Kaydedilmiş sevkiyat numara serisi | 16 |
| `Reminder Nos.` | Code | 20 | İhtar numara serisi | 17 |
| `Issued Reminder Nos.` | Code | 20 | Kesinleşen ihtar numara serisi | 18 |
| `Fin. Chrg. Memo Nos.` | Code | 20 | Gecikme faizi belgesi numara serisi | 19 |
| `Issued Fin. Chrg. M. Nos.` | Code | 20 | Kesinleşen gecikme faizi numara serisi | 20 |
| `Posted Prepmt. Inv. Nos.` | Code | 20 | Kaydedilmiş ön ödeme faturası numara serisi | 21 |
| `Posted Prepmt. Cr. Memo Nos.` | Code | 20 | Kaydedilmiş ön ödeme dekontu numara serisi | 22 |
| `Blanket Order Nos.` | Code | 20 | Çerçeve sipariş numara serisi | 23 |
| `Calc. Inv. Discount` | Boolean |  | Fatura iskontosunu kendiliğinden hesapla | 24 |
| `Appln. between Currencies` | Option |  | Para birimleri arası kapama kuralı (0 Yok, 1 Avro bölgesi, 2 Hepsi) | 25 |
| `Copy Comments Blanket to Order` | Boolean |  | Yorumları çerçeve siparişten siparişe kopyala | 26 |
| `Copy Comments Order to Invoice` | Boolean |  | Yorumları siparişten faturaya kopyala | 27 |
| `Copy Comments Order to Shpt.` | Boolean |  | Yorumları siparişten sevkiyata kopyala | 28 |
| `Allow VAT Difference` | Boolean |  | KDV farkına izin ver | 29 |
| `Calc. Inv. Disc. per VAT ID` | Boolean |  | Fatura iskontosunu KDV tanımlayıcısına göre hesapla | 30 |
| `Logo Position on Documents` | Option |  | Belgelerde logo yeri (0 Logo yok, 1 Sol, 2 Orta, 3 Sağ) | 31 |
| `Check Prepmt. when Posting` | Boolean |  | Kayıtta ön ödemeyi denetle | 32 |
| `Prepmt. Auto Update Frequency` | Option |  | Ön ödeme durumu güncelleme sıklığı (0 Hiçbir zaman, 1 Günlük, 2 Haftalık) | 33 |
| `Default Posting Date` | Enum |  | Varsayılan kayıt tarihi (0 Çalışma tarihi, 1 Tarih yok) | 35 |
| `Default Quantity to Ship` | Option |  | Varsayılan sevk miktarı (0 Kalan, 1 Boş) | 36 |
| `Post with Job Queue` | Boolean |  | İş kuyruğuyla kaydet | 38 |
| `Job Queue Category Code` | Code | 10 | İş kuyruğu kategorisi kodu | 39 |
| `Job Queue Priority for Post` | Integer |  | Kaydetme işinin önceliği | 40 |
| `Post & Print with Job Queue` | Boolean |  | İş kuyruğuyla kaydet ve yazdır | 41 |
| `Job Q. Prio. for Post & Print` | Integer |  | Kaydet ve yazdır işinin önceliği | 42 |
| `Notify On Success` | Boolean |  | Başarıda bildir | 43 |
| `VAT Bus. Posting Gr. (Price)` | Code | 20 | Fiyatta kullanılacak KDV iş muhasebe grubu | 44 |
| `Direct Debit Mandate Nos.` | Code | 20 | Otomatik tahsilat talimatı numara serisi | 45 |
| `Allow Document Deletion Before` | Date |  | Bu tarihten önceki belgelerin silinmesine izin | 46 |
| `Report Output Type` | Enum |  | Rapor çıktı türü (0 PDF, 3 Yazdır) | 47 |
| `Document Default Line Type` | Enum |  | Belgede varsayılan satır türü (0 boş, 1 Ana hesap, 2 Stok, 3 Kaynak, 4 Duran varlık, 5 Ek maliyet, 10 Dağıtım hesabı, 8000 Abonelik) | 49 |
| `Default Item Quantity` | Boolean |  | Miktar varsayılan olarak 1 gelsin | 50 |
| `Create Item from Description` | Boolean |  | Açıklama yazılınca stok kartı oluştur | 51 |
| `Archive Quotes` | Option |  | Teklifleri arşivle (0 Hiçbir zaman, 1 Soru, 2 Her zaman) | 52 |
| `Archive Orders` | Boolean |  | Siparişleri arşivle | 53 |
| `Archive Blanket Orders` | Boolean |  | Çerçeve siparişleri arşivle | 54 |
| `Archive Return Orders` | Boolean |  | İade siparişlerini arşivle | 55 |
| `Default G/L Account Quantity` | Boolean |  | Ana hesap satırında miktar 1 gelsin | 56 |
| `Create Item from Item No.` | Boolean |  | Stok numarası yazılınca kart oluştur; kaldırılacak | 57 |
| `Copy Customer Name to Entries` | Boolean |  | Müşteri adını hareketlere kopyala | 58 |
| `Ignore Updated Addresses` | Boolean |  | Kart adresindeki değişiklikleri belgeye sorma | 61 |
| `Skip Manual Reservation` | Boolean |  | Elle rezervasyonu atla | 65 |
| `Disable Search by Name` | Boolean |  | Ada göre aramayı kapat | 160 |
| `Allow Multiple Posting Groups` | Boolean |  | Birden çok muhasebe grubuna izin ver | 175 |
| `Check Multiple Posting Groups` | Enum |  | Birden çok muhasebe grubunu denetle | 176 |
| `Quote Validity Calculation` | DateFormula |  | Teklif geçerlilik süresi | 200 |
| `S. Invoice Template Name` | Code | 10 | Satış faturası günlük şablonu | 201 |
| `S. Cr. Memo Template Name` | Code | 10 | Satış alacak dekontu günlük şablonu | 202 |
| `S. Prep. Inv. Template Name` | Code | 10 | Ön ödeme satış faturası günlük şablonu | 203 |
| `S. Prep. Cr.Memo Template Name` | Code | 10 | Ön ödeme satış dekontu günlük şablonu | 204 |
| `IC Sales Invoice Template Name` | Code | 10 | Şirketler arası satış faturası günlük şablonu | 205 |
| `IC Sales Cr. Memo Templ. Name` | Code | 10 | Şirketler arası satış dekontu günlük şablonu | 206 |
| `Fin. Charge Jnl. Template Name` | Code | 10 | Gecikme faizi günlük şablonu | 207 |
| `Reminder Journal Template Name` | Code | 10 | İhtar günlük şablonu | 208 |
| `Reminder Journal Batch Name` | Code | 10 | İhtar günlük grubu | 209 |
| `Copy Line Descr. to G/L Entry` | Boolean |  | Satır açıklamasını muhasebe kaydına kopyala | 210 |
| `Fin. Charge Jnl. Batch Name` | Code | 10 | Gecikme faizi günlük grubu | 211 |
| `Canceled Issued Reminder Nos.` | Code | 20 | İptal edilen ihtar numara serisi | 393 |
| `Canc. Iss. Fin. Ch. Mem. Nos.` | Code | 20 | İptal edilen gecikme faizi numara serisi | 395 |
| `Write-in Product Type` | Option |  | Serbest yazılan ürünün satır türü (0 Stok, 1 Kaynak) | 5329 |
| `Write-in Product No.` | Code | 20 | Serbest yazılan ürünün numarası | 5330 |
| `Auto Post Non-Invt. via Whse.` | Enum |  | Stok dışı satırları depo belgesiyle kaydet (0 Yok, 1 Ekli/atanmış, 2 Hepsi) | 5775 |
| `Posted Return Receipt Nos.` | Code | 20 | Kaydedilmiş iade girişi numara serisi | 5800 |
| `Copy Cmts Ret.Ord. to Ret.Rcpt` | Boolean |  | Yorumları iade siparişinden iade girişine kopyala | 5801 |
| `Copy Cmts Ret.Ord. to Cr. Memo` | Boolean |  | Yorumları iade siparişinden dekonta kopyala | 5802 |
| `Return Order Nos.` | Code | 20 | İade siparişi numara serisi | 6600 |
| `Return Receipt on Credit Memo` | Boolean |  | Alacak dekontu kaydında iade girişi oluştur | 6601 |
| `Exact Cost Reversing Mandatory` | Boolean |  | Aynı maliyetle ters kayıt zorunlu | 6602 |
| `Price Calculation Method` | Enum |  | Fiyat hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7000 |
| `Price List Nos.` | Code | 20 | Fiyat listesi numara serisi | 7001 |
| `Allow Editing Active Price` | Boolean |  | Etkin fiyatların düzenlenmesine izin ver | 7002 |
| `Default Price List Code` | Code | 20 | Varsayılan fiyat listesi kodu | 7003 |
| `Use Customized Lookup` | Boolean |  | Özelleştirilmiş arama sayfalarını kullan | 7005 |
| `Customer Group Dimension Code` | Code | 20 | Müşteri grubu boyutu kodu | 7101 |
| `Salesperson Dimension Code` | Code | 20 | Satış temsilcisi boyutu kodu | 7102 |
| `Freight G/L Acc. No.` | Code | 20 | Navlun ana hesap numarası | 7103 |
| `Link Doc. Date To Posting Date` | Boolean |  | Belge tarihini kayıt tarihine bağla | 7104 |
| `Posting Date Check on Posting` | Boolean |  | Kayıtta kayıt tarihini doğrulat | 10500 |
| `Bank Deposit Nos.` | Code | 20 | Banka yatırma numara serisi; Bank Deposits eklentisi | 1690 |
| `Post Bank Deposits as Lump Sum` | Boolean |  | Banka yatırmayı toplu tutarla kaydet; Bank Deposits eklentisi | 1691 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Customer Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Quote Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Order Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Invoice Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Posted Invoice Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Credit Memo Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Posted Credit Memo Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Posted Shipment Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Reminder Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Issued Reminder Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Fin. Chrg. Memo Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Issued Fin. Chrg. M. Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Posted Prepmt. Inv. Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Posted Prepmt. Cr. Memo Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Blanket Order Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Job Queue Category Code` | [`Job Queue Category`](21-sistem.md#job-queue-category) | Code ile eşleşir |
| `VAT Bus. Posting Gr. (Price)` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `Direct Debit Mandate Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `S. Invoice Template Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Name ile eşleşir |
| `S. Cr. Memo Template Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Name ile eşleşir |
| `S. Prep. Inv. Template Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Name ile eşleşir |
| `S. Prep. Cr.Memo Template Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Name ile eşleşir |
| `IC Sales Invoice Template Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Name ile eşleşir |
| `IC Sales Cr. Memo Templ. Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Name ile eşleşir |
| `Fin. Charge Jnl. Template Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Name ile eşleşir |
| `Reminder Journal Template Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Name ile eşleşir |
| `Reminder Journal Batch Name` | [`Gen. Journal Batch`](01-finans.md#gen-journal-batch) | Name ile eşleşir; Journal Template Name = Reminder Journal Template Name; Reminder Journal Template Name ≠ '' iken |
| `Fin. Charge Jnl. Batch Name` | [`Gen. Journal Batch`](01-finans.md#gen-journal-batch) | Name ile eşleşir; Journal Template Name = Fin. Charge Jnl. Template Name; Fin. Charge Jnl. Template Name ≠ '' iken |
| `Canceled Issued Reminder Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Canc. Iss. Fin. Ch. Mem. Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Write-in Product No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Write-in Product Type = Item iken |
| `Write-in Product No.` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir; Write-in Product Type = Resource iken |
| `Posted Return Receipt Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Return Order Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Price List Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Default Price List Code` | [`Price List Header`](07-fiyat.md#price-list-header) | Code ile eşleşir |
| `Customer Group Dimension Code` | [`Dimension`](01-finans.md#dimension) | Code ile eşleşir |
| `Salesperson Dimension Code` | [`Dimension`](01-finans.md#dimension) | Code ile eşleşir |
| `Freight G/L Acc. No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Bank Deposit Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |

## Cancelled Document

İptal edilen belge ile iptal eden belgenin bağı

> Tablo numarası 1900. SQL adı: Business Central'da `[ŞİRKET ADI$Cancelled Document$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Cancelled Document]`.

**Birincil anahtar:** `Source ID`, `Cancelled Doc. No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Source ID` | Integer |  | Kaynak tablo numarası | 1 |
| `Cancelled Doc. No.` | Code | 20 | İptal edilen belge numarası | 2 |
| `Cancelled By Doc. No.` | Code | 20 | İptal eden belge numarası | 3 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Cancelled Doc. No.` | [`Sales Invoice Header`](#sales-invoice-header) | No. ile eşleşir; Source ID = 112 iken |
| `Cancelled Doc. No.` | [`Purch. Inv. Header`](06-satinalma.md#purch-inv-header) | No. ile eşleşir; Source ID = 122 iken |
| `Cancelled Doc. No.` | [`Sales Cr.Memo Header`](#sales-crmemo-header) | No. ile eşleşir; Source ID = 114 iken |
| `Cancelled Doc. No.` | [`Purch. Cr. Memo Hdr.`](06-satinalma.md#purch-cr-memo-hdr) | No. ile eşleşir; Source ID = 124 iken |
| `Cancelled By Doc. No.` | [`Sales Invoice Header`](#sales-invoice-header) | No. ile eşleşir; Source ID = 114 iken |
| `Cancelled By Doc. No.` | [`Purch. Inv. Header`](06-satinalma.md#purch-inv-header) | No. ile eşleşir; Source ID = 124 iken |
| `Cancelled By Doc. No.` | [`Sales Cr.Memo Header`](#sales-crmemo-header) | No. ile eşleşir; Source ID = 112 iken |
| `Cancelled By Doc. No.` | [`Purch. Cr. Memo Hdr.`](06-satinalma.md#purch-cr-memo-hdr) | No. ile eşleşir; Source ID = 122 iken |

## Sales Comment Line Archive

Arşivlenen satış belgelerinin yorumları

> Tablo numarası 5126. SQL adı: Business Central'da `[ŞİRKET ADI$Sales Comment Line Archive$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Sales Comment Line Archive]`.

**Birincil anahtar:** `Document Type`, `No.`, `Doc. No. Occurrence`, `Version No.`, `Document Line No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document Type` | Enum |  | Belge türü (0 Teklif, 1 Sipariş, 2 Fatura, 3 Alacak dekontu, 4 Çerçeve sipariş, 5 İade siparişi, 6 Sevkiyat, 7 Kaydedilmiş fatura, 8 Kaydedilmiş alacak dekontu, 9 Kaydedilmiş iade girişi) | 1 |
| `No.` | Code | 20 | Numara | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Date` | Date |  | Tarih | 4 |
| `Code` | Code | 10 | Kod | 5 |
| `Comment` | Text | 80 | Yorum | 6 |
| `Document Line No.` | Integer |  | Belge satır numarası | 7 |
| `Doc. No. Occurrence` | Integer |  | Belge numarasının kaçıncı kullanımı | 8 |
| `Version No.` | Integer |  | Sürüm numarası | 9 |

## Returns-Related Document

İade işleminde birlikte oluşturulan belgeler

> Tablo numarası 6670. SQL adı: Business Central'da `[ŞİRKET ADI$Returns-Related Document$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Returns-Related Document]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Document Type` | Enum |  | Belge türü (0 Satış siparişi, 1 Satış faturası, 2 Satış iade siparişi, 3 Satış alacak dekontu, 4 Satınalma siparişi, 5 Satınalma faturası, 6 Satınalma iade siparişi, 7 Satınalma alacak dekontu) | 2 |
| `No.` | Code | 20 | Numara | 3 |
