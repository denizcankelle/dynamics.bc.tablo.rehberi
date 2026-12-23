# Satınalma Modülü

[← Ana sayfa](../README.md) · 21 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`Purchase Header`](#purchase-header) | Açık satınalma belgesi başlıkları: teklif, sipariş, fatura, iade, alacak dekontu | 186 |
| [`Purchase Line`](#purchase-line) | Açık satınalma belgesi satırları | 272 |
| [`Purch. Rcpt. Header`](#purch-rcpt-header) | Kaydedilmiş mal girişi başlıkları | 96 |
| [`Purch. Rcpt. Line`](#purch-rcpt-line) | Kaydedilmiş mal girişi satırları | 156 |
| [`Purch. Inv. Header`](#purch-inv-header) | Kaydedilmiş satınalma faturası başlıkları | 127 |
| [`Purch. Inv. Line`](#purch-inv-line) | Kaydedilmiş satınalma faturası satırları | 168 |
| [`Purch. Cr. Memo Hdr.`](#purch-cr-memo-hdr) | Kaydedilmiş satınalma alacak dekontu başlıkları | 119 |
| [`Purch. Cr. Memo Line`](#purch-cr-memo-line) | Kaydedilmiş satınalma alacak dekontu satırları | 157 |
| [`Return Shipment Header`](#return-shipment-header) | Satıcıya kaydedilmiş iade sevkiyatı başlıkları | 89 |
| [`Return Shipment Line`](#return-shipment-line) | Satıcıya kaydedilmiş iade sevkiyatı satırları | 113 |
| [`Purchase Header Archive`](#purchase-header-archive) | Arşivlenen satınalma belgesi sürümlerinin başlıkları | 155 |
| [`Purchase Line Archive`](#purchase-line-archive) | Arşivlenen satınalma belgesi sürümlerinin satırları | 195 |
| [`Purch. Comment Line`](#purch-comment-line) | Satınalma belgelerinin yorumları | 7 |
| [`Item Charge Assignment (Purch)`](#item-charge-assignment-purch) | Satınalmada ek maliyetlerin (navlun, gümrük) satırlara dağıtımı | 20 |
| [`Over-Receipt Code`](#over-receipt-code) | Siparişten fazla teslim alma kuralları | 5 |
| [`Standard Purchase Code`](#standard-purchase-code) | Tekrar kullanılan satınalma satırı kümeleri | 3 |
| [`Standard Purchase Line`](#standard-purchase-line) | Tekrar kullanılan satınalma satırları | 12 |
| [`Standard Vendor Purchase Code`](#standard-vendor-purchase-code) | Satıcılara bağlanan standart satınalma kümeleri | 8 |
| [`Purchase Prepayment %`](#purchase-prepayment-) | Satınalmada ön ödeme oranları | 5 |
| [`Purchases & Payables Setup`](#purchases--payables-setup) | Satınalma ve borç kurulumu (tek satır) | 73 |
| [`Purch. Comment Line Archive`](#purch-comment-line-archive) | Arşivlenen satınalma belgelerinin yorumları | 9 |

## Purchase Header

Açık satınalma belgesi başlıkları: teklif, sipariş, fatura, iade, alacak dekontu

> Tablo numarası 38. SQL adı: Business Central'da `[ŞİRKET ADI$Purchase Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Purchase Header]`.

> Yalnızca açık belgeler buradadır. Kaydedilen fatura `Purch. Inv. Header`, mal girişi `Purch. Rcpt. Header` tablosundadır.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: E-Document Core `$e1d97edc-c239-46b4-8d84-6368bdf67c8b`; Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`; Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`; Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`; Withholding Tax `$c31ee575-3fc7-4388-98ee-d75aa2fc5f87`.

**Birincil anahtar:** `Document Type`, `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document Type` | Enum |  | Belge türü (0 Teklif, 1 Sipariş, 2 Fatura, 3 Alacak dekontu, 4 Çerçeve sipariş, 5 İade siparişi) | 1 |
| `Buy-from Vendor No.` | Code | 20 | Siparişin verildiği satıcı numarası | 2 |
| `No.` | Code | 20 | Belge numarası | 3 |
| `Pay-to Vendor No.` | Code | 20 | Ödeme yapılacak satıcı numarası | 4 |
| `Pay-to Name` | Text | 100 | Ödeme yapılacak satıcı: ad | 5 |
| `Pay-to Name 2` | Text | 50 | Ödeme yapılacak satıcı: adın devamı | 6 |
| `Pay-to Address` | Text | 100 | Ödeme yapılacak satıcı: adres | 7 |
| `Pay-to Address 2` | Text | 50 | Ödeme yapılacak satıcı: adresin devamı | 8 |
| `Pay-to City` | Text | 30 | Ödeme yapılacak satıcı: il/ilçe | 9 |
| `Pay-to Contact` | Text | 100 | Ödeme yapılacak satıcı: ilgili kişi | 10 |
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
| `Expected Receipt Date` | Date |  | Beklenen teslim alma tarihi | 21 |
| `Posting Description` | Text | 100 | Kayıt açıklaması | 22 |
| `Payment Terms Code` | Code | 10 | Ödeme koşulu kodu | 23 |
| `Due Date` | Date |  | Vade tarihi | 24 |
| `Payment Discount %` | Decimal |  | Peşin ödeme iskontosu (%) | 25 |
| `Pmt. Discount Date` | Date |  | Peşin ödeme iskontosu tarihi | 26 |
| `Shipment Method Code` | Code | 10 | Teslim şekli kodu | 27 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 28 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 29 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 30 |
| `Vendor Posting Group` | Code | 20 | Satıcı muhasebe grubu | 31 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 32 |
| `Currency Factor` | Decimal |  | Kur çarpanı (döviz tutarı / yerel tutar) | 33 |
| `Prices Including VAT` | Boolean |  | Fiyatlar KDV dahil | 35 |
| `Invoice Disc. Code` | Code | 20 | Fatura iskontosu kodu | 37 |
| `Language Code` | Code | 10 | Dil kodu | 41 |
| `Format Region` | Text | 80 | Sayı ve tarih biçimi bölgesi | 42 |
| `Purchaser Code` | Code | 20 | Satınalma temsilcisi kodu | 43 |
| `Order Class` | Code | 10 | Sipariş sınıfı | 45 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Purch. Comment Line | 46 |
| `No. Printed` | Integer |  | Yazdırılma sayısı | 47 |
| `On Hold` | Code | 3 | Beklemede işareti | 51 |
| `Applies-to Doc. Type` | Enum |  | Kapatılacak belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 52 |
| `Applies-to Doc. No.` | Code | 20 | Kapatılacak belge numarası | 53 |
| `Bal. Account No.` | Code | 20 | Karşı hesap numarası | 55 |
| `Recalculate Invoice Disc.` | Boolean |  | Fatura iskontosu yeniden hesaplanmalı; FlowField, SQL'de yok, kaynağı Purchase Line | 56 |
| `Receive` | Boolean |  | Teslim alınacak (kayıt seçeneği) | 57 |
| `Invoice` | Boolean |  | Faturalanacak (kayıt seçeneği) | 58 |
| `Print Posted Documents` | Boolean |  | Kaydedilen belgeleri yazdır | 59 |
| `Amount` | Decimal |  | Tutar; FlowField, SQL'de yok, kaynağı Purchase Line | 60 |
| `Amount Including VAT` | Decimal |  | KDV dahil tutar; FlowField, SQL'de yok, kaynağı Purchase Line | 61 |
| `Receiving No.` | Code | 20 | Oluşacak mal girişi numarası | 62 |
| `Posting No.` | Code | 20 | Oluşacak kayıtlı belge numarası | 63 |
| `Last Receiving No.` | Code | 20 | Son mal girişi numarası | 64 |
| `Last Posting No.` | Code | 20 | Son kayıtlı belge numarası | 65 |
| `Vendor Order No.` | Code | 35 | Satıcının sipariş numarası | 66 |
| `Vendor Shipment No.` | Code | 35 | Satıcının sevkiyat (irsaliye) numarası | 67 |
| `Vendor Invoice No.` | Code | 35 | Satıcının fatura numarası | 68 |
| `Vendor Cr. Memo No.` | Code | 35 | Satıcının alacak dekontu numarası | 69 |
| `VAT Registration No.` | Text | 20 | Vergi kimlik numarası (KDV sicil no) | 70 |
| `Sell-to Customer No.` | Code | 20 | Siparişi veren müşteri numarası | 72 |
| `Reason Code` | Code | 10 | Neden kodu | 73 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 74 |
| `Transaction Type` | Code | 10 | İşlem türü (Intrastat) | 76 |
| `Transport Method` | Code | 10 | Taşıma yöntemi (Intrastat) | 77 |
| `VAT Country/Region Code` | Code | 10 | KDV ülke/bölge kodu | 78 |
| `Buy-from Vendor Name` | Text | 100 | Sipariş verilen satıcı: satıcı adı | 79 |
| `Buy-from Vendor Name 2` | Text | 50 | Sipariş verilen satıcı: satıcı adının devamı | 80 |
| `Buy-from Address` | Text | 100 | Sipariş verilen satıcı: adres | 81 |
| `Buy-from Address 2` | Text | 50 | Sipariş verilen satıcı: adresin devamı | 82 |
| `Buy-from City` | Text | 30 | Sipariş verilen satıcı: il/ilçe | 83 |
| `Buy-from Contact` | Text | 100 | Sipariş verilen satıcı: ilgili kişi | 84 |
| `Pay-to Post Code` | Code | 20 | Ödeme yapılacak satıcı: posta kodu | 85 |
| `Pay-to County` | Text | 30 | Ödeme yapılacak satıcı: bölge/eyalet | 86 |
| `Pay-to Country/Region Code` | Code | 10 | Ödeme yapılacak satıcı: ülke/bölge kodu | 87 |
| `Buy-from Post Code` | Code | 20 | Sipariş verilen satıcı: posta kodu | 88 |
| `Buy-from County` | Text | 30 | Sipariş verilen satıcı: bölge/eyalet | 89 |
| `Buy-from Country/Region Code` | Code | 10 | Sipariş verilen satıcı: ülke/bölge kodu | 90 |
| `Ship-to Post Code` | Code | 20 | Sevk adresi: posta kodu | 91 |
| `Ship-to County` | Text | 30 | Sevk adresi: bölge/eyalet | 92 |
| `Ship-to Country/Region Code` | Code | 10 | Sevk adresi: ülke/bölge kodu | 93 |
| `Bal. Account Type` | Enum |  | Karşı hesap türü (0 Ana hesap, 1 Banka hesabı) | 94 |
| `Order Address Code` | Code | 10 | Sipariş adresi kodu | 95 |
| `Entry Point` | Code | 10 | Giriş noktası | 97 |
| `Correction` | Boolean |  | Düzeltme kaydı (borç/alacak eksi tutarla) | 98 |
| `Document Date` | Date |  | Belge tarihi | 99 |
| `Area` | Code | 10 | Alan (Intrastat) | 101 |
| `Transaction Specification` | Code | 10 | İşlem ayrıntısı (Intrastat) | 102 |
| `Payment Method Code` | Code | 10 | Ödeme yöntemi kodu | 104 |
| `No. Series` | Code | 20 | Numara serisi | 107 |
| `Posting No. Series` | Code | 20 | Kayıt numara serisi | 108 |
| `Receiving No. Series` | Code | 20 | Mal girişi numara serisi | 109 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 114 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi | 115 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 116 |
| `Applies-to ID` | Code | 50 | Kapama işareti (aynı değeri taşıyan kayıtlar birlikte kapatılır) | 118 |
| `VAT Base Discount %` | Decimal |  | KDV matrahı iskontosu (%) | 119 |
| `Status` | Enum |  | Durum (0 Açık, 1 Serbest bırakıldı, 2 Onay bekliyor, 3 Ön ödeme bekliyor) | 120 |
| `Invoice Discount Calculation` | Option |  | Fatura iskontosu hesaplama türü (0 Yok, 1 Yüzde, 2 Tutar) | 121 |
| `Invoice Discount Value` | Decimal |  | Fatura iskontosu değeri | 122 |
| `Send IC Document` | Boolean |  | Şirketler arası belge gönder | 123 |
| `IC Status` | Enum |  | Şirketler arası durum (0 Yeni, 1 Bekliyor, 2 Gönderildi) | 124 |
| `Buy-from IC Partner Code` | Code | 20 | Sipariş verilen satıcı: şirketler arası ortak kodu | 125 |
| `Pay-to IC Partner Code` | Code | 20 | Ödeme yapılacak satıcı: şirketler arası ortak kodu | 126 |
| `IC Reference Document No.` | Code | 20 | Şirketler arası referans belge numarası | 127 |
| `IC Direction` | Enum |  | Şirketler arası yön (0 Giden, 1 Gelen) | 129 |
| `Prepayment No.` | Code | 20 | Ön ödeme faturası numarası | 130 |
| `Last Prepayment No.` | Code | 20 | Son ön ödeme faturası numarası | 131 |
| `Prepmt. Cr. Memo No.` | Code | 20 | Ön ödeme alacak dekontu numarası | 132 |
| `Last Prepmt. Cr. Memo No.` | Code | 20 | Son ön ödeme alacak dekontu numarası | 133 |
| `Prepayment %` | Decimal |  | Ön ödeme (avans) oranı (%) | 134 |
| `Prepayment No. Series` | Code | 20 | Ön ödeme numara serisi | 135 |
| `Compress Prepayment` | Boolean |  | Ön ödeme satırlarını birleştir | 136 |
| `Prepayment Due Date` | Date |  | Ön ödeme vade tarihi | 137 |
| `Prepmt. Cr. Memo No. Series` | Code | 20 | Ön ödeme alacak dekontu numara serisi | 138 |
| `Prepmt. Posting Description` | Text | 100 | Ön ödeme kayıt açıklaması | 139 |
| `Prepmt. Pmt. Discount Date` | Date |  | Ön ödeme peşin iskontosu tarihi | 142 |
| `Prepmt. Payment Terms Code` | Code | 10 | Ön ödemenin ödeme koşulu kodu | 143 |
| `Prepmt. Payment Discount %` | Decimal |  | Ön ödeme peşin iskontosu (%) | 144 |
| `Spend Request No.` | Code | 20 | Harcama talebi numarası | 146 |
| `Spend Request Close` | Boolean |  | Harcama talebini kapat | 147 |
| `Quote No.` | Code | 20 | Teklif numarası | 151 |
| `Job Queue Status` | Enum |  | İş kuyruğu durumu (0 boş, 1 Kayıt için sırada, 2 Hata, 3 Kayıt) | 160 |
| `Job Queue Entry ID` | Guid |  | İş kuyruğu kaydı | 161 |
| `Incoming Document Entry No.` | Integer |  | Gelen belge kayıt numarası | 165 |
| `Creditor No.` | Code | 20 | Alacaklı numarası | 170 |
| `Payment Reference` | Code | 50 | Ödeme referansı | 171 |
| `Invoice Received Date` | Date |  | Faturanın alındığı tarih | 175 |
| `Journal Templ. Name` | Code | 10 | Günlük şablonu adı | 178 |
| `VAT Reporting Date` | Date |  | KDV raporlama tarihi | 179 |
| `Self-Billing Invoice` | Boolean |  | Kendi kendine faturalama | 180 |
| `Ship-to Phone No.` | Text | 30 | Sevk adresi: telefon | 210 |
| `A. Rcd. Not Inv. Ex. VAT (LCY)` | Decimal |  | Alınıp faturalanmayan tutar (KDV hariç), yerel para biriminde; FlowField, SQL'de yok, kaynağı Purchase Line | 300 |
| `Amt. Rcd. Not Invoiced (LCY)` | Decimal |  | Alınıp faturalanmayan tutar, yerel para biriminde; FlowField, SQL'de yok, kaynağı Purchase Line | 301 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Remit-to Code` | Code | 20 | Ödeme adresi: kod | 1000 |
| `Invoice Discount Amount` | Decimal |  | Fatura iskontosu tutarı; FlowField, SQL'de yok, kaynağı Purchase Line | 1305 |
| `No. of Archived Versions` | Integer |  | Arşivlenen sürüm sayısı; FlowField, SQL'de yok, kaynağı Purchase Header Archive | 5043 |
| `Doc. No. Occurrence` | Integer |  | Belge numarasının kaçıncı kullanımı | 5048 |
| `Campaign No.` | Code | 20 | Kampanya numarası | 5050 |
| `Buy-from Contact No.` | Code | 20 | Sipariş verilen satıcı: ilgili kişi numarası | 5052 |
| `Pay-to Contact No.` | Code | 20 | Ödeme yapılacak satıcı: ilgili kişi numarası | 5053 |
| `Buy-from Vendor Templ. Code` | Code | 20 | Sipariş verilen satıcı: satıcı şablonu kodu | 5056 |
| `Pay-to Vendor Templ. Code` | Code | 20 | Ödeme yapılacak satıcı: satıcı şablonu kodu | 5057 |
| `Responsibility Center` | Code | 10 | Sorumluluk merkezi | 5700 |
| `Partially Invoiced` | Boolean |  | Kısmen faturalandı; FlowField, SQL'de yok, kaynağı Purchase Line | 5751 |
| `Completely Received` | Boolean |  | Tamamı teslim alındı; FlowField, SQL'de yok, kaynağı Purchase Line | 5752 |
| `Posting from Whse. Ref.` | Integer |  | Kayıt depodan yapılıyor | 5753 |
| `Location Filter` | Code | 10 | Lokasyon süzgeci; FlowFilter, SQL'de yok | 5754 |
| `Received Not Invoiced` | Boolean |  | Alınıp faturalanmayan; FlowField, SQL'de yok, kaynağı Purchase Line | 5755 |
| `Requested Receipt Date` | Date |  | İstenen teslim alma tarihi | 5790 |
| `Promised Receipt Date` | Date |  | Söz verilen teslim alma tarihi | 5791 |
| `Lead Time Calculation` | DateFormula |  | Tedarik süresi formülü | 5792 |
| `Inbound Whse. Handling Time` | DateFormula |  | Depo giriş hazırlık süresi | 5793 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 5796 |
| `Vendor Authorization No.` | Code | 35 | Satıcının iade onay numarası | 5800 |
| `Return Shipment No.` | Code | 20 | İade sevkiyatı numarası | 5801 |
| `Return Shipment No. Series` | Code | 20 | İade sevkiyatı numara serisi | 5802 |
| `Ship` | Boolean |  | Sevk edilecek (kayıt seçeneği) | 5803 |
| `Last Return Shipment No.` | Code | 20 | Son iade sevkiyatı numarası | 5804 |
| `Receipt on Invoice` | Boolean |  | Faturayla mal girişi yap | 5850 |
| `Price Calculation Method` | Enum |  | Fiyat hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7000 |
| `Assigned User ID` | Code | 50 | Atanan kullanıcı | 9000 |
| `Pending Approvals` | Integer |  | Bekleyen onay sayısı; FlowField, SQL'de yok, kaynağı Approval Entry | 9001 |
| `Doc. Amount Incl. VAT` | Decimal |  | Belgenin KDV dahil tutarı (denetim için) | 11301 |
| `Doc. Amount VAT` | Decimal |  | Belgenin KDV tutarı (denetim için) | 11302 |
| `E-Document Link` | Guid |  | Bağlı e-belgenin SystemId değeri; E-Document Core eklentisi | 6100 |
| `Amount Incl. VAT To Inv.` | Decimal |  | Faturalanacak KDV dahil tutar; FlowField, SQL'de yok, kaynağı Purchase Line; E-Document Core eklentisi | 6101 |
| `Recurring Billing` | Boolean |  | Abonelik faturalamasından oluştu; Subscription Billing eklentisi | 8051 |
| `Sustainability Lines Exist` | Boolean |  | Sürdürülebilirlik satırı var; FlowField, SQL'de yok, kaynağı Purchase Line; Sustainability eklentisi | 6210 |
| `Emission C02` | Decimal |  | CO2 emisyonu; FlowField, SQL'de yok, kaynağı Purchase Line; Sustainability eklentisi | 6211 |
| `Emission CH4` | Decimal |  | CH4 emisyonu; FlowField, SQL'de yok, kaynağı Purchase Line; Sustainability eklentisi | 6212 |
| `Emission N2O` | Decimal |  | N2O emisyonu; FlowField, SQL'de yok, kaynağı Purchase Line; Sustainability eklentisi | 6213 |
| `Posted Emission C02` | Decimal |  | Kaydedilmiş CO2 emisyonu; FlowField, SQL'de yok, kaynağı Purchase Line; Sustainability eklentisi | 6214 |
| `Posted Emission CH4` | Decimal |  | Kaydedilmiş CH4 emisyonu; FlowField, SQL'de yok, kaynağı Purchase Line; Sustainability eklentisi | 6215 |
| `Posted Emission N2O` | Decimal |  | Kaydedilmiş N2O emisyonu; FlowField, SQL'de yok, kaynağı Purchase Line; Sustainability eklentisi | 6216 |
| `Energy Consumption` | Decimal |  | Enerji tüketimi; FlowField, SQL'de yok, kaynağı Purchase Line; Sustainability eklentisi | 6217 |
| `Posted Energy Consumption` | Decimal |  | Kaydedilmiş enerji tüketimi; FlowField, SQL'de yok, kaynağı Purchase Line; Sustainability eklentisi | 6218 |
| `Total Emission Cost` | Decimal |  | Toplam emisyon maliyeti; FlowField, SQL'de yok, kaynağı Purchase Line; Sustainability eklentisi | 6219 |
| `Posted Total Emission Cost` | Decimal |  | Kaydedilmiş toplam emisyon maliyeti; FlowField, SQL'de yok, kaynağı Purchase Line; Sustainability eklentisi | 6220 |
| `Subc. Location Code` | Code | 10 | Fasoncu lokasyonu kodu; Subcontracting eklentisi | 20520 |
| `Subc. Order` | Boolean |  | Fason siparişi mi; FlowField, SQL'de yok, kaynağı Purchase Line; Subcontracting eklentisi | 20521 |
| `Applicable For Serv. Decl.` | Boolean |  | Hizmet beyanına girer; Service Declaration eklentisi | 5010 |
| `Wthldg. Tax Bus. Post. Group` | Code | 20 | Stopaj iş muhasebe grubu; Withholding Tax eklentisi | 6784 |
| `Withholding Tax Amount` | Decimal |  | Stopaj tutarı; Withholding Tax eklentisi | 6785 |
| `WHT Actual Vendor No.` | Code | 20 | Stopajın gerçek satıcı numarası; Withholding Tax eklentisi | 6793 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Buy-from Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Pay-to Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Pay-to Name` | [`Vendor`](03-satici.md#vendor) | Name ile eşleşir |
| `Pay-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Pay-to Country/Region Code = '' iken |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Code ile eşleşir; Customer No. = Sell-to Customer No. |
| `Ship-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Ship-to Country/Region Code = '' iken |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Code ile eşleşir |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Code ile eşleşir |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Vendor Posting Group` | [`Vendor Posting Group`](03-satici.md#vendor-posting-group) | Code ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |
| `Purchaser Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Code ile eşleşir |
| `Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Bal. Account Type = G/L Account iken |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Bal. Account Type = Bank Account iken |
| `Last Receiving No.` | [`Purch. Rcpt. Header`](#purch-rcpt-header) | No. ile eşleşir |
| `Last Posting No.` | [`Purch. Inv. Header`](#purch-inv-header) | No. ile eşleşir |
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Code ile eşleşir |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Code ile eşleşir |
| `VAT Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Buy-from Vendor Name` | [`Vendor`](03-satici.md#vendor) | Name ile eşleşir |
| `Buy-from City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Buy-from Country/Region Code = '' iken |
| `Pay-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir; Pay-to Country/Region Code = '' iken |
| `Pay-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Buy-from Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir; Buy-from Country/Region Code = '' iken |
| `Buy-from Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Ship-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir; Ship-to Country/Region Code = '' iken |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Order Address Code` | [`Order Address`](03-satici.md#order-address) | Code ile eşleşir; Vendor No. = Buy-from Vendor No. |
| `Entry Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Code ile eşleşir |
| `Area` | [`Area`](20-genel.md#area) | Code ile eşleşir |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Code ile eşleşir |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Receiving No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `Buy-from IC Partner Code` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Code ile eşleşir |
| `Pay-to IC Partner Code` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Code ile eşleşir |
| `Last Prepayment No.` | [`Purch. Inv. Header`](#purch-inv-header) | No. ile eşleşir |
| `Last Prepmt. Cr. Memo No.` | [`Purch. Cr. Memo Hdr.`](#purch-cr-memo-hdr) | No. ile eşleşir |
| `Prepayment No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Prepmt. Cr. Memo No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Prepmt. Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Code ile eşleşir |
| `Spend Request No.` | [`Spend Request`](01-finans.md#spend-request) | No. ile eşleşir |
| `Incoming Document Entry No.` | [`Incoming Document`](21-sistem.md#incoming-document) | Entry No. ile eşleşir |
| `Journal Templ. Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Name ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Remit-to Code` | [`Remit Address`](03-satici.md#remit-address) | Code ile eşleşir; Vendor No. = Buy-from Vendor No. |
| `Campaign No.` | [`Campaign`](16-crm.md#campaign) | No. ile eşleşir |
| `Buy-from Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Pay-to Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Buy-from Vendor Templ. Code` | [`Vendor Templ.`](03-satici.md#vendor-templ) | Code ile eşleşir |
| `Pay-to Vendor Templ. Code` | [`Vendor Templ.`](03-satici.md#vendor-templ) | Code ile eşleşir |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Return Shipment No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Last Return Shipment No.` | [`Return Shipment Header`](#return-shipment-header) | No. ile eşleşir |
| `Assigned User ID` | [`User Setup`](21-sistem.md#user-setup) | User ID ile eşleşir |
| `Subc. Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Wthldg. Tax Bus. Post. Group` | [`Wthldg. Tax Bus. Post. Group`](29-diger-eklentiler.md#wthldg-tax-bus-post-group) | Code ile eşleşir |
| `WHT Actual Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |

## Purchase Line

Açık satınalma belgesi satırları

> Tablo numarası 39. SQL adı: Business Central'da `[ŞİRKET ADI$Purchase Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Purchase Line]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: E-Document Core `$e1d97edc-c239-46b4-8d84-6368bdf67c8b`; Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`; Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`; Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`; Withholding Tax `$c31ee575-3fc7-4388-98ee-d75aa2fc5f87`; Automatic Account Codes `$639580c8-7356-11ed-a1eb-0242ac120002`.

**Birincil anahtar:** `Document Type`, `Document No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document Type` | Enum |  | Belge türü (0 Teklif, 1 Sipariş, 2 Fatura, 3 Alacak dekontu, 4 Çerçeve sipariş, 5 İade siparişi) | 1 |
| `Buy-from Vendor No.` | Code | 20 | Siparişin verildiği satıcı numarası | 2 |
| `Document No.` | Code | 20 | Belge numarası | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Type` | Enum |  | Tür (0 boş, 1 Ana hesap, 2 Stok, 3 Kaynak, 4 Duran varlık, 5 Ek maliyet, 10 Dağıtım hesabı) | 5 |
| `No.` | Code | 20 | Stok, hesap veya kaynak numarası (Type alanına göre) | 6 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 7 |
| `Posting Group` | Code | 20 | Muhasebe grubu | 8 |
| `Expected Receipt Date` | Date |  | Beklenen teslim alma tarihi | 10 |
| `Description` | Text | 100 | Açıklama | 11 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 12 |
| `Unit of Measure` | Text | 50 | Ölçü birimi | 13 |
| `Quantity` | Decimal |  | Miktar | 15 |
| `Outstanding Quantity` | Decimal |  | Açık (bekleyen) miktar | 16 |
| `Qty. to Invoice` | Decimal |  | Faturalanacak miktar | 17 |
| `Qty. to Receive` | Decimal |  | Teslim alınacak miktar | 18 |
| `Direct Unit Cost` | Decimal |  | Doğrudan birim maliyet (alış fiyatı) | 22 |
| `Unit Cost (LCY)` | Decimal |  | Birim maliyet, yerel para biriminde | 23 |
| `VAT %` | Decimal |  | KDV oranı (%) | 25 |
| `Line Discount %` | Decimal |  | Satır iskontosu (%) | 27 |
| `Line Discount Amount` | Decimal |  | Satır iskontosu tutarı | 28 |
| `Amount` | Decimal |  | Tutar | 29 |
| `Amount Including VAT` | Decimal |  | KDV dahil tutar | 30 |
| `Unit Price (LCY)` | Decimal |  | Birim satış fiyatı, yerel para biriminde | 31 |
| `Allow Invoice Disc.` | Boolean |  | Fatura iskontosuna izin ver | 32 |
| `Gross Weight` | Decimal |  | Brüt ağırlık | 34 |
| `Net Weight` | Decimal |  | Net ağırlık | 35 |
| `Units per Parcel` | Decimal |  | Koli başına birim | 36 |
| `Unit Volume` | Decimal |  | Birim hacim | 37 |
| `Appl.-to Item Entry` | Integer |  | Kapatılacak stok hareketi numarası | 38 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 40 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 41 |
| `Job No.` | Code | 20 | Proje numarası | 45 |
| `Indirect Cost %` | Decimal |  | Dolaylı maliyet (%) | 54 |
| `Recalculate Invoice Disc.` | Boolean |  | Fatura iskontosu yeniden hesaplanmalı | 56 |
| `Outstanding Amount` | Decimal |  | Açık (bekleyen) tutar | 57 |
| `Qty. Rcd. Not Invoiced` | Decimal |  | Alınıp faturalanmayan miktar | 58 |
| `Amt. Rcd. Not Invoiced` | Decimal |  | Alınıp faturalanmayan tutar | 59 |
| `Quantity Received` | Decimal |  | Teslim alınan miktar | 60 |
| `Quantity Invoiced` | Decimal |  | Faturalanan miktar | 61 |
| `Receipt No.` | Code | 20 | Mal girişi numarası | 63 |
| `Receipt Line No.` | Integer |  | Mal girişi satır numarası | 64 |
| `Order No.` | Code | 20 | Sipariş numarası | 65 |
| `Order Line No.` | Integer |  | Sipariş satır numarası | 66 |
| `Profit %` | Decimal |  | Kâr oranı (%) | 67 |
| `Pay-to Vendor No.` | Code | 20 | Ödeme yapılacak satıcı numarası | 68 |
| `Inv. Discount Amount` | Decimal |  | Fatura iskontosu tutarı | 69 |
| `Vendor Item No.` | Text | 50 | Satıcının ürün numarası | 70 |
| `Sales Order No.` | Code | 20 | Satış siparişi numarası | 71 |
| `Sales Order Line No.` | Integer |  | Satış siparişi satır numarası | 72 |
| `Drop Shipment` | Boolean |  | Doğrudan sevkiyat (satıcıdan müşteriye) | 73 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 74 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 75 |
| `VAT Calculation Type` | Enum |  | KDV hesaplama türü (0 Normal KDV, 1 Sorumlu sıfatıyla KDV, 2 Tamamı KDV, 3 Satış vergisi, 4 KDV'ye tabi değil) | 77 |
| `Transaction Type` | Code | 10 | İşlem türü (Intrastat) | 78 |
| `Transport Method` | Code | 10 | Taşıma yöntemi (Intrastat) | 79 |
| `Attached to Line No.` | Integer |  | Bağlı olduğu satır numarası | 80 |
| `Entry Point` | Code | 10 | Giriş noktası | 81 |
| `Area` | Code | 10 | Alan (Intrastat) | 82 |
| `Transaction Specification` | Code | 10 | İşlem ayrıntısı (Intrastat) | 83 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 85 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi | 86 |
| `Tax Group Code` | Code | 20 | Satış vergisi grubu kodu | 87 |
| `Use Tax` | Boolean |  | Kullanım vergisi | 88 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 89 |
| `VAT Prod. Posting Group` | Code | 20 | KDV ürün muhasebe grubu | 90 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 91 |
| `Outstanding Amount (LCY)` | Decimal |  | Açık (bekleyen) tutar, yerel para biriminde | 92 |
| `Amt. Rcd. Not Invoiced (LCY)` | Decimal |  | Alınıp faturalanmayan tutar, yerel para biriminde | 93 |
| `Reserved Quantity` | Decimal |  | Rezerve miktar; FlowField, SQL'de yok, kaynağı Reservation Entry | 95 |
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
| `Outstanding Amt. Ex. VAT (LCY)` | Decimal |  | Açık tutar (KDV hariç), yerel para biriminde | 140 |
| `A. Rcd. Not Inv. Ex. VAT (LCY)` | Decimal |  | Alınıp faturalanmayan tutar (KDV hariç), yerel para biriminde | 141 |
| `Pmt. Discount Amount` | Decimal |  | Peşin iskontosu tutarı | 145 |
| `Prepmt. Pmt. Discount Amount` | Decimal |  | Ön ödeme peşin iskontosu tutarı | 146 |
| `Spend Request No.` | Code | 20 | Harcama talebi numarası | 147 |
| `Spend Request Close` | Boolean |  | Harcama talebini kapat | 148 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Job Task No.` | Code | 20 | Proje görevi numarası | 1001 |
| `Job Line Type` | Enum |  | Proje satır türü (0 boş, 1 Bütçe, 2 Faturalanabilir, 3 Bütçe ve faturalanabilir) | 1002 |
| `Job Unit Price` | Decimal |  | Proje birim fiyatı | 1003 |
| `Job Total Price` | Decimal |  | Proje toplam fiyatı | 1004 |
| `Job Line Amount` | Decimal |  | Proje satır tutarı | 1005 |
| `Job Line Discount Amount` | Decimal |  | Proje satır iskontosu tutarı | 1006 |
| `Job Line Discount %` | Decimal |  | Proje satır iskontosu (%) | 1007 |
| `Job Unit Price (LCY)` | Decimal |  | Proje birim fiyatı, yerel para biriminde | 1008 |
| `Job Total Price (LCY)` | Decimal |  | Proje toplam fiyatı, yerel para biriminde | 1009 |
| `Job Line Amount (LCY)` | Decimal |  | Proje satır tutarı, yerel para biriminde | 1010 |
| `Job Line Disc. Amount (LCY)` | Decimal |  | Proje satır iskontosu tutarı, yerel para biriminde | 1011 |
| `Job Currency Factor` | Decimal |  | Proje kur çarpanı | 1012 |
| `Job Currency Code` | Code | 20 | Proje para birimi kodu | 1013 |
| `Job Planning Line No.` | Integer |  | Proje planlama satırı numarası | 1019 |
| `Job Remaining Qty.` | Decimal |  | Projede kalan miktar | 1030 |
| `Job Remaining Qty. (Base)` | Decimal |  | Projede kalan miktar (temel birimde) | 1031 |
| `Deferral Code` | Code | 10 | Erteleme şablonu kodu | 1700 |
| `Returns Deferral Start Date` | Date |  | İadede erteleme başlangıç tarihi | 1702 |
| `Selected Alloc. Account No.` | Code | 20 | Seçilen dağıtım hesabı | 2675 |
| `Alloc. Acc. Modified by User` | Boolean |  | Dağıtım kullanıcı tarafından değiştirildi; FlowField, SQL'de yok, kaynağı Microsoft | 2677 |
| `Allocation Account No.` | Code | 20 | Dağıtım hesabı numarası | 2678 |
| `Alloc. Purch. Line SystemId` | Guid |  | Dağıtılan alış satırının SystemId değeri | 2679 |
| `Invoicing From Line SystemId` | Guid |  | Faturalanan satırın SystemId değeri | 2700 |
| `Matched Order Lines` | Integer |  | Eşleşen sipariş satırı sayısı; FlowField, SQL'de yok, kaynağı Matched Order Line | 2701 |
| `Matched Inv./Cr. Memo Lines` | Integer |  | Eşleşen fatura/dekont satırı sayısı; FlowField, SQL'de yok, kaynağı Matched Order Line | 2702 |
| `Variant Code` | Code | 10 | Varyant kodu | 5402 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 5403 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 5404 |
| `Qty. Rounding Precision` | Decimal |  | Miktar yuvarlama hassasiyeti | 5405 |
| `Qty. Rounding Precision (Base)` | Decimal |  | Miktar yuvarlama hassasiyeti (temel birimde) | 5406 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 5407 |
| `Quantity (Base)` | Decimal |  | Miktar (temel birimde) | 5415 |
| `Outstanding Qty. (Base)` | Decimal |  | Açık (bekleyen) miktar (temel birimde) | 5416 |
| `Qty. to Invoice (Base)` | Decimal |  | Faturalanacak miktar (temel birimde) | 5417 |
| `Qty. to Receive (Base)` | Decimal |  | Teslim alınacak miktar (temel birimde) | 5418 |
| `Qty. Rcd. Not Invoiced (Base)` | Decimal |  | Alınıp faturalanmayan miktar (temel birimde) | 5458 |
| `Qty. Received (Base)` | Decimal |  | Teslim alınan miktar (temel birimde) | 5460 |
| `Qty. Invoiced (Base)` | Decimal |  | Faturalanan miktar (temel birimde) | 5461 |
| `Reserved Qty. (Base)` | Decimal |  | Rezerve miktar (temel birimde); FlowField, SQL'de yok, kaynağı Reservation Entry | 5495 |
| `FA Posting Date` | Date |  | Duran varlık kayıt tarihi | 5600 |
| `FA Posting Type` | Enum |  | Duran varlık kayıt türü (0 boş, 1 Edinme maliyeti, 2 Bakım, 4 Değer artışı) | 5601 |
| `Depreciation Book Code` | Code | 10 | Amortisman defteri kodu | 5602 |
| `Salvage Value` | Decimal |  | Hurda değeri | 5603 |
| `Depr. until FA Posting Date` | Boolean |  | Kayıt tarihine kadar amortisman ayır | 5605 |
| `Depr. Acquisition Cost` | Boolean |  | Edinme maliyetine amortisman ayır | 5606 |
| `Maintenance Code` | Code | 10 | Bakım kodu | 5609 |
| `Insurance No.` | Code | 20 | Sigorta poliçesi numarası | 5610 |
| `Budgeted FA No.` | Code | 20 | Bütçelenen duran varlık numarası | 5611 |
| `Duplicate in Depreciation Book` | Code | 10 | Kopyalanacak amortisman defteri | 5612 |
| `Use Duplication List` | Boolean |  | Kopyalama listesini kullan | 5613 |
| `Responsibility Center` | Code | 10 | Sorumluluk merkezi | 5700 |
| `Item Category Code` | Code | 20 | Stok kategorisi kodu | 5709 |
| `Nonstock` | Boolean |  | Katalog ürünü | 5710 |
| `Purchasing Code` | Code | 10 | Satınalma kodu | 5711 |
| `Special Order` | Boolean |  | Özel sipariş | 5713 |
| `Special Order Sales No.` | Code | 20 | Özel siparişin satış numarası | 5714 |
| `Special Order Sales Line No.` | Integer |  | Özel siparişin satış satır numarası | 5715 |
| `Item Reference No.` | Code | 50 | Ürün referans numarası | 5725 |
| `Item Reference Unit of Measure` | Code | 10 | Ürün referansının ölçü birimi | 5726 |
| `Item Reference Type` | Enum |  | Ürün referansı türü (0 boş, 1 Müşteri, 2 Satıcı, 3 Barkod) | 5727 |
| `Item Reference Type No.` | Code | 30 | Ürün referansı türünün numarası | 5728 |
| `Whse. Outstanding Qty. (Base)` | Decimal |  | Depo belgesinde bekleyen miktar (temel birimde); FlowField, SQL'de yok, kaynağı Warehouse Receipt Line | 5750 |
| `Completely Received` | Boolean |  | Tamamı teslim alındı | 5752 |
| `Requested Receipt Date` | Date |  | İstenen teslim alma tarihi | 5790 |
| `Promised Receipt Date` | Date |  | Söz verilen teslim alma tarihi | 5791 |
| `Lead Time Calculation` | DateFormula |  | Tedarik süresi formülü | 5792 |
| `Inbound Whse. Handling Time` | DateFormula |  | Depo giriş hazırlık süresi | 5793 |
| `Planned Receipt Date` | Date |  | Planlanan teslim alma tarihi | 5794 |
| `Order Date` | Date |  | Sipariş tarihi | 5795 |
| `Allow Item Charge Assignment` | Boolean |  | Ek maliyet atamasına izin ver | 5800 |
| `Qty. to Assign` | Decimal |  | Atanacak miktar; FlowField, SQL'de yok, kaynağı Document Type | 5801 |
| `Qty. Assigned` | Decimal |  | Atanan miktar; FlowField, SQL'de yok, kaynağı Document Type | 5802 |
| `Return Qty. to Ship` | Decimal |  | Sevk edilecek iade miktarı | 5803 |
| `Return Qty. to Ship (Base)` | Decimal |  | Sevk edilecek iade miktarı (temel birimde) | 5804 |
| `Return Qty. Shipped Not Invd.` | Decimal |  | Sevk edilip faturalanmayan iade miktarı | 5805 |
| `Ret. Qty. Shpd Not Invd.(Base)` | Decimal |  | Sevk edilip faturalanmayan iade miktarı (temel birimde) | 5806 |
| `Return Shpd. Not Invd.` | Decimal |  | Sevk edilip faturalanmayan iade tutarı | 5807 |
| `Return Shpd. Not Invd. (LCY)` | Decimal |  | Sevk edilip faturalanmayan iade tutarı, yerel para biriminde | 5808 |
| `Return Qty. Shipped` | Decimal |  | Sevk edilen iade miktarı | 5809 |
| `Return Qty. Shipped (Base)` | Decimal |  | Sevk edilen iade miktarı (temel birimde) | 5810 |
| `Item Charge Qty. to Handle` | Decimal |  | İşlenecek ek maliyet miktarı; FlowField, SQL'de yok, kaynağı Document Type | 5812 |
| `Non-Deductible VAT %` | Decimal |  | İndirilemeyen KDV oranı (%) | 6200 |
| `Non-Deductible VAT Base` | Decimal |  | İndirilemeyen KDV matrahı | 6201 |
| `Non-Deductible VAT Amount` | Decimal |  | İndirilemeyen KDV tutarı | 6202 |
| `Non-Deductible VAT Diff.` | Decimal |  | İndirilemeyen KDV farkı | 6203 |
| `Prepmt. Non-Deduct. VAT Base` | Decimal |  | Ön ödemede indirilemeyen KDV matrahı | 6204 |
| `Prepmt. Non-Deduct. VAT Amount` | Decimal |  | Ön ödemede indirilemeyen KDV tutarı | 6205 |
| `Item Charge Has Non.Ded. VAT` | Boolean |  | Ek maliyette indirilemeyen KDV var | 6206 |
| `Return Shipment No.` | Code | 20 | İade sevkiyatı numarası | 6600 |
| `Return Shipment Line No.` | Integer |  | İade sevkiyatı satır numarası | 6601 |
| `Return Reason Code` | Code | 10 | İade nedeni kodu | 6608 |
| `Subtype` | Option |  | Alt tür (0 boş, 1 Stoklu ürün, 2 Hizmet ürünü, 3 Yorum) | 6609 |
| `Copied From Posted Doc.` | Boolean |  | Kaydedilmiş belgeden kopyalandı | 6610 |
| `Price Calculation Method` | Enum |  | Fiyat hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7000 |
| `Attached Doc Count` | Integer |  | Ekli belge sayısı; FlowField, SQL'de yok, kaynağı Document Attachment | 7010 |
| `Attached Lines Count` | Integer |  | Bağlı satır sayısı; FlowField, SQL'de yok, kaynağı Purchase Line | 7011 |
| `Over-Receipt Quantity` | Decimal |  | Fazla teslim alınan miktar | 8509 |
| `Over-Receipt Code` | Code | 20 | Fazla teslim alma kodu | 8510 |
| `Over-Receipt Approval Status` | Enum |  | Fazla teslim alma onay durumu (0 boş, 1 Bekliyor, 2 Onaylandı) | 8511 |
| `Buy-from Vendor Name` | Text | 100 | Sipariş verilen satıcı: satıcı adı; FlowField, SQL'de yok, kaynağı Vendor | 8512 |
| `Receipt on Invoice` | Boolean |  | Faturayla mal girişi yap | 8513 |
| `No. of Fixed Asset Cards` | Integer |  | Oluşturulacak duran varlık kartı sayısı | 12100 |
| `Overhead Rate` | Decimal |  | Genel gider oranı | 99000755 |
| `MPS Order` | Boolean |  | Ana üretim planı siparişi | 99000756 |
| `Planning Flexibility` | Enum |  | Planlama esnekliği (0 Sınırsız, 1 Yok) | 99000757 |
| `Safety Lead Time` | DateFormula |  | Güvenlik süresi | 99000758 |
| `Prod. Order No.` | Code | 20 | Üretim emri numarası | 5401 |
| `Routing No.` | Code | 20 | Rota numarası | 99000750 |
| `Operation No.` | Code | 10 | Operasyon numarası | 99000751 |
| `Work Center No.` | Code | 20 | İş merkezi numarası | 99000752 |
| `Finished` | Boolean |  | Bitti | 99000753 |
| `Prod. Order Line No.` | Integer |  | Üretim emri satır numarası | 99000754 |
| `Routing Reference No.` | Integer |  | Rota referans numarası | 99000759 |
| `Amount Incl. VAT To Inv.` | Decimal |  | Faturalanacak KDV dahil tutar; E-Document Core eklentisi | 6101 |
| `Recurring Billing from` | Date |  | Faturalanan dönemin başı; Subscription Billing eklentisi | 8053 |
| `Recurring Billing to` | Date |  | Faturalanan dönemin sonu; Subscription Billing eklentisi | 8054 |
| `Discount` | Boolean |  | İskonto satırı; Subscription Billing eklentisi | 8055 |
| `Attached to Sub. Contract line` | Boolean |  | Bağlı olduğu abonelik sözleşmesi satırı; FlowField, SQL'de yok, kaynağı Billing Line; Subscription Billing eklentisi | 8056 |
| `Sust. Account No.` | Code | 20 | Sürdürülebilirlik hesabı numarası; Sustainability eklentisi | 6210 |
| `Sust. Account Name` | Text | 100 | Sürdürülebilirlik hesabı adı; Sustainability eklentisi | 6211 |
| `Sust. Account Category` | Code | 20 | Sürdürülebilirlik hesabı kategorisi; Sustainability eklentisi | 6212 |
| `Sust. Account Subcategory` | Code | 20 | Sürdürülebilirlik hesabı alt kategorisi; Sustainability eklentisi | 6213 |
| `Emission CO2 Per Unit` | Decimal |  | Birim başına CO2 emisyonu; Sustainability eklentisi | 6214 |
| `Emission CH4 Per Unit` | Decimal |  | Birim başına CH4 emisyonu; Sustainability eklentisi | 6215 |
| `Emission N2O Per Unit` | Decimal |  | Birim başına N2O emisyonu; Sustainability eklentisi | 6216 |
| `Emission CO2` | Decimal |  | CO2 emisyonu; Sustainability eklentisi | 6217 |
| `Emission CH4` | Decimal |  | CH4 emisyonu; Sustainability eklentisi | 6218 |
| `Emission N2O` | Decimal |  | N2O emisyonu; Sustainability eklentisi | 6219 |
| `Posted Emission CO2` | Decimal |  | Kaydedilmiş CO2 emisyonu; Sustainability eklentisi | 6220 |
| `Posted Emission CH4` | Decimal |  | Kaydedilmiş CH4 emisyonu; Sustainability eklentisi | 6221 |
| `Posted Emission N2O` | Decimal |  | Kaydedilmiş N2O emisyonu; Sustainability eklentisi | 6222 |
| `Energy Source Code` | Code | 20 | Enerji kaynağı kodu; Sustainability eklentisi | 6223 |
| `Renewable Energy` | Boolean |  | Yenilenebilir enerji; Sustainability eklentisi | 6224 |
| `Energy Consumption Per Unit` | Decimal |  | Birim başına enerji tüketimi; Sustainability eklentisi | 6225 |
| `Energy Consumption` | Decimal |  | Enerji tüketimi; Sustainability eklentisi | 6226 |
| `Posted Energy Consumption` | Decimal |  | Kaydedilmiş enerji tüketimi; Sustainability eklentisi | 6227 |
| `Source of Emission Data` | Enum |  | Emisyon verisinin kaynağı (0 boş, 1 Satıcı, 2 Hesaplama, 3 Diğer); Sustainability eklentisi | 6228 |
| `Emission Verified` | Boolean |  | Emisyon doğrulandı; Sustainability eklentisi | 6229 |
| `CBAM Compliance` | Boolean |  | Sınırda karbon düzenlemesine (CBAM) uygun; Sustainability eklentisi | 6230 |
| `Emission Cost Per Unit` | Decimal |  | Birim başına emisyon maliyeti; Sustainability eklentisi | 6231 |
| `Total Emission Cost` | Decimal |  | Toplam emisyon maliyeti; Sustainability eklentisi | 6232 |
| `Posted Total Emission Cost` | Decimal |  | Kaydedilmiş toplam emisyon maliyeti; Sustainability eklentisi | 6233 |
| `Fuel/Electricity` | Decimal |  | Yakıt/elektrik miktarı; Sustainability eklentisi | 6235 |
| `Distance` | Decimal |  | Uzaklık; Sustainability eklentisi | 6236 |
| `Custom Amount` | Decimal |  | Özel miktar; Sustainability eklentisi | 6237 |
| `Installation Multiplier` | Decimal |  | Kurulum çarpanı; Sustainability eklentisi | 6238 |
| `Time Factor` | Decimal |  | Süre katsayısı; Sustainability eklentisi | 6239 |
| `Received Sust. Cert. Type Code` | Code | 50 | Sürdürülebilirlik sertifikası türü kodu; Sustainability eklentisi | 6240 |
| `Subc. Prod. Order No.` | Code | 20 | Üretim emri numarası (fason); Subcontracting eklentisi | 20543 |
| `Subc. Prod. Order Line No.` | Integer |  | Üretim emri satır numarası (fason); Subcontracting eklentisi | 20544 |
| `Subc. Routing No.` | Code | 20 | Rota numarası (fason); Subcontracting eklentisi | 20545 |
| `Subc. Rtng Reference No.` | Integer |  | Rota referans numarası (fason); Subcontracting eklentisi | 20546 |
| `Subc. Operation No.` | Code | 10 | Fason operasyon numarası; Subcontracting eklentisi | 20547 |
| `Subc. Work Center No.` | Code | 20 | Fason iş merkezi numarası; Subcontracting eklentisi | 20548 |
| `Subc. Purchase Line Type` | Enum |  | Satınalma satırının fason türü; Subcontracting eklentisi | 20549 |
| `Transfer WIP Item` | Boolean |  | Yarı mamul transferi; Subcontracting eklentisi | 20560 |
| `Service Transaction Type Code` | Code | 20 | Hizmet işlem türü kodu; Service Declaration eklentisi | 5010 |
| `Applicable For Serv. Decl.` | Boolean |  | Hizmet beyanına girer; Service Declaration eklentisi | 5011 |
| `Wthldg. Tax Bus. Post. Group` | Code | 20 | Stopaj iş muhasebe grubu; Withholding Tax eklentisi | 6784 |
| `Wthldg. Tax Prod. Post. Group` | Code | 20 | Stopaj ürün muhasebe grubu; Withholding Tax eklentisi | 6785 |
| `Automatic Account Group` | Code | 10 | Otomatik hesap dağıtımı grubu; Automatic Account Codes eklentisi | 4850 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Buy-from Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Document No.` | [`Purchase Header`](#purchase-header) | No. ile eşleşir; Document Type = Document Type |
| `No.` | [`Standard Text`](20-genel.md#standard-text) | Code ile eşleşir; Type = boş iken |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Type = G/L Account iken; System-Created Entry = false iken |
| `No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir; Type = Fixed Asset iken |
| `No.` | [`Item Charge`](08-stok.md#item-charge) | No. ile eşleşir; Type = Charge (Item) iken |
| `No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Type = Item iken; Document Type ≠ Credit Memo & ≠ Return Order iken |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir; Type = Resource iken |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Posting Group` | [`Inventory Posting Group`](08-stok.md#inventory-posting-group) | Code ile eşleşir; Type = Item iken |
| `Posting Group` | [`FA Posting Group`](13-duran-varlik.md#fa-posting-group) | Code ile eşleşir; Type = Fixed Asset iken |
| `Description` | [`G/L Account`](01-finans.md#gl-account) | Name ile eşleşir; Type = G/L Account iken; System-Created Entry = false iken |
| `Description` | [`Item`](08-stok.md#item) | Description ile eşleşir; Type = Item iken; Document Type ≠ Credit Memo & ≠ Return Order iken |
| `Description` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Description ile eşleşir; Type = Fixed Asset iken |
| `Description` | [`Item Charge`](08-stok.md#item-charge) | Description ile eşleşir; Type = Charge (Item) iken |
| `Description` | [`Resource`](12-proje-kaynak.md#resource) | Name ile eşleşir; Type = Resource iken |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | No. ile eşleşir |
| `Pay-to Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Sales Order No.` | [`Sales Header`](05-satis.md#sales-header) | No. ile eşleşir; Drop Shipment = true iken |
| `Sales Order Line No.` | [`Sales Line`](05-satis.md#sales-line) | Line No. ile eşleşir; Document No. = Sales Order No.; Drop Shipment = true iken |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Code ile eşleşir |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Code ile eşleşir |
| `Attached to Line No.` | [`Purchase Line`](#purchase-line) | Line No. ile eşleşir; Document Type = Document Type; Document No. = Document No. |
| `Entry Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Code ile eşleşir |
| `Area` | [`Area`](20-genel.md#area) | Code ile eşleşir |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Code ile eşleşir |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Code ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Blanket Order No.` | [`Purchase Header`](#purchase-header) | No. ile eşleşir |
| `Blanket Order Line No.` | [`Purchase Line`](#purchase-line) | Line No. ile eşleşir; Document No. = Blanket Order No. |
| `Prepayment Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `Prepayment Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Code ile eşleşir |
| `IC Partner Code` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Code ile eşleşir |
| `Spend Request No.` | [`Spend Request`](01-finans.md#spend-request) | No. ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Job Task No. ile eşleşir; Job No. = Job No. |
| `Deferral Code` | [`Deferral Template`](01-finans.md#deferral-template) | Deferral Code ile eşleşir |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = No.; Type = Item iken; Document Type ≠ Credit Memo & ≠ Return Order iken |
| `Bin Code` | [`Bin Content`](09-depo.md#bin-content) | Bin Code ile eşleşir; Location Code = Location Code; Item No. = No.; Variant Code = Variant Code; Document Type = Order | Invoice iken; Quantity = < 0 iken |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = No.; Type = Item iken; No. ≠ '' iken |
| `Unit of Measure Code` | [`Resource Unit of Measure`](12-proje-kaynak.md#resource-unit-of-measure) | Code ile eşleşir; Resource No. = No.; Type = Resource iken; No. ≠ '' iken |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir; Type = Charge (Item) | Fixed Asset | G/L Account iken |
| `Depreciation Book Code` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Code ile eşleşir |
| `Maintenance Code` | [`Maintenance`](13-duran-varlik.md#maintenance) | Code ile eşleşir |
| `Insurance No.` | [`Insurance`](13-duran-varlik.md#insurance) | No. ile eşleşir |
| `Budgeted FA No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir |
| `Duplicate in Depreciation Book` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Code ile eşleşir |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Item Category Code` | [`Item Category`](08-stok.md#item-category) | Code ile eşleşir |
| `Purchasing Code` | [`Purchasing`](08-stok.md#purchasing) | Code ile eşleşir |
| `Special Order Sales No.` | [`Sales Header`](05-satis.md#sales-header) | No. ile eşleşir; Special Order = true iken |
| `Special Order Sales Line No.` | [`Sales Line`](05-satis.md#sales-line) | Line No. ile eşleşir; Document No. = Special Order Sales No.; Special Order = true iken |
| `Item Reference Unit of Measure` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Return Reason Code` | [`Return Reason`](20-genel.md#return-reason) | Code ile eşleşir |
| `Over-Receipt Code` | [`Over-Receipt Code`](#over-receipt-code) | Code ile eşleşir |
| `Prod. Order No.` | [`Production Order`](10-uretim.md#production-order) | No. ile eşleşir |
| `Routing No.` | [`Routing Header`](10-uretim.md#routing-header) | No. ile eşleşir |
| `Operation No.` | [`Prod. Order Routing Line`](10-uretim.md#prod-order-routing-line) | Operation No. ile eşleşir; Prod. Order No. = Prod. Order No.; Routing No. = Routing No. |
| `Work Center No.` | [`Work Center`](10-uretim.md#work-center) | No. ile eşleşir |
| `Prod. Order Line No.` | [`Prod. Order Line`](10-uretim.md#prod-order-line) | Line No. ile eşleşir; Prod. Order No. = Prod. Order No. |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | No. ile eşleşir |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Code ile eşleşir |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Code ile eşleşir; Category Code = Sust. Account Category |
| `Energy Source Code` | [`Sustainability Energy Source`](27-surdurulebilirlik.md#sustainability-energy-source) | No. ile eşleşir |
| `Subc. Prod. Order No.` | [`Production Order`](10-uretim.md#production-order) | No. ile eşleşir |
| `Subc. Prod. Order Line No.` | [`Prod. Order Line`](10-uretim.md#prod-order-line) | Line No. ile eşleşir; Prod. Order No. = Subc. Prod. Order No. |
| `Subc. Routing No.` | [`Routing Header`](10-uretim.md#routing-header) | No. ile eşleşir |
| `Subc. Operation No.` | [`Prod. Order Routing Line`](10-uretim.md#prod-order-routing-line) | Operation No. ile eşleşir; Prod. Order No. = Prod. Order No.; Routing No. = Subc. Routing No.; Routing Reference No. = Subc. Rtng Reference No. |
| `Subc. Work Center No.` | [`Work Center`](10-uretim.md#work-center) | No. ile eşleşir |
| `Service Transaction Type Code` | [`Service Transaction Type`](29-diger-eklentiler.md#service-transaction-type) | Code ile eşleşir |
| `Wthldg. Tax Bus. Post. Group` | [`Wthldg. Tax Bus. Post. Group`](29-diger-eklentiler.md#wthldg-tax-bus-post-group) | Code ile eşleşir |
| `Wthldg. Tax Prod. Post. Group` | [`Wthldg. Tax Prod. Post. Group`](29-diger-eklentiler.md#wthldg-tax-prod-post-group) | Code ile eşleşir |
| `Automatic Account Group` | [`Automatic Account Header`](29-diger-eklentiler.md#automatic-account-header) | No. ile eşleşir |

## Purch. Rcpt. Header

Kaydedilmiş mal girişi başlıkları

> Tablo numarası 120. SQL adı: Business Central'da `[ŞİRKET ADI$Purch_ Rcpt_ Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Purch_ Rcpt_ Header]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Withholding Tax `$c31ee575-3fc7-4388-98ee-d75aa2fc5f87`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Buy-from Vendor No.` | Code | 20 | Siparişin verildiği satıcı numarası | 2 |
| `No.` | Code | 20 | Mal girişi numarası | 3 |
| `Pay-to Vendor No.` | Code | 20 | Ödeme yapılacak satıcı numarası | 4 |
| `Pay-to Name` | Text | 100 | Ödeme yapılacak satıcı: ad | 5 |
| `Pay-to Name 2` | Text | 50 | Ödeme yapılacak satıcı: adın devamı | 6 |
| `Pay-to Address` | Text | 100 | Ödeme yapılacak satıcı: adres | 7 |
| `Pay-to Address 2` | Text | 50 | Ödeme yapılacak satıcı: adresin devamı | 8 |
| `Pay-to City` | Text | 30 | Ödeme yapılacak satıcı: il/ilçe | 9 |
| `Pay-to Contact` | Text | 100 | Ödeme yapılacak satıcı: ilgili kişi | 10 |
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
| `Expected Receipt Date` | Date |  | Beklenen teslim alma tarihi | 21 |
| `Posting Description` | Text | 100 | Kayıt açıklaması | 22 |
| `Payment Terms Code` | Code | 10 | Ödeme koşulu kodu | 23 |
| `Due Date` | Date |  | Vade tarihi | 24 |
| `Payment Discount %` | Decimal |  | Peşin ödeme iskontosu (%) | 25 |
| `Pmt. Discount Date` | Date |  | Peşin ödeme iskontosu tarihi | 26 |
| `Shipment Method Code` | Code | 10 | Teslim şekli kodu | 27 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 28 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 29 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 30 |
| `Vendor Posting Group` | Code | 20 | Satıcı muhasebe grubu | 31 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 32 |
| `Currency Factor` | Decimal |  | Kur çarpanı (döviz tutarı / yerel tutar) | 33 |
| `Invoice Disc. Code` | Code | 20 | Fatura iskontosu kodu | 37 |
| `Language Code` | Code | 10 | Dil kodu | 41 |
| `Format Region` | Text | 80 | Sayı ve tarih biçimi bölgesi | 42 |
| `Purchaser Code` | Code | 20 | Satınalma temsilcisi kodu | 43 |
| `Order No.` | Code | 20 | Sipariş numarası | 44 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Purch. Comment Line | 46 |
| `No. Printed` | Integer |  | Yazdırılma sayısı | 47 |
| `On Hold` | Code | 3 | Beklemede işareti | 51 |
| `Applies-to Doc. Type` | Enum |  | Kapatılacak belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 52 |
| `Applies-to Doc. No.` | Code | 20 | Kapatılacak belge numarası | 53 |
| `Bal. Account No.` | Code | 20 | Karşı hesap numarası | 55 |
| `Vendor Order No.` | Code | 35 | Satıcının sipariş numarası | 66 |
| `Vendor Shipment No.` | Code | 35 | Satıcının sevkiyat (irsaliye) numarası | 67 |
| `VAT Registration No.` | Text | 20 | Vergi kimlik numarası (KDV sicil no) | 70 |
| `Sell-to Customer No.` | Code | 20 | Siparişi veren müşteri numarası | 72 |
| `Reason Code` | Code | 10 | Neden kodu | 73 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 74 |
| `Transaction Type` | Code | 10 | İşlem türü (Intrastat) | 76 |
| `Transport Method` | Code | 10 | Taşıma yöntemi (Intrastat) | 77 |
| `VAT Country/Region Code` | Code | 10 | KDV ülke/bölge kodu | 78 |
| `Buy-from Vendor Name` | Text | 100 | Sipariş verilen satıcı: satıcı adı | 79 |
| `Buy-from Vendor Name 2` | Text | 50 | Sipariş verilen satıcı: satıcı adının devamı | 80 |
| `Buy-from Address` | Text | 100 | Sipariş verilen satıcı: adres | 81 |
| `Buy-from Address 2` | Text | 50 | Sipariş verilen satıcı: adresin devamı | 82 |
| `Buy-from City` | Text | 30 | Sipariş verilen satıcı: il/ilçe | 83 |
| `Buy-from Contact` | Text | 100 | Sipariş verilen satıcı: ilgili kişi | 84 |
| `Pay-to Post Code` | Code | 20 | Ödeme yapılacak satıcı: posta kodu | 85 |
| `Pay-to County` | Text | 30 | Ödeme yapılacak satıcı: bölge/eyalet | 86 |
| `Pay-to Country/Region Code` | Code | 10 | Ödeme yapılacak satıcı: ülke/bölge kodu | 87 |
| `Buy-from Post Code` | Code | 20 | Sipariş verilen satıcı: posta kodu | 88 |
| `Buy-from County` | Text | 30 | Sipariş verilen satıcı: bölge/eyalet | 89 |
| `Buy-from Country/Region Code` | Code | 10 | Sipariş verilen satıcı: ülke/bölge kodu | 90 |
| `Ship-to Post Code` | Code | 20 | Sevk adresi: posta kodu | 91 |
| `Ship-to County` | Text | 30 | Sevk adresi: bölge/eyalet | 92 |
| `Ship-to Country/Region Code` | Code | 10 | Sevk adresi: ülke/bölge kodu | 93 |
| `Bal. Account Type` | Enum |  | Karşı hesap türü (0 Ana hesap, 1 Banka hesabı) | 94 |
| `Order Address Code` | Code | 10 | Sipariş adresi kodu | 95 |
| `Entry Point` | Code | 10 | Giriş noktası | 97 |
| `Correction` | Boolean |  | Düzeltme kaydı (borç/alacak eksi tutarla) | 98 |
| `Document Date` | Date |  | Belge tarihi | 99 |
| `Area` | Code | 10 | Alan (Intrastat) | 101 |
| `Transaction Specification` | Code | 10 | İşlem ayrıntısı (Intrastat) | 102 |
| `Payment Method Code` | Code | 10 | Ödeme yöntemi kodu | 104 |
| `No. Series` | Code | 20 | Numara serisi | 109 |
| `Order No. Series` | Code | 20 | Sipariş numara serisi | 110 |
| `User ID` | Code | 50 | Kullanıcı | 112 |
| `Source Code` | Code | 10 | Kaynak kodu | 113 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 114 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi | 115 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 116 |
| `VAT Base Discount %` | Decimal |  | KDV matrahı iskontosu (%) | 119 |
| `Quote No.` | Code | 20 | Teklif numarası | 151 |
| `Ship-to Phone No.` | Text | 30 | Sevk adresi: telefon | 210 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Campaign No.` | Code | 20 | Kampanya numarası | 5050 |
| `Buy-from Contact No.` | Code | 20 | Sipariş verilen satıcı: ilgili kişi numarası | 5052 |
| `Pay-to Contact no.` | Code | 20 | Ödeme yapılacak satıcı: ilgili kişi numarası | 5053 |
| `Responsibility Center` | Code | 10 | Sorumluluk merkezi | 5700 |
| `Requested Receipt Date` | Date |  | İstenen teslim alma tarihi | 5790 |
| `Promised Receipt Date` | Date |  | Söz verilen teslim alma tarihi | 5791 |
| `Lead Time Calculation` | DateFormula |  | Tedarik süresi formülü | 5792 |
| `Inbound Whse. Handling Time` | DateFormula |  | Depo giriş hazırlık süresi | 5793 |
| `Price Calculation Method` | Enum |  | Fiyat hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7000 |
| `Wthldg. Tax Bus. Post. Group` | Code | 20 | Stopaj iş muhasebe grubu; Withholding Tax eklentisi | 6784 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Buy-from Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Pay-to Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Pay-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Code ile eşleşir; Customer No. = Sell-to Customer No. |
| `Ship-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Code ile eşleşir |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Code ile eşleşir |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Vendor Posting Group` | [`Vendor Posting Group`](03-satici.md#vendor-posting-group) | Code ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |
| `Purchaser Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Code ile eşleşir |
| `Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Bal. Account Type = G/L Account iken |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Bal. Account Type = Bank Account iken |
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Code ile eşleşir |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Code ile eşleşir |
| `VAT Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Buy-from City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir |
| `Pay-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir |
| `Pay-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Buy-from Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir |
| `Buy-from Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Ship-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Order Address Code` | [`Order Address`](03-satici.md#order-address) | Code ile eşleşir; Vendor No. = Buy-from Vendor No. |
| `Entry Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Code ile eşleşir |
| `Area` | [`Area`](20-genel.md#area) | Code ile eşleşir |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Code ile eşleşir |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Order No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Campaign No.` | [`Campaign`](16-crm.md#campaign) | No. ile eşleşir |
| `Buy-from Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Pay-to Contact no.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Wthldg. Tax Bus. Post. Group` | [`Wthldg. Tax Bus. Post. Group`](29-diger-eklentiler.md#wthldg-tax-bus-post-group) | Code ile eşleşir |

## Purch. Rcpt. Line

Kaydedilmiş mal girişi satırları

> Tablo numarası 121. SQL adı: Business Central'da `[ŞİRKET ADI$Purch_ Rcpt_ Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Purch_ Rcpt_ Line]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`; Automatic Account Codes `$639580c8-7356-11ed-a1eb-0242ac120002`.

**Birincil anahtar:** `Document No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Buy-from Vendor No.` | Code | 20 | Siparişin verildiği satıcı numarası | 2 |
| `Document No.` | Code | 20 | Belge numarası | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Type` | Enum |  | Tür (0 boş, 1 Ana hesap, 2 Stok, 3 Kaynak, 4 Duran varlık, 5 Ek maliyet, 10 Dağıtım hesabı) | 5 |
| `No.` | Code | 20 | Stok, hesap veya kaynak numarası (Type alanına göre) | 6 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 7 |
| `Posting Group` | Code | 20 | Muhasebe grubu | 8 |
| `Expected Receipt Date` | Date |  | Beklenen teslim alma tarihi | 10 |
| `Description` | Text | 100 | Açıklama | 11 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 12 |
| `Unit of Measure` | Text | 50 | Ölçü birimi | 13 |
| `Quantity` | Decimal |  | Miktar | 15 |
| `Direct Unit Cost` | Decimal |  | Doğrudan birim maliyet (alış fiyatı) | 22 |
| `Unit Cost (LCY)` | Decimal |  | Birim maliyet, yerel para biriminde | 23 |
| `VAT %` | Decimal |  | KDV oranı (%) | 25 |
| `Line Discount %` | Decimal |  | Satır iskontosu (%) | 27 |
| `Unit Price (LCY)` | Decimal |  | Birim satış fiyatı, yerel para biriminde | 31 |
| `Allow Invoice Disc.` | Boolean |  | Fatura iskontosuna izin ver | 32 |
| `Gross Weight` | Decimal |  | Brüt ağırlık | 34 |
| `Net Weight` | Decimal |  | Net ağırlık | 35 |
| `Units per Parcel` | Decimal |  | Koli başına birim | 36 |
| `Unit Volume` | Decimal |  | Birim hacim | 37 |
| `Appl.-to Item Entry` | Integer |  | Kapatılacak stok hareketi numarası | 38 |
| `Item Rcpt. Entry No.` | Integer |  | Girişin stok hareketi numarası | 39 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 40 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 41 |
| `Job No.` | Code | 20 | Proje numarası | 45 |
| `Indirect Cost %` | Decimal |  | Dolaylı maliyet (%) | 54 |
| `Qty. Rcd. Not Invoiced` | Decimal |  | Alınıp faturalanmayan miktar | 58 |
| `Quantity Invoiced` | Decimal |  | Faturalanan miktar | 61 |
| `Order No.` | Code | 20 | Sipariş numarası | 65 |
| `Order Line No.` | Integer |  | Sipariş satır numarası | 66 |
| `Pay-to Vendor No.` | Code | 20 | Ödeme yapılacak satıcı numarası | 68 |
| `Vendor Item No.` | Text | 50 | Satıcının ürün numarası | 70 |
| `Sales Order No.` | Code | 20 | Satış siparişi numarası | 71 |
| `Sales Order Line No.` | Integer |  | Satış siparişi satır numarası | 72 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 74 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 75 |
| `VAT Calculation Type` | Enum |  | KDV hesaplama türü (0 Normal KDV, 1 Sorumlu sıfatıyla KDV, 2 Tamamı KDV, 3 Satış vergisi, 4 KDV'ye tabi değil) | 77 |
| `Transaction Type` | Code | 10 | İşlem türü (Intrastat) | 78 |
| `Transport Method` | Code | 10 | Taşıma yöntemi (Intrastat) | 79 |
| `Attached to Line No.` | Integer |  | Bağlı olduğu satır numarası | 80 |
| `Entry Point` | Code | 10 | Giriş noktası | 81 |
| `Area` | Code | 10 | Alan (Intrastat) | 82 |
| `Transaction Specification` | Code | 10 | İşlem ayrıntısı (Intrastat) | 83 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 85 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi | 86 |
| `Tax Group Code` | Code | 20 | Satış vergisi grubu kodu | 87 |
| `Use Tax` | Boolean |  | Kullanım vergisi | 88 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 89 |
| `VAT Prod. Posting Group` | Code | 20 | KDV ürün muhasebe grubu | 90 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi); FlowField, SQL'de yok, kaynağı Purch. Rcpt. Header | 91 |
| `Blanket Order No.` | Code | 20 | Çerçeve sipariş numarası | 97 |
| `Blanket Order Line No.` | Integer |  | Çerçeve sipariş satır numarası | 98 |
| `VAT Base Amount` | Decimal |  | KDV matrahı | 99 |
| `Unit Cost` | Decimal |  | Birim maliyet | 100 |
| `IC Partner Ref. Type` | Enum |  | Şirketler arası ortağın referans türü (0 boş, 1 Ana hesap, 2 Stok, 5 Ek maliyet, 6 Çapraz referans, 7 Ortak stok numarası, 8 Satıcının ürün numarası) | 107 |
| `IC Partner Reference` | Code | 20 | Şirketler arası ortağın referansı | 108 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 131 |
| `IC Item Reference No.` | Code | 50 | Şirketler arası ürün referans numarası | 138 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Job Task No.` | Code | 20 | Proje görevi numarası | 1001 |
| `Job Line Type` | Enum |  | Proje satır türü (0 boş, 1 Bütçe, 2 Faturalanabilir, 3 Bütçe ve faturalanabilir) | 1002 |
| `Job Unit Price` | Decimal |  | Proje birim fiyatı | 1003 |
| `Job Total Price` | Decimal |  | Proje toplam fiyatı | 1004 |
| `Job Line Amount` | Decimal |  | Proje satır tutarı | 1005 |
| `Job Line Discount Amount` | Decimal |  | Proje satır iskontosu tutarı | 1006 |
| `Job Line Discount %` | Decimal |  | Proje satır iskontosu (%) | 1007 |
| `Job Unit Price (LCY)` | Decimal |  | Proje birim fiyatı, yerel para biriminde | 1008 |
| `Job Total Price (LCY)` | Decimal |  | Proje toplam fiyatı, yerel para biriminde | 1009 |
| `Job Line Amount (LCY)` | Decimal |  | Proje satır tutarı, yerel para biriminde | 1010 |
| `Job Line Disc. Amount (LCY)` | Decimal |  | Proje satır iskontosu tutarı, yerel para biriminde | 1011 |
| `Job Currency Factor` | Decimal |  | Proje kur çarpanı | 1012 |
| `Job Currency Code` | Code | 20 | Proje para birimi kodu | 1013 |
| `Job Planning Line No.` | Integer |  | Proje planlama satırı numarası | 1019 |
| `Variant Code` | Code | 10 | Varyant kodu | 5402 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 5403 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 5404 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 5407 |
| `Quantity (Base)` | Decimal |  | Miktar (temel birimde) | 5415 |
| `Qty. Invoiced (Base)` | Decimal |  | Faturalanan miktar (temel birimde) | 5461 |
| `FA Posting Date` | Date |  | Duran varlık kayıt tarihi | 5600 |
| `FA Posting Type` | Enum |  | Duran varlık kayıt türü (0 boş, 1 Edinme maliyeti, 2 Bakım, 4 Değer artışı) | 5601 |
| `Depreciation Book Code` | Code | 10 | Amortisman defteri kodu | 5602 |
| `Salvage Value` | Decimal |  | Hurda değeri | 5603 |
| `Depr. until FA Posting Date` | Boolean |  | Kayıt tarihine kadar amortisman ayır | 5605 |
| `Depr. Acquisition Cost` | Boolean |  | Edinme maliyetine amortisman ayır | 5606 |
| `Maintenance Code` | Code | 10 | Bakım kodu | 5609 |
| `Insurance No.` | Code | 20 | Sigorta poliçesi numarası | 5610 |
| `Budgeted FA No.` | Code | 20 | Bütçelenen duran varlık numarası | 5611 |
| `Duplicate in Depreciation Book` | Code | 10 | Kopyalanacak amortisman defteri | 5612 |
| `Use Duplication List` | Boolean |  | Kopyalama listesini kullan | 5613 |
| `Responsibility Center` | Code | 10 | Sorumluluk merkezi | 5700 |
| `Item Reference No.` | Code | 50 | Ürün referans numarası | 5725 |
| `Item Reference Unit of Measure` | Code | 10 | Ürün referansının ölçü birimi | 5726 |
| `Item Reference Type` | Enum |  | Ürün referansı türü (0 boş, 1 Müşteri, 2 Satıcı, 3 Barkod) | 5727 |
| `Item Reference Type No.` | Code | 30 | Ürün referansı türünün numarası | 5728 |
| `Item Category Code` | Code | 20 | Stok kategorisi kodu | 5709 |
| `Nonstock` | Boolean |  | Katalog ürünü | 5710 |
| `Purchasing Code` | Code | 10 | Satınalma kodu | 5711 |
| `Special Order Sales No.` | Code | 20 | Özel siparişin satış numarası | 5714 |
| `Special Order Sales Line No.` | Integer |  | Özel siparişin satış satır numarası | 5715 |
| `Requested Receipt Date` | Date |  | İstenen teslim alma tarihi | 5790 |
| `Promised Receipt Date` | Date |  | Söz verilen teslim alma tarihi | 5791 |
| `Lead Time Calculation` | DateFormula |  | Tedarik süresi formülü | 5792 |
| `Inbound Whse. Handling Time` | DateFormula |  | Depo giriş hazırlık süresi | 5793 |
| `Planned Receipt Date` | Date |  | Planlanan teslim alma tarihi | 5794 |
| `Order Date` | Date |  | Sipariş tarihi | 5795 |
| `Vendor Order No.` | Code | 35 | Satıcının sipariş numarası | 5796 |
| `Vendor Shipment No.` | Code | 35 | Satıcının sevkiyat (irsaliye) numarası | 5797 |
| `Your Reference` | Text | 35 | Karşı tarafın referansı | 5798 |
| `Item Charge Base Amount` | Decimal |  | Ek maliyet matrahı | 5811 |
| `Correction` | Boolean |  | Düzeltme kaydı (borç/alacak eksi tutarla) | 5817 |
| `Return Reason Code` | Code | 10 | İade nedeni kodu | 6608 |
| `Price Calculation Method` | Enum |  | Fiyat hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7000 |
| `Document Id` | Guid |  | Belgenin SystemId değeri | 8000 |
| `Over-Receipt Quantity` | Decimal |  | Fazla teslim alınan miktar | 8509 |
| `Over-Receipt Code 2` | Code | 20 | Fazla teslim alma kodu | 8512 |
| `Overhead Rate` | Decimal |  | Genel gider oranı | 99000755 |
| `Prod. Order No.` | Code | 20 | Üretim emri numarası | 5401 |
| `Routing No.` | Code | 20 | Rota numarası | 99000750 |
| `Operation No.` | Code | 10 | Operasyon numarası | 99000751 |
| `Work Center No.` | Code | 20 | İş merkezi numarası | 99000752 |
| `Prod. Order Line No.` | Integer |  | Üretim emri satır numarası | 99000754 |
| `Routing Reference No.` | Integer |  | Rota referans numarası | 99000759 |
| `Sust. Account No.` | Code | 20 | Sürdürülebilirlik hesabı numarası; Sustainability eklentisi | 6210 |
| `Sust. Account Name` | Text | 100 | Sürdürülebilirlik hesabı adı; Sustainability eklentisi | 6211 |
| `Sust. Account Category` | Code | 20 | Sürdürülebilirlik hesabı kategorisi; Sustainability eklentisi | 6212 |
| `Sust. Account Subcategory` | Code | 20 | Sürdürülebilirlik hesabı alt kategorisi; Sustainability eklentisi | 6213 |
| `Emission CO2 Per Unit` | Decimal |  | Birim başına CO2 emisyonu; Sustainability eklentisi | 6214 |
| `Emission CH4 Per Unit` | Decimal |  | Birim başına CH4 emisyonu; Sustainability eklentisi | 6215 |
| `Emission N2O Per Unit` | Decimal |  | Birim başına N2O emisyonu; Sustainability eklentisi | 6216 |
| `Emission CO2` | Decimal |  | CO2 emisyonu; Sustainability eklentisi | 6217 |
| `Emission CH4` | Decimal |  | CH4 emisyonu; Sustainability eklentisi | 6218 |
| `Emission N2O` | Decimal |  | N2O emisyonu; Sustainability eklentisi | 6219 |
| `Energy Source Code` | Code | 20 | Enerji kaynağı kodu; Sustainability eklentisi | 6223 |
| `Renewable Energy` | Boolean |  | Yenilenebilir enerji; Sustainability eklentisi | 6224 |
| `Energy Consumption Per Unit` | Decimal |  | Birim başına enerji tüketimi; Sustainability eklentisi | 6225 |
| `Energy Consumption` | Decimal |  | Enerji tüketimi; Sustainability eklentisi | 6226 |
| `Source of Emission Data` | Enum |  | Emisyon verisinin kaynağı (0 boş, 1 Satıcı, 2 Hesaplama, 3 Diğer); Sustainability eklentisi | 6228 |
| `Emission Verified` | Boolean |  | Emisyon doğrulandı; Sustainability eklentisi | 6229 |
| `CBAM Compliance` | Boolean |  | Sınırda karbon düzenlemesine (CBAM) uygun; Sustainability eklentisi | 6230 |
| `Emission Cost per Unit` | Decimal |  | Birim başına emisyon maliyeti; Sustainability eklentisi | 6231 |
| `Total Emission Cost` | Decimal |  | Toplam emisyon maliyeti; Sustainability eklentisi | 6232 |
| `Fuel/Electricity` | Decimal |  | Yakıt/elektrik miktarı; Sustainability eklentisi | 6235 |
| `Distance` | Decimal |  | Uzaklık; Sustainability eklentisi | 6236 |
| `Custom Amount` | Decimal |  | Özel miktar; Sustainability eklentisi | 6237 |
| `Installation Multiplier` | Decimal |  | Kurulum çarpanı; Sustainability eklentisi | 6238 |
| `Time Factor` | Decimal |  | Süre katsayısı; Sustainability eklentisi | 6239 |
| `Subc. Prod. Order No.` | Code | 20 | Üretim emri numarası (fason); Subcontracting eklentisi | 20543 |
| `Subc. Prod. Order Line No.` | Integer |  | Üretim emri satır numarası (fason); Subcontracting eklentisi | 20544 |
| `Subc. Routing No.` | Code | 20 | Rota numarası (fason); Subcontracting eklentisi | 20545 |
| `Subc. Rtng Reference No.` | Integer |  | Rota referans numarası (fason); Subcontracting eklentisi | 20546 |
| `Subc. Operation No.` | Code | 10 | Fason operasyon numarası; Subcontracting eklentisi | 20547 |
| `Subc. Work Center No.` | Code | 20 | Fason iş merkezi numarası; Subcontracting eklentisi | 20548 |
| `Automatic Account Group` | Code | 10 | Otomatik hesap dağıtımı grubu; Automatic Account Codes eklentisi | 4850 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Buy-from Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Document No.` | [`Purch. Rcpt. Header`](#purch-rcpt-header) | No. ile eşleşir |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Type = G/L Account iken |
| `No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Type = Item iken |
| `No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir; Type = Fixed Asset iken |
| `No.` | [`Item Charge`](08-stok.md#item-charge) | No. ile eşleşir; Type = Charge (Item) iken |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir; Type = Resource iken |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Posting Group` | [`Inventory Posting Group`](08-stok.md#inventory-posting-group) | Code ile eşleşir; Type = Item iken |
| `Posting Group` | [`FA Posting Group`](13-duran-varlik.md#fa-posting-group) | Code ile eşleşir; Type = Fixed Asset iken |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | No. ile eşleşir |
| `Pay-to Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Code ile eşleşir |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Code ile eşleşir |
| `Attached to Line No.` | [`Purch. Rcpt. Line`](#purch-rcpt-line) | Line No. ile eşleşir; Document No. = Document No. |
| `Entry Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Code ile eşleşir |
| `Area` | [`Area`](20-genel.md#area) | Code ile eşleşir |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Code ile eşleşir |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Code ile eşleşir |
| `Blanket Order No.` | [`Purchase Header`](#purchase-header) | No. ile eşleşir |
| `Blanket Order Line No.` | [`Purchase Line`](#purchase-line) | Line No. ile eşleşir; Document No. = Blanket Order No. |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Job Task No. ile eşleşir; Job No. = Job No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code; Item Filter = No.; Variant Filter = Variant Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Depreciation Book Code` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Code ile eşleşir |
| `Maintenance Code` | [`Maintenance`](13-duran-varlik.md#maintenance) | Code ile eşleşir |
| `Insurance No.` | [`Insurance`](13-duran-varlik.md#insurance) | No. ile eşleşir |
| `Budgeted FA No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir |
| `Duplicate in Depreciation Book` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Code ile eşleşir |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Item Reference Unit of Measure` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Item Category Code` | [`Item Category`](08-stok.md#item-category) | Code ile eşleşir; Type = Item iken |
| `Purchasing Code` | [`Purchasing`](08-stok.md#purchasing) | Code ile eşleşir |
| `Return Reason Code` | [`Return Reason`](20-genel.md#return-reason) | Code ile eşleşir |
| `Over-Receipt Code 2` | [`Over-Receipt Code`](#over-receipt-code) | Code ile eşleşir |
| `Prod. Order No.` | [`Production Order`](10-uretim.md#production-order) | No. ile eşleşir |
| `Routing No.` | [`Routing Header`](10-uretim.md#routing-header) | No. ile eşleşir |
| `Operation No.` | [`Prod. Order Routing Line`](10-uretim.md#prod-order-routing-line) | Operation No. ile eşleşir; Prod. Order No. = Prod. Order No.; Routing No. = Routing No. |
| `Work Center No.` | [`Work Center`](10-uretim.md#work-center) | No. ile eşleşir |
| `Prod. Order Line No.` | [`Prod. Order Line`](10-uretim.md#prod-order-line) | Line No. ile eşleşir; Prod. Order No. = Prod. Order No. |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | No. ile eşleşir |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Code ile eşleşir |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Code ile eşleşir; Category Code = Sust. Account Category |
| `Energy Source Code` | [`Sustainability Energy Source`](27-surdurulebilirlik.md#sustainability-energy-source) | No. ile eşleşir |
| `Subc. Prod. Order No.` | [`Production Order`](10-uretim.md#production-order) | No. ile eşleşir |
| `Subc. Prod. Order Line No.` | [`Prod. Order Line`](10-uretim.md#prod-order-line) | Line No. ile eşleşir; Prod. Order No. = Subc. Prod. Order No. |
| `Subc. Routing No.` | [`Routing Header`](10-uretim.md#routing-header) | No. ile eşleşir |
| `Subc. Operation No.` | [`Prod. Order Routing Line`](10-uretim.md#prod-order-routing-line) | Operation No. ile eşleşir; Prod. Order No. = Prod. Order No.; Routing No. = Subc. Routing No.; Routing Reference No. = Subc. Rtng Reference No. |
| `Subc. Work Center No.` | [`Work Center`](10-uretim.md#work-center) | No. ile eşleşir |
| `Automatic Account Group` | [`Automatic Account Header`](29-diger-eklentiler.md#automatic-account-header) | No. ile eşleşir |

## Purch. Inv. Header

Kaydedilmiş satınalma faturası başlıkları

> Tablo numarası 122. SQL adı: Business Central'da `[ŞİRKET ADI$Purch_ Inv_ Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Purch_ Inv_ Header]`.

> Belge tutarları (`Amount`, `Amount Including VAT`) FlowField'dır, `Purch. Inv. Line` toplanarak bulunur.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`; Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`; Withholding Tax `$c31ee575-3fc7-4388-98ee-d75aa2fc5f87`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Buy-from Vendor No.` | Code | 20 | Siparişin verildiği satıcı numarası | 2 |
| `No.` | Code | 20 | Fatura numarası (sistemin verdiği) | 3 |
| `Pay-to Vendor No.` | Code | 20 | Ödeme yapılacak satıcı numarası | 4 |
| `Pay-to Name` | Text | 100 | Ödeme yapılacak satıcı: ad | 5 |
| `Pay-to Name 2` | Text | 50 | Ödeme yapılacak satıcı: adın devamı | 6 |
| `Pay-to Address` | Text | 100 | Ödeme yapılacak satıcı: adres | 7 |
| `Pay-to Address 2` | Text | 50 | Ödeme yapılacak satıcı: adresin devamı | 8 |
| `Pay-to City` | Text | 30 | Ödeme yapılacak satıcı: il/ilçe | 9 |
| `Pay-to Contact` | Text | 100 | Ödeme yapılacak satıcı: ilgili kişi | 10 |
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
| `Expected Receipt Date` | Date |  | Beklenen teslim alma tarihi | 21 |
| `Posting Description` | Text | 100 | Kayıt açıklaması | 22 |
| `Payment Terms Code` | Code | 10 | Ödeme koşulu kodu | 23 |
| `Due Date` | Date |  | Vade tarihi | 24 |
| `Payment Discount %` | Decimal |  | Peşin ödeme iskontosu (%) | 25 |
| `Pmt. Discount Date` | Date |  | Peşin ödeme iskontosu tarihi | 26 |
| `Shipment Method Code` | Code | 10 | Teslim şekli kodu | 27 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 28 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 29 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 30 |
| `Vendor Posting Group` | Code | 20 | Satıcı muhasebe grubu | 31 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 32 |
| `Currency Factor` | Decimal |  | Kur çarpanı (döviz tutarı / yerel tutar) | 33 |
| `Prices Including VAT` | Boolean |  | Fiyatlar KDV dahil | 35 |
| `Invoice Disc. Code` | Code | 20 | Fatura iskontosu kodu | 37 |
| `Language Code` | Code | 10 | Dil kodu | 41 |
| `Format Region` | Text | 80 | Sayı ve tarih biçimi bölgesi | 42 |
| `Purchaser Code` | Code | 20 | Satınalma temsilcisi kodu | 43 |
| `Order No.` | Code | 20 | Sipariş numarası | 44 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Purch. Comment Line | 46 |
| `No. Printed` | Integer |  | Yazdırılma sayısı | 47 |
| `On Hold` | Code | 3 | Beklemede işareti | 51 |
| `Applies-to Doc. Type` | Enum |  | Kapatılacak belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 52 |
| `Applies-to Doc. No.` | Code | 20 | Kapatılacak belge numarası | 53 |
| `Bal. Account No.` | Code | 20 | Karşı hesap numarası | 55 |
| `Amount` | Decimal |  | Tutar; FlowField, SQL'de yok, kaynağı Purch. Inv. Line | 60 |
| `Amount Including VAT` | Decimal |  | KDV dahil tutar; FlowField, SQL'de yok, kaynağı Purch. Inv. Line | 61 |
| `Vendor Order No.` | Code | 35 | Satıcının sipariş numarası | 66 |
| `Vendor Invoice No.` | Code | 35 | Satıcının fatura numarası | 68 |
| `VAT Registration No.` | Text | 20 | Vergi kimlik numarası (KDV sicil no) | 70 |
| `Sell-to Customer No.` | Code | 20 | Siparişi veren müşteri numarası | 72 |
| `Reason Code` | Code | 10 | Neden kodu | 73 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 74 |
| `Transaction Type` | Code | 10 | İşlem türü (Intrastat) | 76 |
| `Transport Method` | Code | 10 | Taşıma yöntemi (Intrastat) | 77 |
| `VAT Country/Region Code` | Code | 10 | KDV ülke/bölge kodu | 78 |
| `Buy-from Vendor Name` | Text | 100 | Sipariş verilen satıcı: satıcı adı | 79 |
| `Buy-from Vendor Name 2` | Text | 50 | Sipariş verilen satıcı: satıcı adının devamı | 80 |
| `Buy-from Address` | Text | 100 | Sipariş verilen satıcı: adres | 81 |
| `Buy-from Address 2` | Text | 50 | Sipariş verilen satıcı: adresin devamı | 82 |
| `Buy-from City` | Text | 30 | Sipariş verilen satıcı: il/ilçe | 83 |
| `Buy-from Contact` | Text | 100 | Sipariş verilen satıcı: ilgili kişi | 84 |
| `Pay-to Post Code` | Code | 20 | Ödeme yapılacak satıcı: posta kodu | 85 |
| `Pay-to County` | Text | 30 | Ödeme yapılacak satıcı: bölge/eyalet | 86 |
| `Pay-to Country/Region Code` | Code | 10 | Ödeme yapılacak satıcı: ülke/bölge kodu | 87 |
| `Buy-from Post Code` | Code | 20 | Sipariş verilen satıcı: posta kodu | 88 |
| `Buy-from County` | Text | 30 | Sipariş verilen satıcı: bölge/eyalet | 89 |
| `Buy-from Country/Region Code` | Code | 10 | Sipariş verilen satıcı: ülke/bölge kodu | 90 |
| `Ship-to Post Code` | Code | 20 | Sevk adresi: posta kodu | 91 |
| `Ship-to County` | Text | 30 | Sevk adresi: bölge/eyalet | 92 |
| `Ship-to Country/Region Code` | Code | 10 | Sevk adresi: ülke/bölge kodu | 93 |
| `Bal. Account Type` | Enum |  | Karşı hesap türü (0 Ana hesap, 1 Banka hesabı) | 94 |
| `Order Address Code` | Code | 10 | Sipariş adresi kodu | 95 |
| `Entry Point` | Code | 10 | Giriş noktası | 97 |
| `Correction` | Boolean |  | Düzeltme kaydı (borç/alacak eksi tutarla) | 98 |
| `Document Date` | Date |  | Belge tarihi | 99 |
| `Area` | Code | 10 | Alan (Intrastat) | 101 |
| `Transaction Specification` | Code | 10 | İşlem ayrıntısı (Intrastat) | 102 |
| `Payment Method Code` | Code | 10 | Ödeme yöntemi kodu | 104 |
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
| `Prepayment No. Series` | Code | 20 | Ön ödeme numara serisi | 135 |
| `Prepayment Invoice` | Boolean |  | Ön ödeme faturası | 140 |
| `Prepayment Order No.` | Code | 20 | Ön ödemenin sipariş numarası | 141 |
| `Spend Request No.` | Code | 20 | Harcama talebi numarası | 146 |
| `Spend Request Close` | Boolean |  | Harcama talebini kapat | 147 |
| `Quote No.` | Code | 20 | Teklif numarası | 151 |
| `Creditor No.` | Code | 20 | Alacaklı numarası | 170 |
| `Payment Reference` | Code | 50 | Ödeme referansı | 171 |
| `VAT Reporting Date` | Date |  | KDV raporlama tarihi | 179 |
| `Self-Billing Invoice` | Boolean |  | Kendi kendine faturalama | 180 |
| `Ship-to Phone No.` | Text | 30 | Sevk adresi: telefon | 210 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Remit-to Code` | Code | 20 | Ödeme adresi: kod | 1000 |
| `Closed` | Boolean |  | Kapandı; FlowField, SQL'de yok, kaynağı Vendor Ledger Entry | 1302 |
| `Remaining Amount` | Decimal |  | Kalan tutar; FlowField, SQL'de yok, kaynağı Detailed Vendor Ledg. Entry | 1303 |
| `Vendor Ledger Entry No.` | Integer |  | Satıcı hareketi numarası | 1304 |
| `Invoice Discount Amount` | Decimal |  | Fatura iskontosu tutarı; FlowField, SQL'de yok, kaynağı Purch. Inv. Line | 1305 |
| `Cancelled` | Boolean |  | İptal edildi; FlowField, SQL'de yok, kaynağı Cancelled Document | 1310 |
| `Corrective` | Boolean |  | Düzeltme belgesi; FlowField, SQL'de yok, kaynağı Cancelled Document | 1311 |
| `Dispute Status` | Code | 10 | Uyuşmazlık durumu | 1340 |
| `Campaign No.` | Code | 20 | Kampanya numarası | 5050 |
| `Buy-from Contact No.` | Code | 20 | Sipariş verilen satıcı: ilgili kişi numarası | 5052 |
| `Pay-to Contact No.` | Code | 20 | Ödeme yapılacak satıcı: ilgili kişi numarası | 5053 |
| `Responsibility Center` | Code | 10 | Sorumluluk merkezi | 5700 |
| `Price Calculation Method` | Enum |  | Fiyat hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7000 |
| `Draft Invoice SystemId` | Guid |  | Taslak faturanın SystemId değeri | 8001 |
| `Recurring Billing` | Boolean |  | Abonelik faturalamasından oluştu; Subscription Billing eklentisi | 8051 |
| `Sustainability Lines Exist` | Boolean |  | Sürdürülebilirlik satırı var; FlowField, SQL'de yok, kaynağı Purch. Inv. Line; Sustainability eklentisi | 6210 |
| `Emission C02` | Decimal |  | CO2 emisyonu; FlowField, SQL'de yok, kaynağı Sustainability Ledger Entry; Sustainability eklentisi | 6211 |
| `Emission CH4` | Decimal |  | CH4 emisyonu; FlowField, SQL'de yok, kaynağı Sustainability Ledger Entry; Sustainability eklentisi | 6212 |
| `Emission N2O` | Decimal |  | N2O emisyonu; FlowField, SQL'de yok, kaynağı Sustainability Ledger Entry; Sustainability eklentisi | 6213 |
| `Energy Consumption` | Decimal |  | Enerji tüketimi; FlowField, SQL'de yok, kaynağı Sustainability Ledger Entry; Sustainability eklentisi | 6214 |
| `Applicable For Serv. Decl.` | Boolean |  | Hizmet beyanına girer; Service Declaration eklentisi | 5010 |
| `Wthldg. Tax Bus. Post. Group` | Code | 20 | Stopaj iş muhasebe grubu; Withholding Tax eklentisi | 6784 |
| `Rem. Wthldg. Tax Pre. Amt(LCY)` | Decimal |  | Kalan ön ödeme stopajı, yerel para biriminde; FlowField, SQL'de yok, kaynağı Withholding Tax Entry; Withholding Tax eklentisi | 6790 |
| `Paid Wthldg. Tax Pre. Amt(LCY)` | Decimal |  | Ödenen ön ödeme stopajı, yerel para biriminde; FlowField, SQL'de yok, kaynağı Withholding Tax Entry; Withholding Tax eklentisi | 6791 |
| `Tot. Wthldg. Tax Pre. Amt(LCY)` | Decimal |  | Toplam ön ödeme stopajı, yerel para biriminde; FlowField, SQL'de yok, kaynağı Withholding Tax Entry; Withholding Tax eklentisi | 6792 |
| `WHT Actual Vendor No.` | Code | 20 | Stopajın gerçek satıcı numarası; Withholding Tax eklentisi | 6793 |
| `Wthldg. Tax Document Marked` | Boolean |  | Stopaj belgesi işaretlendi; Withholding Tax eklentisi | 6797 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Buy-from Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Pay-to Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Pay-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Code ile eşleşir; Customer No. = Sell-to Customer No. |
| `Ship-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Code ile eşleşir |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Code ile eşleşir |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Vendor Posting Group` | [`Vendor Posting Group`](03-satici.md#vendor-posting-group) | Code ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |
| `Purchaser Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Code ile eşleşir |
| `Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Bal. Account Type = G/L Account iken |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Bal. Account Type = Bank Account iken |
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Code ile eşleşir |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Code ile eşleşir |
| `VAT Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Buy-from City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir |
| `Pay-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir |
| `Pay-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Buy-from Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir |
| `Buy-from Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Ship-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Order Address Code` | [`Order Address`](03-satici.md#order-address) | Code ile eşleşir; Vendor No. = Buy-from Vendor No. |
| `Entry Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Code ile eşleşir |
| `Area` | [`Area`](20-genel.md#area) | Code ile eşleşir |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Code ile eşleşir |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Code ile eşleşir |
| `Pre-Assigned No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Order No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `Prepayment No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Spend Request No.` | [`Spend Request`](01-finans.md#spend-request) | No. ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Remit-to Code` | [`Remit Address`](03-satici.md#remit-address) | Code ile eşleşir; Vendor No. = Buy-from Vendor No. |
| `Vendor Ledger Entry No.` | [`Vendor Ledger Entry`](03-satici.md#vendor-ledger-entry) | Entry No. ile eşleşir |
| `Campaign No.` | [`Campaign`](16-crm.md#campaign) | No. ile eşleşir |
| `Buy-from Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Pay-to Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Wthldg. Tax Bus. Post. Group` | [`Wthldg. Tax Bus. Post. Group`](29-diger-eklentiler.md#wthldg-tax-bus-post-group) | Code ile eşleşir |

## Purch. Inv. Line

Kaydedilmiş satınalma faturası satırları

> Tablo numarası 123. SQL adı: Business Central'da `[ŞİRKET ADI$Purch_ Inv_ Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Purch_ Inv_ Line]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`; Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`; Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`; Withholding Tax `$c31ee575-3fc7-4388-98ee-d75aa2fc5f87`; Automatic Account Codes `$639580c8-7356-11ed-a1eb-0242ac120002`.

**Birincil anahtar:** `Document No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Buy-from Vendor No.` | Code | 20 | Siparişin verildiği satıcı numarası | 2 |
| `Document No.` | Code | 20 | Belge numarası | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Type` | Enum |  | Tür (0 boş, 1 Ana hesap, 2 Stok, 3 Kaynak, 4 Duran varlık, 5 Ek maliyet, 10 Dağıtım hesabı) | 5 |
| `No.` | Code | 20 | Stok, hesap veya kaynak numarası (Type alanına göre) | 6 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 7 |
| `Posting Group` | Code | 20 | Muhasebe grubu | 8 |
| `Expected Receipt Date` | Date |  | Beklenen teslim alma tarihi | 10 |
| `Description` | Text | 100 | Açıklama | 11 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 12 |
| `Unit of Measure` | Text | 50 | Ölçü birimi | 13 |
| `Quantity` | Decimal |  | Miktar | 15 |
| `Direct Unit Cost` | Decimal |  | Doğrudan birim maliyet (alış fiyatı) | 22 |
| `Unit Cost (LCY)` | Decimal |  | Birim maliyet, yerel para biriminde | 23 |
| `VAT %` | Decimal |  | KDV oranı (%) | 25 |
| `Line Discount %` | Decimal |  | Satır iskontosu (%) | 27 |
| `Line Discount Amount` | Decimal |  | Satır iskontosu tutarı | 28 |
| `Amount` | Decimal |  | Tutar | 29 |
| `Amount Including VAT` | Decimal |  | KDV dahil tutar | 30 |
| `Unit Price (LCY)` | Decimal |  | Birim satış fiyatı, yerel para biriminde | 31 |
| `Allow Invoice Disc.` | Boolean |  | Fatura iskontosuna izin ver | 32 |
| `Gross Weight` | Decimal |  | Brüt ağırlık | 34 |
| `Net Weight` | Decimal |  | Net ağırlık | 35 |
| `Units per Parcel` | Decimal |  | Koli başına birim | 36 |
| `Unit Volume` | Decimal |  | Birim hacim | 37 |
| `Appl.-to Item Entry` | Integer |  | Kapatılacak stok hareketi numarası | 38 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 40 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 41 |
| `Job No.` | Code | 20 | Proje numarası | 45 |
| `Indirect Cost %` | Decimal |  | Dolaylı maliyet (%) | 54 |
| `Receipt No.` | Code | 20 | Mal girişi numarası | 63 |
| `Receipt Line No.` | Integer |  | Mal girişi satır numarası | 64 |
| `Order No.` | Code | 20 | Sipariş numarası | 65 |
| `Order Line No.` | Integer |  | Sipariş satır numarası | 66 |
| `Pay-to Vendor No.` | Code | 20 | Ödeme yapılacak satıcı numarası | 68 |
| `Inv. Discount Amount` | Decimal |  | Fatura iskontosu tutarı | 69 |
| `Vendor Item No.` | Text | 50 | Satıcının ürün numarası | 70 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 74 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 75 |
| `VAT Calculation Type` | Enum |  | KDV hesaplama türü (0 Normal KDV, 1 Sorumlu sıfatıyla KDV, 2 Tamamı KDV, 3 Satış vergisi, 4 KDV'ye tabi değil) | 77 |
| `Transaction Type` | Code | 10 | İşlem türü (Intrastat) | 78 |
| `Transport Method` | Code | 10 | Taşıma yöntemi (Intrastat) | 79 |
| `Attached to Line No.` | Integer |  | Bağlı olduğu satır numarası | 80 |
| `Entry Point` | Code | 10 | Giriş noktası | 81 |
| `Area` | Code | 10 | Alan (Intrastat) | 82 |
| `Transaction Specification` | Code | 10 | İşlem ayrıntısı (Intrastat) | 83 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 85 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi | 86 |
| `Tax Group Code` | Code | 20 | Satış vergisi grubu kodu | 87 |
| `Use Tax` | Boolean |  | Kullanım vergisi | 88 |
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
| `IC Cross-Reference No.` | Code | 50 | Şirketler arası çapraz referans numarası | 138 |
| `Pmt. Discount Amount` | Decimal |  | Peşin iskontosu tutarı | 145 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Job Task No.` | Code | 20 | Proje görevi numarası | 1001 |
| `Job Line Type` | Enum |  | Proje satır türü (0 boş, 1 Bütçe, 2 Faturalanabilir, 3 Bütçe ve faturalanabilir) | 1002 |
| `Job Unit Price` | Decimal |  | Proje birim fiyatı | 1003 |
| `Job Total Price` | Decimal |  | Proje toplam fiyatı | 1004 |
| `Job Line Amount` | Decimal |  | Proje satır tutarı | 1005 |
| `Job Line Discount Amount` | Decimal |  | Proje satır iskontosu tutarı | 1006 |
| `Job Line Discount %` | Decimal |  | Proje satır iskontosu (%) | 1007 |
| `Job Unit Price (LCY)` | Decimal |  | Proje birim fiyatı, yerel para biriminde | 1008 |
| `Job Total Price (LCY)` | Decimal |  | Proje toplam fiyatı, yerel para biriminde | 1009 |
| `Job Line Amount (LCY)` | Decimal |  | Proje satır tutarı, yerel para biriminde | 1010 |
| `Job Line Disc. Amount (LCY)` | Decimal |  | Proje satır iskontosu tutarı, yerel para biriminde | 1011 |
| `Job Currency Factor` | Decimal |  | Proje kur çarpanı | 1012 |
| `Job Currency Code` | Code | 20 | Proje para birimi kodu | 1013 |
| `Job Planning Line No.` | Integer |  | Proje planlama satırı numarası | 1019 |
| `Deferral Code` | Code | 10 | Erteleme şablonu kodu | 1700 |
| `Allocation Account No.` | Code | 20 | Dağıtım hesabı numarası | 2678 |
| `Alloc. Purch. Line SystemId` | Guid |  | Dağıtılan alış satırının SystemId değeri | 2679 |
| `Matched Order Lines` | Integer |  | Eşleşen sipariş satırı sayısı; FlowField, SQL'de yok, kaynağı Posted Matched Order Line | 2701 |
| `Variant Code` | Code | 10 | Varyant kodu | 5402 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 5403 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 5404 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 5407 |
| `Quantity (Base)` | Decimal |  | Miktar (temel birimde) | 5415 |
| `FA Posting Date` | Date |  | Duran varlık kayıt tarihi | 5600 |
| `FA Posting Type` | Enum |  | Duran varlık kayıt türü (0 boş, 1 Edinme maliyeti, 2 Bakım, 4 Değer artışı) | 5601 |
| `Depreciation Book Code` | Code | 10 | Amortisman defteri kodu | 5602 |
| `Salvage Value` | Decimal |  | Hurda değeri | 5603 |
| `Depr. until FA Posting Date` | Boolean |  | Kayıt tarihine kadar amortisman ayır | 5605 |
| `Depr. Acquisition Cost` | Boolean |  | Edinme maliyetine amortisman ayır | 5606 |
| `Maintenance Code` | Code | 10 | Bakım kodu | 5609 |
| `Insurance No.` | Code | 20 | Sigorta poliçesi numarası | 5610 |
| `Budgeted FA No.` | Code | 20 | Bütçelenen duran varlık numarası | 5611 |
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
| `Non-Deductible VAT %` | Decimal |  | İndirilemeyen KDV oranı (%) | 6200 |
| `Non-Deductible VAT Base` | Decimal |  | İndirilemeyen KDV matrahı | 6201 |
| `Non-Deductible VAT Amount` | Decimal |  | İndirilemeyen KDV tutarı | 6202 |
| `Non-Deductible VAT Diff.` | Decimal |  | İndirilemeyen KDV farkı | 6203 |
| `Return Reason Code` | Code | 10 | İade nedeni kodu | 6608 |
| `Price Calculation Method` | Enum |  | Fiyat hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7000 |
| `Buy-from Vendor Name` | Text | 100 | Sipariş verilen satıcı: satıcı adı; FlowField, SQL'de yok, kaynağı Vendor | 8512 |
| `No. of Fixed Asset Cards` | Integer |  | Oluşturulacak duran varlık kartı sayısı | 12100 |
| `Overhead Rate` | Decimal |  | Genel gider oranı | 99000755 |
| `Spend Request No.` | Code | 20 | Harcama talebi numarası | 147 |
| `Spend Request Close` | Boolean |  | Harcama talebini kapat | 148 |
| `Prod. Order No.` | Code | 20 | Üretim emri numarası | 5401 |
| `Routing No.` | Code | 20 | Rota numarası | 99000750 |
| `Operation No.` | Code | 10 | Operasyon numarası | 99000751 |
| `Work Center No.` | Code | 20 | İş merkezi numarası | 99000752 |
| `Prod. Order Line No.` | Integer |  | Üretim emri satır numarası | 99000754 |
| `Routing Reference No.` | Integer |  | Rota referans numarası | 99000759 |
| `Subscription Contract No.` | Code | 20 | Abonelik sözleşmesi numarası; Subscription Billing eklentisi | 8051 |
| `Subscription Contract Line No.` | Integer |  | Abonelik sözleşmesi satır numarası; Subscription Billing eklentisi | 8052 |
| `Recurring Billing from` | Date |  | Faturalanan dönemin başı; Subscription Billing eklentisi | 8053 |
| `Recurring Billing to` | Date |  | Faturalanan dönemin sonu; Subscription Billing eklentisi | 8054 |
| `Discount` | Boolean |  | İskonto satırı; Subscription Billing eklentisi | 8055 |
| `Sust. Account No.` | Code | 20 | Sürdürülebilirlik hesabı numarası; Sustainability eklentisi | 6210 |
| `Sust. Account Name` | Text | 100 | Sürdürülebilirlik hesabı adı; Sustainability eklentisi | 6211 |
| `Sust. Account Category` | Code | 20 | Sürdürülebilirlik hesabı kategorisi; Sustainability eklentisi | 6212 |
| `Sust. Account Subcategory` | Code | 20 | Sürdürülebilirlik hesabı alt kategorisi; Sustainability eklentisi | 6213 |
| `Emission CO2 Per Unit` | Decimal |  | Birim başına CO2 emisyonu; Sustainability eklentisi | 6214 |
| `Emission CH4 Per Unit` | Decimal |  | Birim başına CH4 emisyonu; Sustainability eklentisi | 6215 |
| `Emission N2O Per Unit` | Decimal |  | Birim başına N2O emisyonu; Sustainability eklentisi | 6216 |
| `Emission CO2` | Decimal |  | CO2 emisyonu; Sustainability eklentisi | 6217 |
| `Emission CH4` | Decimal |  | CH4 emisyonu; Sustainability eklentisi | 6218 |
| `Emission N2O` | Decimal |  | N2O emisyonu; Sustainability eklentisi | 6219 |
| `Energy Source Code` | Code | 20 | Enerji kaynağı kodu; Sustainability eklentisi | 6223 |
| `Renewable Energy` | Boolean |  | Yenilenebilir enerji; Sustainability eklentisi | 6224 |
| `Energy Consumption Per Unit` | Decimal |  | Birim başına enerji tüketimi; Sustainability eklentisi | 6225 |
| `Energy Consumption` | Decimal |  | Enerji tüketimi; Sustainability eklentisi | 6226 |
| `Source of Emission Data` | Enum |  | Emisyon verisinin kaynağı (0 boş, 1 Satıcı, 2 Hesaplama, 3 Diğer); Sustainability eklentisi | 6228 |
| `Emission Verified` | Boolean |  | Emisyon doğrulandı; Sustainability eklentisi | 6229 |
| `CBAM Compliance` | Boolean |  | Sınırda karbon düzenlemesine (CBAM) uygun; Sustainability eklentisi | 6230 |
| `Emission Cost per Unit` | Decimal |  | Birim başına emisyon maliyeti; Sustainability eklentisi | 6231 |
| `Total Emission Cost` | Decimal |  | Toplam emisyon maliyeti; Sustainability eklentisi | 6232 |
| `Fuel/Electricity` | Decimal |  | Yakıt/elektrik miktarı; Sustainability eklentisi | 6235 |
| `Distance` | Decimal |  | Uzaklık; Sustainability eklentisi | 6236 |
| `Custom Amount` | Decimal |  | Özel miktar; Sustainability eklentisi | 6237 |
| `Installation Multiplier` | Decimal |  | Kurulum çarpanı; Sustainability eklentisi | 6238 |
| `Time Factor` | Decimal |  | Süre katsayısı; Sustainability eklentisi | 6239 |
| `CBAM Reported` | Boolean |  | CBAM bildirimine girdi; Sustainability eklentisi | 6250 |
| `Subc. Prod. Order No.` | Code | 20 | Üretim emri numarası (fason); Subcontracting eklentisi | 20543 |
| `Subc. Prod. Order Line No.` | Integer |  | Üretim emri satır numarası (fason); Subcontracting eklentisi | 20544 |
| `Subc. Routing No.` | Code | 20 | Rota numarası (fason); Subcontracting eklentisi | 20545 |
| `Subc. Rtng Reference No.` | Integer |  | Rota referans numarası (fason); Subcontracting eklentisi | 20546 |
| `Subc. Operation No.` | Code | 10 | Fason operasyon numarası; Subcontracting eklentisi | 20547 |
| `Subc. Work Center No.` | Code | 20 | Fason iş merkezi numarası; Subcontracting eklentisi | 20548 |
| `Service Transaction Type Code` | Code | 20 | Hizmet işlem türü kodu; Service Declaration eklentisi | 5010 |
| `Applicable For Serv. Decl.` | Boolean |  | Hizmet beyanına girer; Service Declaration eklentisi | 5011 |
| `Wthldg. Tax Bus. Post. Group` | Code | 20 | Stopaj iş muhasebe grubu; Withholding Tax eklentisi | 6784 |
| `Wthldg. Tax Prod. Post. Group` | Code | 20 | Stopaj ürün muhasebe grubu; Withholding Tax eklentisi | 6785 |
| `Automatic Account Group` | Code | 10 | Otomatik hesap dağıtımı grubu; Automatic Account Codes eklentisi | 4850 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Buy-from Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Document No.` | [`Purch. Inv. Header`](#purch-inv-header) | No. ile eşleşir |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Type = G/L Account iken |
| `No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Type = Item iken |
| `No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir; Type = Fixed Asset iken |
| `No.` | [`Item Charge`](08-stok.md#item-charge) | No. ile eşleşir; Type = Charge (Item) iken |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir; Type = Resource iken |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Posting Group` | [`Inventory Posting Group`](08-stok.md#inventory-posting-group) | Code ile eşleşir; Type = Item iken |
| `Posting Group` | [`FA Posting Group`](13-duran-varlik.md#fa-posting-group) | Code ile eşleşir; Type = Fixed Asset iken |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | No. ile eşleşir |
| `Pay-to Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Code ile eşleşir |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Code ile eşleşir |
| `Attached to Line No.` | [`Purch. Inv. Line`](#purch-inv-line) | Line No. ile eşleşir; Document No. = Document No. |
| `Entry Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Code ile eşleşir |
| `Area` | [`Area`](20-genel.md#area) | Code ile eşleşir |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Code ile eşleşir |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Code ile eşleşir |
| `Blanket Order No.` | [`Purchase Header`](#purchase-header) | No. ile eşleşir |
| `Blanket Order Line No.` | [`Purchase Line`](#purchase-line) | Line No. ile eşleşir; Document No. = Blanket Order No. |
| `IC Partner Code` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Job Task No. ile eşleşir; Job No. = Job No. |
| `Deferral Code` | [`Deferral Template`](01-finans.md#deferral-template) | Deferral Code ile eşleşir |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code; Item Filter = No.; Variant Filter = Variant Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Depreciation Book Code` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Code ile eşleşir |
| `Maintenance Code` | [`Maintenance`](13-duran-varlik.md#maintenance) | Code ile eşleşir |
| `Insurance No.` | [`Insurance`](13-duran-varlik.md#insurance) | No. ile eşleşir |
| `Budgeted FA No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir |
| `Duplicate in Depreciation Book` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Code ile eşleşir |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Item Category Code` | [`Item Category`](08-stok.md#item-category) | Code ile eşleşir; Type = Item iken |
| `Purchasing Code` | [`Purchasing`](08-stok.md#purchasing) | Code ile eşleşir |
| `Item Reference Unit of Measure` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Return Reason Code` | [`Return Reason`](20-genel.md#return-reason) | Code ile eşleşir |
| `Spend Request No.` | [`Spend Request`](01-finans.md#spend-request) | No. ile eşleşir |
| `Prod. Order No.` | [`Production Order`](10-uretim.md#production-order) | No. ile eşleşir |
| `Routing No.` | [`Routing Header`](10-uretim.md#routing-header) | No. ile eşleşir |
| `Operation No.` | [`Prod. Order Routing Line`](10-uretim.md#prod-order-routing-line) | Operation No. ile eşleşir; Prod. Order No. = Prod. Order No.; Routing No. = Routing No. |
| `Work Center No.` | [`Work Center`](10-uretim.md#work-center) | No. ile eşleşir |
| `Prod. Order Line No.` | [`Prod. Order Line`](10-uretim.md#prod-order-line) | Line No. ile eşleşir; Prod. Order No. = Prod. Order No. |
| `Subscription Contract No.` | [`Vendor Subscription Contract`](25-abonelik.md#vendor-subscription-contract) | No. ile eşleşir |
| `Subscription Contract Line No.` | [`Vend. Sub. Contract Line`](25-abonelik.md#vend-sub-contract-line) | Line No. ile eşleşir; Subscription Contract No. = Subscription Contract No. |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | No. ile eşleşir |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Code ile eşleşir |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Code ile eşleşir; Category Code = Sust. Account Category |
| `Energy Source Code` | [`Sustainability Energy Source`](27-surdurulebilirlik.md#sustainability-energy-source) | No. ile eşleşir |
| `Subc. Prod. Order No.` | [`Production Order`](10-uretim.md#production-order) | No. ile eşleşir |
| `Subc. Prod. Order Line No.` | [`Prod. Order Line`](10-uretim.md#prod-order-line) | Line No. ile eşleşir; Prod. Order No. = Subc. Prod. Order No. |
| `Subc. Routing No.` | [`Routing Header`](10-uretim.md#routing-header) | No. ile eşleşir |
| `Subc. Operation No.` | [`Prod. Order Routing Line`](10-uretim.md#prod-order-routing-line) | Operation No. ile eşleşir; Prod. Order No. = Prod. Order No.; Routing No. = Subc. Routing No.; Routing Reference No. = Subc. Rtng Reference No. |
| `Subc. Work Center No.` | [`Work Center`](10-uretim.md#work-center) | No. ile eşleşir |
| `Service Transaction Type Code` | [`Service Transaction Type`](29-diger-eklentiler.md#service-transaction-type) | Code ile eşleşir |
| `Wthldg. Tax Bus. Post. Group` | [`Wthldg. Tax Bus. Post. Group`](29-diger-eklentiler.md#wthldg-tax-bus-post-group) | Code ile eşleşir |
| `Wthldg. Tax Prod. Post. Group` | [`Wthldg. Tax Prod. Post. Group`](29-diger-eklentiler.md#wthldg-tax-prod-post-group) | Code ile eşleşir |
| `Automatic Account Group` | [`Automatic Account Header`](29-diger-eklentiler.md#automatic-account-header) | No. ile eşleşir |

## Purch. Cr. Memo Hdr.

Kaydedilmiş satınalma alacak dekontu başlıkları

> Tablo numarası 124. SQL adı: Business Central'da `[ŞİRKET ADI$Purch_ Cr_ Memo Hdr_$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Purch_ Cr_ Memo Hdr_]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`; Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`; Withholding Tax `$c31ee575-3fc7-4388-98ee-d75aa2fc5f87`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Buy-from Vendor No.` | Code | 20 | Siparişin verildiği satıcı numarası | 2 |
| `No.` | Code | 20 | Alacak dekontu numarası (sistemin verdiği) | 3 |
| `Pay-to Vendor No.` | Code | 20 | Ödeme yapılacak satıcı numarası | 4 |
| `Pay-to Name` | Text | 100 | Ödeme yapılacak satıcı: ad | 5 |
| `Pay-to Name 2` | Text | 50 | Ödeme yapılacak satıcı: adın devamı | 6 |
| `Pay-to Address` | Text | 100 | Ödeme yapılacak satıcı: adres | 7 |
| `Pay-to Address 2` | Text | 50 | Ödeme yapılacak satıcı: adresin devamı | 8 |
| `Pay-to City` | Text | 30 | Ödeme yapılacak satıcı: il/ilçe | 9 |
| `Pay-to Contact` | Text | 100 | Ödeme yapılacak satıcı: ilgili kişi | 10 |
| `Your Reference` | Text | 35 | Karşı tarafın referansı | 11 |
| `Ship-to Code` | Code | 10 | Sevk adresi kodu | 12 |
| `Ship-to Name` | Text | 100 | Sevk adresi: ad | 13 |
| `Ship-to Name 2` | Text | 50 | Sevk adresi: adın devamı | 14 |
| `Ship-to Address` | Text | 100 | Sevk adresi: adres | 15 |
| `Ship-to Address 2` | Text | 50 | Sevk adresi: adresin devamı | 16 |
| `Ship-to City` | Text | 30 | Sevk adresi: il/ilçe | 17 |
| `Ship-to Contact` | Text | 100 | Sevk adresi: ilgili kişi | 18 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 20 |
| `Expected Receipt Date` | Date |  | Beklenen teslim alma tarihi | 21 |
| `Posting Description` | Text | 100 | Kayıt açıklaması | 22 |
| `Payment Terms Code` | Code | 10 | Ödeme koşulu kodu | 23 |
| `Due Date` | Date |  | Vade tarihi | 24 |
| `Payment Discount %` | Decimal |  | Peşin ödeme iskontosu (%) | 25 |
| `Pmt. Discount Date` | Date |  | Peşin ödeme iskontosu tarihi | 26 |
| `Shipment Method Code` | Code | 10 | Teslim şekli kodu | 27 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 28 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 29 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 30 |
| `Vendor Posting Group` | Code | 20 | Satıcı muhasebe grubu | 31 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 32 |
| `Currency Factor` | Decimal |  | Kur çarpanı (döviz tutarı / yerel tutar) | 33 |
| `Prices Including VAT` | Boolean |  | Fiyatlar KDV dahil | 35 |
| `Invoice Disc. Code` | Code | 20 | Fatura iskontosu kodu | 37 |
| `Language Code` | Code | 10 | Dil kodu | 41 |
| `Format Region` | Text | 80 | Sayı ve tarih biçimi bölgesi | 42 |
| `Purchaser Code` | Code | 20 | Satınalma temsilcisi kodu | 43 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Purch. Comment Line | 46 |
| `No. Printed` | Integer |  | Yazdırılma sayısı | 47 |
| `On Hold` | Code | 3 | Beklemede işareti | 51 |
| `Applies-to Doc. Type` | Enum |  | Kapatılacak belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 52 |
| `Applies-to Doc. No.` | Code | 20 | Kapatılacak belge numarası | 53 |
| `Bal. Account No.` | Code | 20 | Karşı hesap numarası | 55 |
| `Amount` | Decimal |  | Tutar; FlowField, SQL'de yok, kaynağı Purch. Cr. Memo Line | 60 |
| `Amount Including VAT` | Decimal |  | KDV dahil tutar; FlowField, SQL'de yok, kaynağı Purch. Cr. Memo Line | 61 |
| `Vendor Cr. Memo No.` | Code | 35 | Satıcının alacak dekontu numarası | 69 |
| `VAT Registration No.` | Text | 20 | Vergi kimlik numarası (KDV sicil no) | 70 |
| `Sell-to Customer No.` | Code | 20 | Siparişi veren müşteri numarası | 72 |
| `Reason Code` | Code | 10 | Neden kodu | 73 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 74 |
| `Transaction Type` | Code | 10 | İşlem türü (Intrastat) | 76 |
| `Transport Method` | Code | 10 | Taşıma yöntemi (Intrastat) | 77 |
| `VAT Country/Region Code` | Code | 10 | KDV ülke/bölge kodu | 78 |
| `Buy-from Vendor Name` | Text | 100 | Sipariş verilen satıcı: satıcı adı | 79 |
| `Buy-from Vendor Name 2` | Text | 50 | Sipariş verilen satıcı: satıcı adının devamı | 80 |
| `Buy-from Address` | Text | 100 | Sipariş verilen satıcı: adres | 81 |
| `Buy-from Address 2` | Text | 50 | Sipariş verilen satıcı: adresin devamı | 82 |
| `Buy-from City` | Text | 30 | Sipariş verilen satıcı: il/ilçe | 83 |
| `Buy-from Contact` | Text | 100 | Sipariş verilen satıcı: ilgili kişi | 84 |
| `Pay-to Post Code` | Code | 20 | Ödeme yapılacak satıcı: posta kodu | 85 |
| `Pay-to County` | Text | 30 | Ödeme yapılacak satıcı: bölge/eyalet | 86 |
| `Pay-to Country/Region Code` | Code | 10 | Ödeme yapılacak satıcı: ülke/bölge kodu | 87 |
| `Buy-from Post Code` | Code | 20 | Sipariş verilen satıcı: posta kodu | 88 |
| `Buy-from County` | Text | 30 | Sipariş verilen satıcı: bölge/eyalet | 89 |
| `Buy-from Country/Region Code` | Code | 10 | Sipariş verilen satıcı: ülke/bölge kodu | 90 |
| `Ship-to Post Code` | Code | 20 | Sevk adresi: posta kodu | 91 |
| `Ship-to County` | Text | 30 | Sevk adresi: bölge/eyalet | 92 |
| `Ship-to Country/Region Code` | Code | 10 | Sevk adresi: ülke/bölge kodu | 93 |
| `Bal. Account Type` | Enum |  | Karşı hesap türü (0 Ana hesap, 1 Banka hesabı) | 94 |
| `Order Address Code` | Code | 10 | Sipariş adresi kodu | 95 |
| `Entry Point` | Code | 10 | Giriş noktası | 97 |
| `Correction` | Boolean |  | Düzeltme kaydı (borç/alacak eksi tutarla) | 98 |
| `Document Date` | Date |  | Belge tarihi | 99 |
| `Area` | Code | 10 | Alan (Intrastat) | 101 |
| `Transaction Specification` | Code | 10 | İşlem ayrıntısı (Intrastat) | 102 |
| `Payment Method Code` | Code | 10 | Ödeme yöntemi kodu | 104 |
| `Pre-Assigned No. Series` | Code | 20 | Taslak belgenin numara serisi | 107 |
| `No. Series` | Code | 20 | Numara serisi | 108 |
| `Pre-Assigned No.` | Code | 20 | Taslak belge numarası | 111 |
| `User ID` | Code | 50 | Kullanıcı | 112 |
| `Source Code` | Code | 10 | Kaynak kodu | 113 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 114 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi | 115 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 116 |
| `VAT Base Discount %` | Decimal |  | KDV matrahı iskontosu (%) | 119 |
| `Prepmt. Cr. Memo No. Series` | Code | 20 | Ön ödeme alacak dekontu numara serisi | 138 |
| `Prepayment Credit Memo` | Boolean |  | Ön ödeme alacak dekontu | 140 |
| `Prepayment Order No.` | Code | 20 | Ön ödemenin sipariş numarası | 141 |
| `Spend Request No.` | Code | 20 | Harcama talebi numarası | 146 |
| `Spend Request Close` | Boolean |  | Harcama talebini kapat | 147 |
| `VAT Reporting Date` | Date |  | KDV raporlama tarihi | 179 |
| `Ship-to Phone No.` | Text | 30 | Sevk adresi: telefon | 210 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Paid` | Boolean |  | Ödendi; FlowField, SQL'de yok, kaynağı Vendor Ledger Entry | 1302 |
| `Remaining Amount` | Decimal |  | Kalan tutar; FlowField, SQL'de yok, kaynağı Detailed Vendor Ledg. Entry | 1303 |
| `Vendor Ledger Entry No.` | Integer |  | Satıcı hareketi numarası | 1304 |
| `Invoice Discount Amount` | Decimal |  | Fatura iskontosu tutarı; FlowField, SQL'de yok, kaynağı Purch. Cr. Memo Line | 1305 |
| `Cancelled` | Boolean |  | İptal edildi; FlowField, SQL'de yok, kaynağı Cancelled Document | 1310 |
| `Corrective` | Boolean |  | Düzeltme belgesi; FlowField, SQL'de yok, kaynağı Cancelled Document | 1311 |
| `Campaign No.` | Code | 20 | Kampanya numarası | 5050 |
| `Buy-from Contact No.` | Code | 20 | Sipariş verilen satıcı: ilgili kişi numarası | 5052 |
| `Pay-to Contact No.` | Code | 20 | Ödeme yapılacak satıcı: ilgili kişi numarası | 5053 |
| `Responsibility Center` | Code | 10 | Sorumluluk merkezi | 5700 |
| `Return Order No.` | Code | 20 | İade siparişi numarası | 6601 |
| `Return Order No. Series` | Code | 20 | İade siparişi numara serisi | 6602 |
| `Price Calculation Method` | Enum |  | Fiyat hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7000 |
| `Draft Cr. Memo SystemId` | Guid |  | Taslak alacak dekontunun SystemId değeri | 8001 |
| `Recurring Billing` | Boolean |  | Abonelik faturalamasından oluştu; Subscription Billing eklentisi | 8051 |
| `Sustainability Lines Exist` | Boolean |  | Sürdürülebilirlik satırı var; FlowField, SQL'de yok, kaynağı Purch. Cr. Memo Line; Sustainability eklentisi | 6210 |
| `Emission C02` | Decimal |  | CO2 emisyonu; FlowField, SQL'de yok, kaynağı Sustainability Ledger Entry; Sustainability eklentisi | 6211 |
| `Emission CH4` | Decimal |  | CH4 emisyonu; FlowField, SQL'de yok, kaynağı Sustainability Ledger Entry; Sustainability eklentisi | 6212 |
| `Emission N2O` | Decimal |  | N2O emisyonu; FlowField, SQL'de yok, kaynağı Sustainability Ledger Entry; Sustainability eklentisi | 6213 |
| `Energy Consumption` | Decimal |  | Enerji tüketimi; FlowField, SQL'de yok, kaynağı Sustainability Ledger Entry; Sustainability eklentisi | 6214 |
| `Applicable For Serv. Decl.` | Boolean |  | Hizmet beyanına girer; Service Declaration eklentisi | 5010 |
| `Wthldg. Tax Bus. Post. Group` | Code | 20 | Stopaj iş muhasebe grubu; Withholding Tax eklentisi | 6784 |
| `Rem. Wthldg. Tax Pre. Amt(LCY)` | Decimal |  | Kalan ön ödeme stopajı, yerel para biriminde; FlowField, SQL'de yok, kaynağı Withholding Tax Entry; Withholding Tax eklentisi | 6790 |
| `Paid Wthldg. Tax Pre. Amt(LCY)` | Decimal |  | Ödenen ön ödeme stopajı, yerel para biriminde; FlowField, SQL'de yok, kaynağı Withholding Tax Entry; Withholding Tax eklentisi | 6791 |
| `Tot. Wthldg. Tax Pre. Amt(LCY)` | Decimal |  | Toplam ön ödeme stopajı, yerel para biriminde; FlowField, SQL'de yok, kaynağı Withholding Tax Entry; Withholding Tax eklentisi | 6792 |
| `WHT Actual Vendor No.` | Code | 20 | Stopajın gerçek satıcı numarası; Withholding Tax eklentisi | 6793 |
| `Wthldg. Tax Document Marked` | Boolean |  | Stopaj belgesi işaretlendi; Withholding Tax eklentisi | 6797 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Buy-from Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Pay-to Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Pay-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Code ile eşleşir; Customer No. = Sell-to Customer No. |
| `Ship-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Code ile eşleşir |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Code ile eşleşir |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Vendor Posting Group` | [`Vendor Posting Group`](03-satici.md#vendor-posting-group) | Code ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |
| `Purchaser Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Code ile eşleşir |
| `Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Bal. Account Type = G/L Account iken |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Bal. Account Type = Bank Account iken |
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Code ile eşleşir |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Code ile eşleşir |
| `VAT Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Buy-from City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir |
| `Pay-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir |
| `Pay-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Buy-from Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir |
| `Buy-from Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Ship-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Order Address Code` | [`Order Address`](03-satici.md#order-address) | Code ile eşleşir; Vendor No. = Buy-from Vendor No. |
| `Entry Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Code ile eşleşir |
| `Area` | [`Area`](20-genel.md#area) | Code ile eşleşir |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Code ile eşleşir |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Code ile eşleşir |
| `Pre-Assigned No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `Prepmt. Cr. Memo No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Spend Request No.` | [`Spend Request`](01-finans.md#spend-request) | No. ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Vendor Ledger Entry No.` | [`Vendor Ledger Entry`](03-satici.md#vendor-ledger-entry) | Entry No. ile eşleşir |
| `Campaign No.` | [`Campaign`](16-crm.md#campaign) | No. ile eşleşir |
| `Buy-from Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Pay-to Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Return Order No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Wthldg. Tax Bus. Post. Group` | [`Wthldg. Tax Bus. Post. Group`](29-diger-eklentiler.md#wthldg-tax-bus-post-group) | Code ile eşleşir |

## Purch. Cr. Memo Line

Kaydedilmiş satınalma alacak dekontu satırları

> Tablo numarası 125. SQL adı: Business Central'da `[ŞİRKET ADI$Purch_ Cr_ Memo Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Purch_ Cr_ Memo Line]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`; Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`; Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`; Withholding Tax `$c31ee575-3fc7-4388-98ee-d75aa2fc5f87`; Automatic Account Codes `$639580c8-7356-11ed-a1eb-0242ac120002`.

**Birincil anahtar:** `Document No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Buy-from Vendor No.` | Code | 20 | Siparişin verildiği satıcı numarası | 2 |
| `Document No.` | Code | 20 | Belge numarası | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Type` | Enum |  | Tür (0 boş, 1 Ana hesap, 2 Stok, 3 Kaynak, 4 Duran varlık, 5 Ek maliyet, 10 Dağıtım hesabı) | 5 |
| `No.` | Code | 20 | Stok, hesap veya kaynak numarası (Type alanına göre) | 6 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 7 |
| `Posting Group` | Code | 20 | Muhasebe grubu | 8 |
| `Expected Receipt Date` | Date |  | Beklenen teslim alma tarihi | 10 |
| `Description` | Text | 100 | Açıklama | 11 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 12 |
| `Unit of Measure` | Text | 50 | Ölçü birimi | 13 |
| `Quantity` | Decimal |  | Miktar | 15 |
| `Direct Unit Cost` | Decimal |  | Doğrudan birim maliyet (alış fiyatı) | 22 |
| `Unit Cost (LCY)` | Decimal |  | Birim maliyet, yerel para biriminde | 23 |
| `VAT %` | Decimal |  | KDV oranı (%) | 25 |
| `Line Discount %` | Decimal |  | Satır iskontosu (%) | 27 |
| `Line Discount Amount` | Decimal |  | Satır iskontosu tutarı | 28 |
| `Amount` | Decimal |  | Tutar | 29 |
| `Amount Including VAT` | Decimal |  | KDV dahil tutar | 30 |
| `Unit Price (LCY)` | Decimal |  | Birim satış fiyatı, yerel para biriminde | 31 |
| `Allow Invoice Disc.` | Boolean |  | Fatura iskontosuna izin ver | 32 |
| `Gross Weight` | Decimal |  | Brüt ağırlık | 34 |
| `Net Weight` | Decimal |  | Net ağırlık | 35 |
| `Units per Parcel` | Decimal |  | Koli başına birim | 36 |
| `Unit Volume` | Decimal |  | Birim hacim | 37 |
| `Appl.-to Item Entry` | Integer |  | Kapatılacak stok hareketi numarası | 38 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 40 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 41 |
| `Job No.` | Code | 20 | Proje numarası | 45 |
| `Indirect Cost %` | Decimal |  | Dolaylı maliyet (%) | 54 |
| `Order No.` | Code | 20 | Sipariş numarası | 65 |
| `Order Line No.` | Integer |  | Sipariş satır numarası | 66 |
| `Pay-to Vendor No.` | Code | 20 | Ödeme yapılacak satıcı numarası | 68 |
| `Inv. Discount Amount` | Decimal |  | Fatura iskontosu tutarı | 69 |
| `Vendor Item No.` | Text | 50 | Satıcının ürün numarası | 70 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 74 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 75 |
| `VAT Calculation Type` | Enum |  | KDV hesaplama türü (0 Normal KDV, 1 Sorumlu sıfatıyla KDV, 2 Tamamı KDV, 3 Satış vergisi, 4 KDV'ye tabi değil) | 77 |
| `Transaction Type` | Code | 10 | İşlem türü (Intrastat) | 78 |
| `Transport Method` | Code | 10 | Taşıma yöntemi (Intrastat) | 79 |
| `Attached to Line No.` | Integer |  | Bağlı olduğu satır numarası | 80 |
| `Entry Point` | Code | 10 | Giriş noktası | 81 |
| `Area` | Code | 10 | Alan (Intrastat) | 82 |
| `Transaction Specification` | Code | 10 | İşlem ayrıntısı (Intrastat) | 83 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 85 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi | 86 |
| `Tax Group Code` | Code | 20 | Satış vergisi grubu kodu | 87 |
| `Use Tax` | Boolean |  | Kullanım vergisi | 88 |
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
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Job Task No.` | Code | 20 | Proje görevi numarası | 1001 |
| `Job Line Type` | Enum |  | Proje satır türü (0 boş, 1 Bütçe, 2 Faturalanabilir, 3 Bütçe ve faturalanabilir) | 1002 |
| `Job Unit Price` | Decimal |  | Proje birim fiyatı | 1003 |
| `Job Total Price` | Decimal |  | Proje toplam fiyatı | 1004 |
| `Job Line Amount` | Decimal |  | Proje satır tutarı | 1005 |
| `Job Line Discount Amount` | Decimal |  | Proje satır iskontosu tutarı | 1006 |
| `Job Line Discount %` | Decimal |  | Proje satır iskontosu (%) | 1007 |
| `Job Unit Price (LCY)` | Decimal |  | Proje birim fiyatı, yerel para biriminde | 1008 |
| `Job Total Price (LCY)` | Decimal |  | Proje toplam fiyatı, yerel para biriminde | 1009 |
| `Job Line Amount (LCY)` | Decimal |  | Proje satır tutarı, yerel para biriminde | 1010 |
| `Job Line Disc. Amount (LCY)` | Decimal |  | Proje satır iskontosu tutarı, yerel para biriminde | 1011 |
| `Job Currency Factor` | Decimal |  | Proje kur çarpanı | 1012 |
| `Job Currency Code` | Code | 20 | Proje para birimi kodu | 1013 |
| `Job Planning Line No.` | Integer |  | Proje planlama satırı numarası | 1019 |
| `Deferral Code` | Code | 10 | Erteleme şablonu kodu | 1700 |
| `Variant Code` | Code | 10 | Varyant kodu | 5402 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 5403 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 5404 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 5407 |
| `Quantity (Base)` | Decimal |  | Miktar (temel birimde) | 5415 |
| `FA Posting Date` | Date |  | Duran varlık kayıt tarihi | 5600 |
| `FA Posting Type` | Enum |  | Duran varlık kayıt türü (0 boş, 1 Edinme maliyeti, 2 Bakım, 4 Değer artışı) | 5601 |
| `Depreciation Book Code` | Code | 10 | Amortisman defteri kodu | 5602 |
| `Salvage Value` | Decimal |  | Hurda değeri | 5603 |
| `Depr. until FA Posting Date` | Boolean |  | Kayıt tarihine kadar amortisman ayır | 5605 |
| `Depr. Acquisition Cost` | Boolean |  | Edinme maliyetine amortisman ayır | 5606 |
| `Maintenance Code` | Code | 10 | Bakım kodu | 5609 |
| `Insurance No.` | Code | 20 | Sigorta poliçesi numarası | 5610 |
| `Budgeted FA No.` | Code | 20 | Bütçelenen duran varlık numarası | 5611 |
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
| `Non-Deductible VAT %` | Decimal |  | İndirilemeyen KDV oranı (%) | 6200 |
| `Non-Deductible VAT Base` | Decimal |  | İndirilemeyen KDV matrahı | 6201 |
| `Non-Deductible VAT Amount` | Decimal |  | İndirilemeyen KDV tutarı | 6202 |
| `Non-Deductible VAT Diff.` | Decimal |  | İndirilemeyen KDV farkı | 6203 |
| `Return Shipment No.` | Code | 20 | İade sevkiyatı numarası | 6600 |
| `Return Shipment Line No.` | Integer |  | İade sevkiyatı satır numarası | 6601 |
| `Return Reason Code` | Code | 10 | İade nedeni kodu | 6608 |
| `Price Calculation Method` | Enum |  | Fiyat hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7000 |
| `Buy-from Vendor Name` | Text | 100 | Sipariş verilen satıcı: satıcı adı; FlowField, SQL'de yok, kaynağı Vendor | 8512 |
| `Prod. Order No.` | Code | 20 | Üretim emri numarası | 5401 |
| `Subscription Contract No.` | Code | 20 | Abonelik sözleşmesi numarası; Subscription Billing eklentisi | 8051 |
| `Subscription Contract Line No.` | Integer |  | Abonelik sözleşmesi satır numarası; Subscription Billing eklentisi | 8052 |
| `Recurring Billing from` | Date |  | Faturalanan dönemin başı; Subscription Billing eklentisi | 8053 |
| `Recurring Billing to` | Date |  | Faturalanan dönemin sonu; Subscription Billing eklentisi | 8054 |
| `Sust. Account No.` | Code | 20 | Sürdürülebilirlik hesabı numarası; Sustainability eklentisi | 6210 |
| `Sust. Account Name` | Text | 100 | Sürdürülebilirlik hesabı adı; Sustainability eklentisi | 6211 |
| `Sust. Account Category` | Code | 20 | Sürdürülebilirlik hesabı kategorisi; Sustainability eklentisi | 6212 |
| `Sust. Account Subcategory` | Code | 20 | Sürdürülebilirlik hesabı alt kategorisi; Sustainability eklentisi | 6213 |
| `Emission CO2 Per Unit` | Decimal |  | Birim başına CO2 emisyonu; Sustainability eklentisi | 6214 |
| `Emission CH4 Per Unit` | Decimal |  | Birim başına CH4 emisyonu; Sustainability eklentisi | 6215 |
| `Emission N2O Per Unit` | Decimal |  | Birim başına N2O emisyonu; Sustainability eklentisi | 6216 |
| `Emission CO2` | Decimal |  | CO2 emisyonu; Sustainability eklentisi | 6217 |
| `Emission CH4` | Decimal |  | CH4 emisyonu; Sustainability eklentisi | 6218 |
| `Emission N2O` | Decimal |  | N2O emisyonu; Sustainability eklentisi | 6219 |
| `Energy Source Code` | Code | 20 | Enerji kaynağı kodu; Sustainability eklentisi | 6223 |
| `Renewable Energy` | Boolean |  | Yenilenebilir enerji; Sustainability eklentisi | 6224 |
| `Energy Consumption Per Unit` | Decimal |  | Birim başına enerji tüketimi; Sustainability eklentisi | 6225 |
| `Energy Consumption` | Decimal |  | Enerji tüketimi; Sustainability eklentisi | 6226 |
| `Source of Emission Data` | Enum |  | Emisyon verisinin kaynağı (0 boş, 1 Satıcı, 2 Hesaplama, 3 Diğer); Sustainability eklentisi | 6228 |
| `Emission Verified` | Boolean |  | Emisyon doğrulandı; Sustainability eklentisi | 6229 |
| `CBAM Compliance` | Boolean |  | Sınırda karbon düzenlemesine (CBAM) uygun; Sustainability eklentisi | 6230 |
| `Emission Cost per Unit` | Decimal |  | Birim başına emisyon maliyeti; Sustainability eklentisi | 6231 |
| `Total Emission Cost` | Decimal |  | Toplam emisyon maliyeti; Sustainability eklentisi | 6232 |
| `Fuel/Electricity` | Decimal |  | Yakıt/elektrik miktarı; Sustainability eklentisi | 6235 |
| `Distance` | Decimal |  | Uzaklık; Sustainability eklentisi | 6236 |
| `Custom Amount` | Decimal |  | Özel miktar; Sustainability eklentisi | 6237 |
| `Installation Multiplier` | Decimal |  | Kurulum çarpanı; Sustainability eklentisi | 6238 |
| `Time Factor` | Decimal |  | Süre katsayısı; Sustainability eklentisi | 6239 |
| `Subc. Prod. Order No.` | Code | 20 | Üretim emri numarası (fason); Subcontracting eklentisi | 20543 |
| `Subc. Prod. Order Line No.` | Integer |  | Üretim emri satır numarası (fason); Subcontracting eklentisi | 20544 |
| `Subc. Routing No.` | Code | 20 | Rota numarası (fason); Subcontracting eklentisi | 20545 |
| `Subc. Rtng Reference No.` | Integer |  | Rota referans numarası (fason); Subcontracting eklentisi | 20546 |
| `Subc. Operation No.` | Code | 10 | Fason operasyon numarası; Subcontracting eklentisi | 20547 |
| `Subc. Work Center No.` | Code | 20 | Fason iş merkezi numarası; Subcontracting eklentisi | 20548 |
| `Service Transaction Type Code` | Code | 20 | Hizmet işlem türü kodu; Service Declaration eklentisi | 5010 |
| `Applicable For Serv. Decl.` | Boolean |  | Hizmet beyanına girer; Service Declaration eklentisi | 5011 |
| `Wthldg. Tax Bus. Post. Group` | Code | 20 | Stopaj iş muhasebe grubu; Withholding Tax eklentisi | 6784 |
| `Wthldg. Tax Prod. Post. Group` | Code | 20 | Stopaj ürün muhasebe grubu; Withholding Tax eklentisi | 6785 |
| `WHT Paid Amount Incl. VAT` | Decimal |  | KDV dahil ödenen tutar (stopaj hesabı için); Withholding Tax eklentisi | 6787 |
| `WHT Paid VAT` | Decimal |  | Ödenen KDV (stopaj hesabı için); Withholding Tax eklentisi | 6788 |
| `WHT External Document No.` | Code | 35 | Stopajın dış belge numarası; Withholding Tax eklentisi | 6789 |
| `Automatic Account Group` | Code | 10 | Otomatik hesap dağıtımı grubu; Automatic Account Codes eklentisi | 4850 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Buy-from Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Document No.` | [`Purch. Cr. Memo Hdr.`](#purch-cr-memo-hdr) | No. ile eşleşir |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Type = G/L Account iken |
| `No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Type = Item iken |
| `No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir; Type = Fixed Asset iken |
| `No.` | [`Item Charge`](08-stok.md#item-charge) | No. ile eşleşir; Type = Charge (Item) iken |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir; Type = Resource iken |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Posting Group` | [`Inventory Posting Group`](08-stok.md#inventory-posting-group) | Code ile eşleşir; Type = Item iken |
| `Posting Group` | [`FA Posting Group`](13-duran-varlik.md#fa-posting-group) | Code ile eşleşir; Type = Fixed Asset iken |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | No. ile eşleşir |
| `Pay-to Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Code ile eşleşir |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Code ile eşleşir |
| `Attached to Line No.` | [`Purch. Cr. Memo Line`](#purch-cr-memo-line) | Line No. ile eşleşir; Document No. = Document No. |
| `Entry Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Code ile eşleşir |
| `Area` | [`Area`](20-genel.md#area) | Code ile eşleşir |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Code ile eşleşir |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Code ile eşleşir |
| `Blanket Order No.` | [`Purchase Header`](#purchase-header) | No. ile eşleşir |
| `Blanket Order Line No.` | [`Purchase Line`](#purchase-line) | Line No. ile eşleşir; Document No. = Blanket Order No. |
| `IC Partner Code` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Job Task No. ile eşleşir; Job No. = Job No. |
| `Deferral Code` | [`Deferral Template`](01-finans.md#deferral-template) | Deferral Code ile eşleşir |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code; Item Filter = No.; Variant Filter = Variant Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Depreciation Book Code` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Code ile eşleşir |
| `Maintenance Code` | [`Maintenance`](13-duran-varlik.md#maintenance) | Code ile eşleşir |
| `Insurance No.` | [`Insurance`](13-duran-varlik.md#insurance) | No. ile eşleşir |
| `Budgeted FA No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir |
| `Duplicate in Depreciation Book` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Code ile eşleşir |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Item Category Code` | [`Item Category`](08-stok.md#item-category) | Code ile eşleşir; Type = Item iken |
| `Purchasing Code` | [`Purchasing`](08-stok.md#purchasing) | Code ile eşleşir |
| `Item Reference Unit of Measure` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Return Reason Code` | [`Return Reason`](20-genel.md#return-reason) | Code ile eşleşir |
| `Subscription Contract No.` | [`Vendor Subscription Contract`](25-abonelik.md#vendor-subscription-contract) | No. ile eşleşir |
| `Subscription Contract Line No.` | [`Vend. Sub. Contract Line`](25-abonelik.md#vend-sub-contract-line) | Line No. ile eşleşir; Subscription Contract No. = Subscription Contract No. |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | No. ile eşleşir |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Code ile eşleşir |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Code ile eşleşir; Category Code = Sust. Account Category |
| `Energy Source Code` | [`Sustainability Energy Source`](27-surdurulebilirlik.md#sustainability-energy-source) | No. ile eşleşir |
| `Subc. Prod. Order No.` | [`Production Order`](10-uretim.md#production-order) | No. ile eşleşir |
| `Subc. Prod. Order Line No.` | [`Prod. Order Line`](10-uretim.md#prod-order-line) | Line No. ile eşleşir; Prod. Order No. = Subc. Prod. Order No. |
| `Subc. Routing No.` | [`Routing Header`](10-uretim.md#routing-header) | No. ile eşleşir |
| `Subc. Operation No.` | [`Prod. Order Routing Line`](10-uretim.md#prod-order-routing-line) | Operation No. ile eşleşir; Prod. Order No. = Prod. Order No.; Routing No. = Subc. Routing No.; Routing Reference No. = Subc. Rtng Reference No. |
| `Subc. Work Center No.` | [`Work Center`](10-uretim.md#work-center) | No. ile eşleşir |
| `Service Transaction Type Code` | [`Service Transaction Type`](29-diger-eklentiler.md#service-transaction-type) | Code ile eşleşir |
| `Wthldg. Tax Bus. Post. Group` | [`Wthldg. Tax Bus. Post. Group`](29-diger-eklentiler.md#wthldg-tax-bus-post-group) | Code ile eşleşir |
| `Wthldg. Tax Prod. Post. Group` | [`Wthldg. Tax Prod. Post. Group`](29-diger-eklentiler.md#wthldg-tax-prod-post-group) | Code ile eşleşir |
| `Automatic Account Group` | [`Automatic Account Header`](29-diger-eklentiler.md#automatic-account-header) | No. ile eşleşir |

## Return Shipment Header

Satıcıya kaydedilmiş iade sevkiyatı başlıkları

> Tablo numarası 6650. SQL adı: Business Central'da `[ŞİRKET ADI$Return Shipment Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Return Shipment Header]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Withholding Tax `$c31ee575-3fc7-4388-98ee-d75aa2fc5f87`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Buy-from Vendor No.` | Code | 20 | Siparişin verildiği satıcı numarası | 2 |
| `No.` | Code | 20 | Numara | 3 |
| `Pay-to Vendor No.` | Code | 20 | Ödeme yapılacak satıcı numarası | 4 |
| `Pay-to Name` | Text | 100 | Ödeme yapılacak satıcı: ad | 5 |
| `Pay-to Name 2` | Text | 50 | Ödeme yapılacak satıcı: adın devamı | 6 |
| `Pay-to Address` | Text | 100 | Ödeme yapılacak satıcı: adres | 7 |
| `Pay-to Address 2` | Text | 50 | Ödeme yapılacak satıcı: adresin devamı | 8 |
| `Pay-to City` | Text | 30 | Ödeme yapılacak satıcı: il/ilçe | 9 |
| `Pay-to Contact` | Text | 100 | Ödeme yapılacak satıcı: ilgili kişi | 10 |
| `Your Reference` | Text | 35 | Karşı tarafın referansı | 11 |
| `Ship-to Code` | Code | 10 | Sevk adresi kodu | 12 |
| `Ship-to Name` | Text | 100 | Sevk adresi: ad | 13 |
| `Ship-to Name 2` | Text | 50 | Sevk adresi: adın devamı | 14 |
| `Ship-to Address` | Text | 100 | Sevk adresi: adres | 15 |
| `Ship-to Address 2` | Text | 50 | Sevk adresi: adresin devamı | 16 |
| `Ship-to City` | Text | 30 | Sevk adresi: il/ilçe | 17 |
| `Ship-to Contact` | Text | 100 | Sevk adresi: ilgili kişi | 18 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 20 |
| `Expected Receipt Date` | Date |  | Beklenen teslim alma tarihi | 21 |
| `Posting Description` | Text | 100 | Kayıt açıklaması | 22 |
| `Payment Terms Code` | Code | 10 | Ödeme koşulu kodu | 23 |
| `Due Date` | Date |  | Vade tarihi | 24 |
| `Payment Discount %` | Decimal |  | Peşin ödeme iskontosu (%) | 25 |
| `Pmt. Discount Date` | Date |  | Peşin ödeme iskontosu tarihi | 26 |
| `Shipment Method Code` | Code | 10 | Teslim şekli kodu | 27 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 28 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 29 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 30 |
| `Vendor Posting Group` | Code | 20 | Satıcı muhasebe grubu | 31 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 32 |
| `Currency Factor` | Decimal |  | Kur çarpanı (döviz tutarı / yerel tutar) | 33 |
| `Invoice Disc. Code` | Code | 20 | Fatura iskontosu kodu | 37 |
| `Language Code` | Code | 10 | Dil kodu | 41 |
| `Format Region` | Text | 80 | Sayı ve tarih biçimi bölgesi | 42 |
| `Purchaser Code` | Code | 20 | Satınalma temsilcisi kodu | 43 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Purch. Comment Line | 46 |
| `No. Printed` | Integer |  | Yazdırılma sayısı | 47 |
| `On Hold` | Code | 3 | Beklemede işareti | 51 |
| `Applies-to Doc. Type` | Enum |  | Kapatılacak belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 52 |
| `Applies-to Doc. No.` | Code | 20 | Kapatılacak belge numarası | 53 |
| `Bal. Account No.` | Code | 20 | Karşı hesap numarası | 55 |
| `VAT Registration No.` | Text | 20 | Vergi kimlik numarası (KDV sicil no) | 70 |
| `Sell-to Customer No.` | Code | 20 | Siparişi veren müşteri numarası | 72 |
| `Reason Code` | Code | 10 | Neden kodu | 73 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 74 |
| `Transaction Type` | Code | 10 | İşlem türü (Intrastat) | 76 |
| `Transport Method` | Code | 10 | Taşıma yöntemi (Intrastat) | 77 |
| `VAT Country/Region Code` | Code | 10 | KDV ülke/bölge kodu | 78 |
| `Buy-from Vendor Name` | Text | 100 | Sipariş verilen satıcı: satıcı adı | 79 |
| `Buy-from Vendor Name 2` | Text | 50 | Sipariş verilen satıcı: satıcı adının devamı | 80 |
| `Buy-from Address` | Text | 100 | Sipariş verilen satıcı: adres | 81 |
| `Buy-from Address 2` | Text | 50 | Sipariş verilen satıcı: adresin devamı | 82 |
| `Buy-from City` | Text | 30 | Sipariş verilen satıcı: il/ilçe | 83 |
| `Buy-from Contact` | Text | 100 | Sipariş verilen satıcı: ilgili kişi | 84 |
| `Pay-to Post Code` | Code | 20 | Ödeme yapılacak satıcı: posta kodu | 85 |
| `Pay-to County` | Text | 30 | Ödeme yapılacak satıcı: bölge/eyalet | 86 |
| `Pay-to Country/Region Code` | Code | 10 | Ödeme yapılacak satıcı: ülke/bölge kodu | 87 |
| `Buy-from Post Code` | Code | 20 | Sipariş verilen satıcı: posta kodu | 88 |
| `Buy-from County` | Text | 30 | Sipariş verilen satıcı: bölge/eyalet | 89 |
| `Buy-from Country/Region Code` | Code | 10 | Sipariş verilen satıcı: ülke/bölge kodu | 90 |
| `Ship-to Post Code` | Code | 20 | Sevk adresi: posta kodu | 91 |
| `Ship-to County` | Text | 30 | Sevk adresi: bölge/eyalet | 92 |
| `Ship-to Country/Region Code` | Code | 10 | Sevk adresi: ülke/bölge kodu | 93 |
| `Bal. Account Type` | Enum |  | Karşı hesap türü (0 Ana hesap, 1 Banka hesabı) | 94 |
| `Order Address Code` | Code | 10 | Sipariş adresi kodu | 95 |
| `Entry Point` | Code | 10 | Giriş noktası | 97 |
| `Correction` | Boolean |  | Düzeltme kaydı (borç/alacak eksi tutarla) | 98 |
| `Document Date` | Date |  | Belge tarihi | 99 |
| `Area` | Code | 10 | Alan (Intrastat) | 101 |
| `Transaction Specification` | Code | 10 | İşlem ayrıntısı (Intrastat) | 102 |
| `Payment Method Code` | Code | 10 | Ödeme yöntemi kodu | 104 |
| `No. Series` | Code | 20 | Numara serisi | 108 |
| `User ID` | Code | 50 | Kullanıcı | 112 |
| `Source Code` | Code | 10 | Kaynak kodu | 113 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 114 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi | 115 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 116 |
| `VAT Base Discount %` | Decimal |  | KDV matrahı iskontosu (%) | 119 |
| `Ship-to Phone No.` | Text | 30 | Sevk adresi: telefon | 210 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Campaign No.` | Code | 20 | Kampanya numarası | 5050 |
| `Buy-from Contact No.` | Code | 20 | Sipariş verilen satıcı: ilgili kişi numarası | 5052 |
| `Pay-to Contact No.` | Code | 20 | Ödeme yapılacak satıcı: ilgili kişi numarası | 5053 |
| `Responsibility Center` | Code | 10 | Sorumluluk merkezi | 5700 |
| `Vendor Authorization No.` | Code | 35 | Satıcının iade onay numarası | 5800 |
| `Return Order No.` | Code | 20 | İade siparişi numarası | 6601 |
| `Return Order No. Series` | Code | 20 | İade siparişi numara serisi | 6602 |
| `Price Calculation Method` | Enum |  | Fiyat hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7000 |
| `Wthldg. Tax Bus. Post. Group` | Code | 20 | Stopaj iş muhasebe grubu; Withholding Tax eklentisi | 6784 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Buy-from Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Pay-to Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Pay-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Pay-to Country/Region Code = '' iken |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Code ile eşleşir; Customer No. = Sell-to Customer No. |
| `Ship-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Ship-to Country/Region Code = '' iken |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Code ile eşleşir |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Code ile eşleşir |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Vendor Posting Group` | [`Vendor Posting Group`](03-satici.md#vendor-posting-group) | Code ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |
| `Purchaser Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Code ile eşleşir |
| `Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Bal. Account Type = G/L Account iken |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Bal. Account Type = Bank Account iken |
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Code ile eşleşir |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Code ile eşleşir |
| `VAT Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Buy-from City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Buy-from Country/Region Code = '' iken |
| `Pay-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir; Pay-to Country/Region Code = '' iken |
| `Pay-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Buy-from Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir; Buy-from Country/Region Code = '' iken |
| `Buy-from Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Ship-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir; Ship-to Country/Region Code = '' iken |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Order Address Code` | [`Order Address`](03-satici.md#order-address) | Code ile eşleşir; Vendor No. = Buy-from Vendor No. |
| `Entry Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Code ile eşleşir |
| `Area` | [`Area`](20-genel.md#area) | Code ile eşleşir |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Code ile eşleşir |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Campaign No.` | [`Campaign`](16-crm.md#campaign) | No. ile eşleşir |
| `Buy-from Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Pay-to Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Return Order No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Wthldg. Tax Bus. Post. Group` | [`Wthldg. Tax Bus. Post. Group`](29-diger-eklentiler.md#wthldg-tax-bus-post-group) | Code ile eşleşir |

## Return Shipment Line

Satıcıya kaydedilmiş iade sevkiyatı satırları

> Tablo numarası 6651. SQL adı: Business Central'da `[ŞİRKET ADI$Return Shipment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Return Shipment Line]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`.

**Birincil anahtar:** `Document No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Buy-from Vendor No.` | Code | 20 | Siparişin verildiği satıcı numarası | 2 |
| `Document No.` | Code | 20 | Belge numarası | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Type` | Enum |  | Tür (0 boş, 1 Ana hesap, 2 Stok, 3 Kaynak, 4 Duran varlık, 5 Ek maliyet, 10 Dağıtım hesabı) | 5 |
| `No.` | Code | 20 | Numara | 6 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 7 |
| `Posting Group` | Code | 20 | Muhasebe grubu | 8 |
| `Description` | Text | 100 | Açıklama | 11 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 12 |
| `Unit of Measure` | Text | 50 | Ölçü birimi | 13 |
| `Quantity` | Decimal |  | Miktar | 15 |
| `Direct Unit Cost` | Decimal |  | Doğrudan birim maliyet (alış fiyatı) | 22 |
| `Unit Cost (LCY)` | Decimal |  | Birim maliyet, yerel para biriminde | 23 |
| `VAT %` | Decimal |  | KDV oranı (%) | 25 |
| `Line Discount %` | Decimal |  | Satır iskontosu (%) | 27 |
| `Unit Price (LCY)` | Decimal |  | Birim satış fiyatı, yerel para biriminde | 31 |
| `Allow Invoice Disc.` | Boolean |  | Fatura iskontosuna izin ver | 32 |
| `Gross Weight` | Decimal |  | Brüt ağırlık | 34 |
| `Net Weight` | Decimal |  | Net ağırlık | 35 |
| `Units per Parcel` | Decimal |  | Koli başına birim | 36 |
| `Unit Volume` | Decimal |  | Birim hacim | 37 |
| `Appl.-to Item Entry` | Integer |  | Kapatılacak stok hareketi numarası | 38 |
| `Item Shpt. Entry No.` | Integer |  | Sevkiyatın stok hareketi numarası | 39 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 40 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 41 |
| `Job No.` | Code | 20 | Proje numarası | 45 |
| `Indirect Cost %` | Decimal |  | Dolaylı maliyet (%) | 54 |
| `Quantity Invoiced` | Decimal |  | Faturalanan miktar | 61 |
| `Pay-to Vendor No.` | Code | 20 | Ödeme yapılacak satıcı numarası | 68 |
| `Vendor Item No.` | Text | 50 | Satıcının ürün numarası | 70 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 74 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 75 |
| `VAT Calculation Type` | Enum |  | KDV hesaplama türü (0 Normal KDV, 1 Sorumlu sıfatıyla KDV, 2 Tamamı KDV, 3 Satış vergisi, 4 KDV'ye tabi değil) | 77 |
| `Transaction Type` | Code | 10 | İşlem türü (Intrastat) | 78 |
| `Transport Method` | Code | 10 | Taşıma yöntemi (Intrastat) | 79 |
| `Attached to Line No.` | Integer |  | Bağlı olduğu satır numarası | 80 |
| `Entry Point` | Code | 10 | Giriş noktası | 81 |
| `Area` | Code | 10 | Alan (Intrastat) | 82 |
| `Transaction Specification` | Code | 10 | İşlem ayrıntısı (Intrastat) | 83 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 85 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi | 86 |
| `Tax Group Code` | Code | 20 | Satış vergisi grubu kodu | 87 |
| `Use Tax` | Boolean |  | Kullanım vergisi | 88 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 89 |
| `VAT Prod. Posting Group` | Code | 20 | KDV ürün muhasebe grubu | 90 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi); FlowField, SQL'de yok, kaynağı Return Shipment Header | 91 |
| `Blanket Order No.` | Code | 20 | Çerçeve sipariş numarası | 97 |
| `Blanket Order Line No.` | Integer |  | Çerçeve sipariş satır numarası | 98 |
| `VAT Base Amount` | Decimal |  | KDV matrahı | 99 |
| `Unit Cost` | Decimal |  | Birim maliyet | 100 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 131 |
| `IC Item Reference No.` | Code | 50 | Şirketler arası ürün referans numarası | 138 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Job Task No.` | Code | 20 | Proje görevi numarası | 1001 |
| `Job Planning Line No.` | Integer |  | Proje planlama satırı numarası | 1019 |
| `Variant Code` | Code | 10 | Varyant kodu | 5402 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 5403 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 5404 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 5407 |
| `Quantity (Base)` | Decimal |  | Miktar (temel birimde) | 5415 |
| `Qty. Invoiced (Base)` | Decimal |  | Faturalanan miktar (temel birimde) | 5461 |
| `FA Posting Date` | Date |  | Duran varlık kayıt tarihi | 5600 |
| `FA Posting Type` | Enum |  | Duran varlık kayıt türü (0 boş, 1 Edinme maliyeti, 2 Bakım, 4 Değer artışı) | 5601 |
| `Depreciation Book Code` | Code | 10 | Amortisman defteri kodu | 5602 |
| `Salvage Value` | Decimal |  | Hurda değeri | 5603 |
| `Depr. until FA Posting Date` | Boolean |  | Kayıt tarihine kadar amortisman ayır | 5605 |
| `Depr. Acquisition Cost` | Boolean |  | Edinme maliyetine amortisman ayır | 5606 |
| `Maintenance Code` | Code | 10 | Bakım kodu | 5609 |
| `Insurance No.` | Code | 20 | Sigorta poliçesi numarası | 5610 |
| `Budgeted FA No.` | Code | 20 | Bütçelenen duran varlık numarası | 5611 |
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
| `Return Qty. Shipped Not Invd.` | Decimal |  | Sevk edilip faturalanmayan iade miktarı | 5805 |
| `Item Charge Base Amount` | Decimal |  | Ek maliyet matrahı | 5811 |
| `Correction` | Boolean |  | Düzeltme kaydı (borç/alacak eksi tutarla) | 5817 |
| `Return Order No.` | Code | 20 | İade siparişi numarası | 6602 |
| `Return Order Line No.` | Integer |  | İade siparişi satır numarası | 6603 |
| `Return Reason Code` | Code | 10 | İade nedeni kodu | 6608 |
| `Price Calculation Method` | Enum |  | Fiyat hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7000 |
| `Buy-from Vendor Name` | Text | 100 | Sipariş verilen satıcı: satıcı adı; FlowField, SQL'de yok, kaynağı Vendor | 8512 |
| `Prod. Order No.` | Code | 20 | Üretim emri numarası | 5401 |
| `Sust. Account No.` | Code | 20 | Sürdürülebilirlik hesabı numarası; Sustainability eklentisi | 6210 |
| `Sust. Account Name` | Text | 100 | Sürdürülebilirlik hesabı adı; Sustainability eklentisi | 6211 |
| `Sust. Account Category` | Code | 20 | Sürdürülebilirlik hesabı kategorisi; Sustainability eklentisi | 6212 |
| `Sust. Account Subcategory` | Code | 20 | Sürdürülebilirlik hesabı alt kategorisi; Sustainability eklentisi | 6213 |
| `Emission CO2 Per Unit` | Decimal |  | Birim başına CO2 emisyonu; Sustainability eklentisi | 6214 |
| `Emission CH4 Per Unit` | Decimal |  | Birim başına CH4 emisyonu; Sustainability eklentisi | 6215 |
| `Emission N2O Per Unit` | Decimal |  | Birim başına N2O emisyonu; Sustainability eklentisi | 6216 |
| `Emission CO2` | Decimal |  | CO2 emisyonu; Sustainability eklentisi | 6217 |
| `Emission CH4` | Decimal |  | CH4 emisyonu; Sustainability eklentisi | 6218 |
| `Emission N2O` | Decimal |  | N2O emisyonu; Sustainability eklentisi | 6219 |
| `Energy Source Code` | Code | 20 | Enerji kaynağı kodu; Sustainability eklentisi | 6223 |
| `Renewable Energy` | Boolean |  | Yenilenebilir enerji; Sustainability eklentisi | 6224 |
| `Energy Consumption Per Unit` | Decimal |  | Birim başına enerji tüketimi; Sustainability eklentisi | 6225 |
| `Energy Consumption` | Decimal |  | Enerji tüketimi; Sustainability eklentisi | 6226 |
| `Source of Emission Data` | Enum |  | Emisyon verisinin kaynağı (0 boş, 1 Satıcı, 2 Hesaplama, 3 Diğer); Sustainability eklentisi | 6228 |
| `Emission Verified` | Boolean |  | Emisyon doğrulandı; Sustainability eklentisi | 6229 |
| `CBAM Compliance` | Boolean |  | Sınırda karbon düzenlemesine (CBAM) uygun; Sustainability eklentisi | 6230 |
| `Emission Cost per Unit` | Decimal |  | Birim başına emisyon maliyeti; Sustainability eklentisi | 6231 |
| `Total Emission Cost` | Decimal |  | Toplam emisyon maliyeti; Sustainability eklentisi | 6232 |
| `Fuel/Electricity` | Decimal |  | Yakıt/elektrik miktarı; Sustainability eklentisi | 6235 |
| `Distance` | Decimal |  | Uzaklık; Sustainability eklentisi | 6236 |
| `Custom Amount` | Decimal |  | Özel miktar; Sustainability eklentisi | 6237 |
| `Installation Multiplier` | Decimal |  | Kurulum çarpanı; Sustainability eklentisi | 6238 |
| `Time Factor` | Decimal |  | Süre katsayısı; Sustainability eklentisi | 6239 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Buy-from Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Document No.` | [`Return Shipment Header`](#return-shipment-header) | No. ile eşleşir |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Type = G/L Account iken |
| `No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Type = Item iken |
| `No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir; Type = Fixed Asset iken |
| `No.` | [`Item Charge`](08-stok.md#item-charge) | No. ile eşleşir; Type = Charge (Item) iken |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir; Type = Resource iken |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Posting Group` | [`Inventory Posting Group`](08-stok.md#inventory-posting-group) | Code ile eşleşir; Type = Item iken |
| `Posting Group` | [`FA Posting Group`](13-duran-varlik.md#fa-posting-group) | Code ile eşleşir; Type = Fixed Asset iken |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | No. ile eşleşir |
| `Pay-to Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Code ile eşleşir |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Code ile eşleşir |
| `Attached to Line No.` | [`Return Shipment Line`](#return-shipment-line) | Line No. ile eşleşir; Document No. = Document No. |
| `Entry Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Code ile eşleşir |
| `Area` | [`Area`](20-genel.md#area) | Code ile eşleşir |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Code ile eşleşir |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Code ile eşleşir |
| `Blanket Order No.` | [`Sales Header`](05-satis.md#sales-header) | No. ile eşleşir |
| `Blanket Order Line No.` | [`Sales Line`](05-satis.md#sales-line) | Line No. ile eşleşir; Document No. = Blanket Order No. |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Job Task No. ile eşleşir; Job No. = Job No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code; Item Filter = No.; Variant Filter = Variant Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Depreciation Book Code` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Code ile eşleşir |
| `Maintenance Code` | [`Maintenance`](13-duran-varlik.md#maintenance) | Code ile eşleşir |
| `Insurance No.` | [`Insurance`](13-duran-varlik.md#insurance) | No. ile eşleşir |
| `Budgeted FA No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir |
| `Duplicate in Depreciation Book` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Code ile eşleşir |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Item Category Code` | [`Item Category`](08-stok.md#item-category) | Code ile eşleşir; Type = Item iken |
| `Purchasing Code` | [`Purchasing`](08-stok.md#purchasing) | Code ile eşleşir |
| `Item Reference Unit of Measure` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Return Reason Code` | [`Return Reason`](20-genel.md#return-reason) | Code ile eşleşir |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | No. ile eşleşir |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Code ile eşleşir |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Code ile eşleşir; Category Code = Sust. Account Category |
| `Energy Source Code` | [`Sustainability Energy Source`](27-surdurulebilirlik.md#sustainability-energy-source) | No. ile eşleşir |

## Purchase Header Archive

Arşivlenen satınalma belgesi sürümlerinin başlıkları

> Tablo numarası 5109. SQL adı: Business Central'da `[ŞİRKET ADI$Purchase Header Archive$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Purchase Header Archive]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`; Withholding Tax `$c31ee575-3fc7-4388-98ee-d75aa2fc5f87`.

**Birincil anahtar:** `Document Type`, `No.`, `Doc. No. Occurrence`, `Version No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document Type` | Enum |  | Belge türü (0 Teklif, 1 Sipariş, 2 Fatura, 3 Alacak dekontu, 4 Çerçeve sipariş, 5 İade siparişi) | 1 |
| `Buy-from Vendor No.` | Code | 20 | Siparişin verildiği satıcı numarası | 2 |
| `No.` | Code | 20 | Numara | 3 |
| `Pay-to Vendor No.` | Code | 20 | Ödeme yapılacak satıcı numarası | 4 |
| `Pay-to Name` | Text | 100 | Ödeme yapılacak satıcı: ad | 5 |
| `Pay-to Name 2` | Text | 50 | Ödeme yapılacak satıcı: adın devamı | 6 |
| `Pay-to Address` | Text | 100 | Ödeme yapılacak satıcı: adres | 7 |
| `Pay-to Address 2` | Text | 50 | Ödeme yapılacak satıcı: adresin devamı | 8 |
| `Pay-to City` | Text | 30 | Ödeme yapılacak satıcı: il/ilçe | 9 |
| `Pay-to Contact` | Text | 100 | Ödeme yapılacak satıcı: ilgili kişi | 10 |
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
| `Expected Receipt Date` | Date |  | Beklenen teslim alma tarihi | 21 |
| `Posting Description` | Text | 100 | Kayıt açıklaması | 22 |
| `Payment Terms Code` | Code | 10 | Ödeme koşulu kodu | 23 |
| `Due Date` | Date |  | Vade tarihi | 24 |
| `Payment Discount %` | Decimal |  | Peşin ödeme iskontosu (%) | 25 |
| `Pmt. Discount Date` | Date |  | Peşin ödeme iskontosu tarihi | 26 |
| `Shipment Method Code` | Code | 10 | Teslim şekli kodu | 27 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 28 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 29 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 30 |
| `Vendor Posting Group` | Code | 20 | Satıcı muhasebe grubu | 31 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 32 |
| `Currency Factor` | Decimal |  | Kur çarpanı (döviz tutarı / yerel tutar) | 33 |
| `Prices Including VAT` | Boolean |  | Fiyatlar KDV dahil | 35 |
| `Invoice Disc. Code` | Code | 20 | Fatura iskontosu kodu | 37 |
| `Language Code` | Code | 10 | Dil kodu | 41 |
| `Format Region` | Text | 80 | Sayı ve tarih biçimi bölgesi | 42 |
| `Purchaser Code` | Code | 20 | Satınalma temsilcisi kodu | 43 |
| `Order Class` | Code | 10 | Sipariş sınıfı | 45 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Purch. Comment Line Archive | 46 |
| `No. Printed` | Integer |  | Yazdırılma sayısı | 47 |
| `On Hold` | Code | 3 | Beklemede işareti | 51 |
| `Applies-to Doc. Type` | Enum |  | Kapatılacak belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 52 |
| `Applies-to Doc. No.` | Code | 20 | Kapatılacak belge numarası | 53 |
| `Bal. Account No.` | Code | 20 | Karşı hesap numarası | 55 |
| `Receive` | Boolean |  | Teslim alınacak (kayıt seçeneği) | 57 |
| `Invoice` | Boolean |  | Faturalanacak (kayıt seçeneği) | 58 |
| `Amount` | Decimal |  | Tutar; FlowField, SQL'de yok, kaynağı Purchase Line Archive | 60 |
| `Amount Including VAT` | Decimal |  | KDV dahil tutar; FlowField, SQL'de yok, kaynağı Purchase Line Archive | 61 |
| `Receiving No.` | Code | 20 | Oluşacak mal girişi numarası | 62 |
| `Posting No.` | Code | 20 | Oluşacak kayıtlı belge numarası | 63 |
| `Last Receiving No.` | Code | 20 | Son mal girişi numarası | 64 |
| `Last Posting No.` | Code | 20 | Son kayıtlı belge numarası | 65 |
| `Vendor Order No.` | Code | 35 | Satıcının sipariş numarası | 66 |
| `Vendor Shipment No.` | Code | 35 | Satıcının sevkiyat (irsaliye) numarası | 67 |
| `Vendor Invoice No.` | Code | 35 | Satıcının fatura numarası | 68 |
| `Vendor Cr. Memo No.` | Code | 35 | Satıcının alacak dekontu numarası | 69 |
| `VAT Registration No.` | Text | 20 | Vergi kimlik numarası (KDV sicil no) | 70 |
| `Sell-to Customer No.` | Code | 20 | Siparişi veren müşteri numarası | 72 |
| `Reason Code` | Code | 10 | Neden kodu | 73 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 74 |
| `Transaction Type` | Code | 10 | İşlem türü (Intrastat) | 76 |
| `Transport Method` | Code | 10 | Taşıma yöntemi (Intrastat) | 77 |
| `VAT Country/Region Code` | Code | 10 | KDV ülke/bölge kodu | 78 |
| `Buy-from Vendor Name` | Text | 100 | Sipariş verilen satıcı: satıcı adı | 79 |
| `Buy-from Vendor Name 2` | Text | 50 | Sipariş verilen satıcı: satıcı adının devamı | 80 |
| `Buy-from Address` | Text | 100 | Sipariş verilen satıcı: adres | 81 |
| `Buy-from Address 2` | Text | 50 | Sipariş verilen satıcı: adresin devamı | 82 |
| `Buy-from City` | Text | 30 | Sipariş verilen satıcı: il/ilçe | 83 |
| `Buy-from Contact` | Text | 100 | Sipariş verilen satıcı: ilgili kişi | 84 |
| `Pay-to Post Code` | Code | 20 | Ödeme yapılacak satıcı: posta kodu | 85 |
| `Pay-to County` | Text | 30 | Ödeme yapılacak satıcı: bölge/eyalet | 86 |
| `Pay-to Country/Region Code` | Code | 10 | Ödeme yapılacak satıcı: ülke/bölge kodu | 87 |
| `Buy-from Post Code` | Code | 20 | Sipariş verilen satıcı: posta kodu | 88 |
| `Buy-from County` | Text | 30 | Sipariş verilen satıcı: bölge/eyalet | 89 |
| `Buy-from Country/Region Code` | Code | 10 | Sipariş verilen satıcı: ülke/bölge kodu | 90 |
| `Ship-to Post Code` | Code | 20 | Sevk adresi: posta kodu | 91 |
| `Ship-to County` | Text | 30 | Sevk adresi: bölge/eyalet | 92 |
| `Ship-to Country/Region Code` | Code | 10 | Sevk adresi: ülke/bölge kodu | 93 |
| `Bal. Account Type` | Enum |  | Karşı hesap türü (0 Ana hesap, 1 Banka hesabı) | 94 |
| `Order Address Code` | Code | 10 | Sipariş adresi kodu | 95 |
| `Entry Point` | Code | 10 | Giriş noktası | 97 |
| `Correction` | Boolean |  | Düzeltme kaydı (borç/alacak eksi tutarla) | 98 |
| `Document Date` | Date |  | Belge tarihi | 99 |
| `Area` | Code | 10 | Alan (Intrastat) | 101 |
| `Transaction Specification` | Code | 10 | İşlem ayrıntısı (Intrastat) | 102 |
| `Payment Method Code` | Code | 10 | Ödeme yöntemi kodu | 104 |
| `No. Series` | Code | 20 | Numara serisi | 107 |
| `Posting No. Series` | Code | 20 | Kayıt numara serisi | 108 |
| `Receiving No. Series` | Code | 20 | Mal girişi numara serisi | 109 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 114 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi | 115 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 116 |
| `Applies-to ID` | Code | 50 | Kapama işareti (aynı değeri taşıyan kayıtlar birlikte kapatılır) | 118 |
| `VAT Base Discount %` | Decimal |  | KDV matrahı iskontosu (%) | 119 |
| `Status` | Enum |  | Durum (0 Açık, 1 Serbest bırakıldı, 2 Onay bekliyor, 3 Ön ödeme bekliyor) | 120 |
| `Invoice Discount Calculation` | Option |  | Fatura iskontosu hesaplama türü (0 Yok, 1 Yüzde, 2 Tutar) | 121 |
| `Invoice Discount Value` | Decimal |  | Fatura iskontosu değeri | 122 |
| `Send IC Document` | Boolean |  | Şirketler arası belge gönder | 123 |
| `IC Status` | Enum |  | Şirketler arası durum (0 Yeni, 1 Bekliyor, 2 Gönderildi) | 124 |
| `Buy-from IC Partner Code` | Code | 20 | Sipariş verilen satıcı: şirketler arası ortak kodu | 125 |
| `Pay-to IC Partner Code` | Code | 20 | Ödeme yapılacak satıcı: şirketler arası ortak kodu | 126 |
| `IC Reference Document No.` | Code | 20 | Şirketler arası referans belge numarası | 127 |
| `IC Direction` | Enum |  | Şirketler arası yön (0 Giden, 1 Gelen) | 129 |
| `Prepayment No.` | Code | 20 | Ön ödeme faturası numarası | 130 |
| `Last Prepayment No.` | Code | 20 | Son ön ödeme faturası numarası | 131 |
| `Prepmt. Cr. Memo No.` | Code | 20 | Ön ödeme alacak dekontu numarası | 132 |
| `Last Prepmt. Cr. Memo No.` | Code | 20 | Son ön ödeme alacak dekontu numarası | 133 |
| `Prepayment %` | Decimal |  | Ön ödeme (avans) oranı (%) | 134 |
| `Prepayment No. Series` | Code | 20 | Ön ödeme numara serisi | 135 |
| `Compress Prepayment` | Boolean |  | Ön ödeme satırlarını birleştir | 136 |
| `Prepayment Due Date` | Date |  | Ön ödeme vade tarihi | 137 |
| `Prepmt. Cr. Memo No. Series` | Code | 20 | Ön ödeme alacak dekontu numara serisi | 138 |
| `Prepmt. Posting Description` | Text | 100 | Ön ödeme kayıt açıklaması | 139 |
| `Prepmt. Pmt. Discount Date` | Date |  | Ön ödeme peşin iskontosu tarihi | 142 |
| `Prepmt. Payment Terms Code` | Code | 10 | Ön ödemenin ödeme koşulu kodu | 143 |
| `Prepmt. Payment Discount %` | Decimal |  | Ön ödeme peşin iskontosu (%) | 144 |
| `No. of Archived Versions` | Integer |  | Arşivlenen sürüm sayısı; FlowField, SQL'de yok, kaynağı Purchase Header Archive | 145 |
| `Spend Request No.` | Code | 20 | Harcama talebi numarası | 146 |
| `Spend Request Close` | Boolean |  | Harcama talebini kapat | 147 |
| `Purchase Quote No.` | Code | 20 | Satınalma teklifi numarası | 151 |
| `Incoming Document Entry No.` | Integer |  | Gelen belge kayıt numarası | 165 |
| `VAT Reporting Date` | Date |  | KDV raporlama tarihi | 179 |
| `Ship-to Phone No.` | Text | 30 | Sevk adresi: telefon | 210 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Source Doc. Exists` | Boolean |  | Kaynak belge duruyor; FlowField, SQL'de yok, kaynağı Purchase Header | 3998 |
| `Last Archived Date` | DateTime |  | Son arşivleme tarihi; FlowField, SQL'de yok, kaynağı Purchase Header Archive | 3999 |
| `Interaction Exist` | Boolean |  | Etkileşim kaydı var | 5043 |
| `Time Archived` | Time |  | Arşivleme saati | 5044 |
| `Date Archived` | Date |  | Arşivleme tarihi | 5045 |
| `Archived By` | Code | 50 | Arşivleyen kullanıcı | 5046 |
| `Version No.` | Integer |  | Sürüm numarası | 5047 |
| `Doc. No. Occurrence` | Integer |  | Belge numarasının kaçıncı kullanımı | 5048 |
| `Campaign No.` | Code | 20 | Kampanya numarası | 5050 |
| `Buy-from Contact No.` | Code | 20 | Sipariş verilen satıcı: ilgili kişi numarası | 5052 |
| `Pay-to Contact No.` | Code | 20 | Ödeme yapılacak satıcı: ilgili kişi numarası | 5053 |
| `Responsibility Center` | Code | 10 | Sorumluluk merkezi | 5700 |
| `Completely Received` | Boolean |  | Tamamı teslim alındı; FlowField, SQL'de yok, kaynağı Purchase Line Archive | 5752 |
| `Posting from Whse. Ref.` | Integer |  | Kayıt depodan yapılıyor | 5753 |
| `Location Filter` | Code | 10 | Lokasyon süzgeci; FlowFilter, SQL'de yok | 5754 |
| `Requested Receipt Date` | Date |  | İstenen teslim alma tarihi | 5790 |
| `Promised Receipt Date` | Date |  | Söz verilen teslim alma tarihi | 5791 |
| `Lead Time Calculation` | DateFormula |  | Tedarik süresi formülü | 5792 |
| `Inbound Whse. Handling Time` | DateFormula |  | Depo giriş hazırlık süresi | 5793 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 5796 |
| `Vendor Authorization No.` | Code | 35 | Satıcının iade onay numarası | 5800 |
| `Return Shipment No.` | Code | 20 | İade sevkiyatı numarası | 5801 |
| `Return Shipment No. Series` | Code | 20 | İade sevkiyatı numara serisi | 5802 |
| `Ship` | Boolean |  | Sevk edilecek (kayıt seçeneği) | 5803 |
| `Last Return Shipment No.` | Code | 20 | Son iade sevkiyatı numarası | 5804 |
| `Price Calculation Method` | Enum |  | Fiyat hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7000 |
| `Assigned User ID` | Code | 50 | Atanan kullanıcı | 9000 |
| `Subc. Location Code` | Code | 10 | Fasoncu lokasyonu kodu; Subcontracting eklentisi | 20520 |
| `Subc. Order` | Boolean |  | Fason siparişi mi; FlowField, SQL'de yok, kaynağı Purchase Line; Subcontracting eklentisi | 20521 |
| `Wthldg. Tax Bus. Post. Group` | Code | 20 | Stopaj iş muhasebe grubu; Withholding Tax eklentisi | 6784 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Buy-from Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Pay-to Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Pay-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir |
| `Ship-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Code ile eşleşir |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Code ile eşleşir |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Vendor Posting Group` | [`Vendor Posting Group`](03-satici.md#vendor-posting-group) | Code ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |
| `Purchaser Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Code ile eşleşir |
| `Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Bal. Account Type = G/L Account iken |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Bal. Account Type = Bank Account iken |
| `Last Receiving No.` | [`Purch. Rcpt. Header`](#purch-rcpt-header) | No. ile eşleşir |
| `Last Posting No.` | [`Purch. Inv. Header`](#purch-inv-header) | No. ile eşleşir |
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Code ile eşleşir |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Code ile eşleşir |
| `VAT Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Buy-from City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir |
| `Pay-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir |
| `Pay-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Buy-from Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir |
| `Buy-from Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Ship-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Order Address Code` | [`Order Address`](03-satici.md#order-address) | Code ile eşleşir; Vendor No. = Buy-from Vendor No. |
| `Entry Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Code ile eşleşir |
| `Area` | [`Area`](20-genel.md#area) | Code ile eşleşir |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Code ile eşleşir |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Receiving No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `Buy-from IC Partner Code` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Code ile eşleşir |
| `Pay-to IC Partner Code` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Code ile eşleşir |
| `Last Prepayment No.` | [`Sales Invoice Header`](05-satis.md#sales-invoice-header) | No. ile eşleşir |
| `Last Prepmt. Cr. Memo No.` | [`Sales Invoice Header`](05-satis.md#sales-invoice-header) | No. ile eşleşir |
| `Prepayment No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Prepmt. Cr. Memo No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Prepmt. Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Code ile eşleşir |
| `Spend Request No.` | [`Spend Request`](01-finans.md#spend-request) | No. ile eşleşir |
| `Purchase Quote No.` | [`Purchase Header`](#purchase-header) | No. ile eşleşir; No. = Purchase Quote No. |
| `Incoming Document Entry No.` | [`Incoming Document`](21-sistem.md#incoming-document) | Entry No. ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Archived By` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Campaign No.` | [`Campaign`](16-crm.md#campaign) | No. ile eşleşir |
| `Buy-from Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Pay-to Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Return Shipment No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Last Return Shipment No.` | [`Return Shipment Header`](#return-shipment-header) | No. ile eşleşir |
| `Assigned User ID` | [`User Setup`](21-sistem.md#user-setup) | User ID ile eşleşir |
| `Subc. Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Wthldg. Tax Bus. Post. Group` | [`Wthldg. Tax Bus. Post. Group`](29-diger-eklentiler.md#wthldg-tax-bus-post-group) | Code ile eşleşir |

## Purchase Line Archive

Arşivlenen satınalma belgesi sürümlerinin satırları

> Tablo numarası 5110. SQL adı: Business Central'da `[ŞİRKET ADI$Purchase Line Archive$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Purchase Line Archive]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`.

**Birincil anahtar:** `Document Type`, `Document No.`, `Doc. No. Occurrence`, `Version No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document Type` | Enum |  | Belge türü (0 Teklif, 1 Sipariş, 2 Fatura, 3 Alacak dekontu, 4 Çerçeve sipariş, 5 İade siparişi) | 1 |
| `Buy-from Vendor No.` | Code | 20 | Siparişin verildiği satıcı numarası | 2 |
| `Document No.` | Code | 20 | Belge numarası | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Type` | Enum |  | Tür (0 boş, 1 Ana hesap, 2 Stok, 3 Kaynak, 4 Duran varlık, 5 Ek maliyet, 10 Dağıtım hesabı) | 5 |
| `No.` | Code | 20 | Numara | 6 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 7 |
| `Posting Group` | Code | 20 | Muhasebe grubu | 8 |
| `Expected Receipt Date` | Date |  | Beklenen teslim alma tarihi | 10 |
| `Description` | Text | 100 | Açıklama | 11 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 12 |
| `Unit of Measure` | Text | 50 | Ölçü birimi | 13 |
| `Quantity` | Decimal |  | Miktar | 15 |
| `Outstanding Quantity` | Decimal |  | Açık (bekleyen) miktar | 16 |
| `Qty. to Invoice` | Decimal |  | Faturalanacak miktar | 17 |
| `Qty. to Receive` | Decimal |  | Teslim alınacak miktar | 18 |
| `Direct Unit Cost` | Decimal |  | Doğrudan birim maliyet (alış fiyatı) | 22 |
| `Unit Cost (LCY)` | Decimal |  | Birim maliyet, yerel para biriminde | 23 |
| `VAT %` | Decimal |  | KDV oranı (%) | 25 |
| `Quantity Disc. %` | Decimal |  | Miktar iskontosu (%) | 26 |
| `Line Discount %` | Decimal |  | Satır iskontosu (%) | 27 |
| `Line Discount Amount` | Decimal |  | Satır iskontosu tutarı | 28 |
| `Amount` | Decimal |  | Tutar | 29 |
| `Amount Including VAT` | Decimal |  | KDV dahil tutar | 30 |
| `Unit Price (LCY)` | Decimal |  | Birim satış fiyatı, yerel para biriminde | 31 |
| `Allow Invoice Disc.` | Boolean |  | Fatura iskontosuna izin ver | 32 |
| `Gross Weight` | Decimal |  | Brüt ağırlık | 34 |
| `Net Weight` | Decimal |  | Net ağırlık | 35 |
| `Units per Parcel` | Decimal |  | Koli başına birim | 36 |
| `Unit Volume` | Decimal |  | Birim hacim | 37 |
| `Appl.-to Item Entry` | Integer |  | Kapatılacak stok hareketi numarası | 38 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 40 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 41 |
| `Job No.` | Code | 20 | Proje numarası | 45 |
| `Indirect Cost %` | Decimal |  | Dolaylı maliyet (%) | 54 |
| `Outstanding Amount` | Decimal |  | Açık (bekleyen) tutar | 57 |
| `Qty. Rcd. Not Invoiced` | Decimal |  | Alınıp faturalanmayan miktar | 58 |
| `Amt. Rcd. Not Invoiced` | Decimal |  | Alınıp faturalanmayan tutar | 59 |
| `Quantity Received` | Decimal |  | Teslim alınan miktar | 60 |
| `Quantity Invoiced` | Decimal |  | Faturalanan miktar | 61 |
| `Receipt No.` | Code | 20 | Mal girişi numarası | 63 |
| `Receipt Line No.` | Integer |  | Mal girişi satır numarası | 64 |
| `Profit %` | Decimal |  | Kâr oranı (%) | 67 |
| `Pay-to Vendor No.` | Code | 20 | Ödeme yapılacak satıcı numarası | 68 |
| `Inv. Discount Amount` | Decimal |  | Fatura iskontosu tutarı | 69 |
| `Vendor Item No.` | Text | 50 | Satıcının ürün numarası | 70 |
| `Sales Order No.` | Code | 20 | Satış siparişi numarası | 71 |
| `Sales Order Line No.` | Integer |  | Satış siparişi satır numarası | 72 |
| `Drop Shipment` | Boolean |  | Doğrudan sevkiyat (satıcıdan müşteriye) | 73 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 74 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 75 |
| `VAT Calculation Type` | Enum |  | KDV hesaplama türü (0 Normal KDV, 1 Sorumlu sıfatıyla KDV, 2 Tamamı KDV, 3 Satış vergisi, 4 KDV'ye tabi değil) | 77 |
| `Transaction Type` | Code | 10 | İşlem türü (Intrastat) | 78 |
| `Transport Method` | Code | 10 | Taşıma yöntemi (Intrastat) | 79 |
| `Attached to Line No.` | Integer |  | Bağlı olduğu satır numarası | 80 |
| `Entry Point` | Code | 10 | Giriş noktası | 81 |
| `Area` | Code | 10 | Alan (Intrastat) | 82 |
| `Transaction Specification` | Code | 10 | İşlem ayrıntısı (Intrastat) | 83 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 85 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi | 86 |
| `Tax Group Code` | Code | 20 | Satış vergisi grubu kodu | 87 |
| `Use Tax` | Boolean |  | Kullanım vergisi | 88 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 89 |
| `VAT Prod. Posting Group` | Code | 20 | KDV ürün muhasebe grubu | 90 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 91 |
| `Outstanding Amount (LCY)` | Decimal |  | Açık (bekleyen) tutar, yerel para biriminde | 92 |
| `Amt. Rcd. Not Invoiced (LCY)` | Decimal |  | Alınıp faturalanmayan tutar, yerel para biriminde | 93 |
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
| `Job Line Type` | Enum |  | Proje satır türü (0 boş, 1 Bütçe, 2 Faturalanabilir, 3 Bütçe ve faturalanabilir) | 1002 |
| `Job Unit Price` | Decimal |  | Proje birim fiyatı | 1003 |
| `Job Total Price` | Decimal |  | Proje toplam fiyatı | 1004 |
| `Job Line Amount` | Decimal |  | Proje satır tutarı | 1005 |
| `Job Line Discount Amount` | Decimal |  | Proje satır iskontosu tutarı | 1006 |
| `Job Line Discount %` | Decimal |  | Proje satır iskontosu (%) | 1007 |
| `Job Unit Price (LCY)` | Decimal |  | Proje birim fiyatı, yerel para biriminde | 1008 |
| `Job Total Price (LCY)` | Decimal |  | Proje toplam fiyatı, yerel para biriminde | 1009 |
| `Job Line Amount (LCY)` | Decimal |  | Proje satır tutarı, yerel para biriminde | 1010 |
| `Job Line Disc. Amount (LCY)` | Decimal |  | Proje satır iskontosu tutarı, yerel para biriminde | 1011 |
| `Job Currency Factor` | Decimal |  | Proje kur çarpanı | 1012 |
| `Job Currency Code` | Code | 20 | Proje para birimi kodu | 1013 |
| `Job Planning Line No.` | Integer |  | Proje planlama satırı numarası | 1019 |
| `Job Remaining Qty.` | Decimal |  | Projede kalan miktar | 1030 |
| `Job Remaining Qty. (Base)` | Decimal |  | Projede kalan miktar (temel birimde) | 1031 |
| `Deferral Code` | Code | 10 | Erteleme şablonu kodu | 1700 |
| `Returns Deferral Start Date` | Date |  | İadede erteleme başlangıç tarihi | 1702 |
| `Version No.` | Integer |  | Sürüm numarası | 5047 |
| `Doc. No. Occurrence` | Integer |  | Belge numarasının kaçıncı kullanımı | 5048 |
| `Variant Code` | Code | 10 | Varyant kodu | 5402 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 5403 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 5404 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 5407 |
| `Quantity (Base)` | Decimal |  | Miktar (temel birimde) | 5415 |
| `Outstanding Qty. (Base)` | Decimal |  | Açık (bekleyen) miktar (temel birimde) | 5416 |
| `Qty. to Invoice (Base)` | Decimal |  | Faturalanacak miktar (temel birimde) | 5417 |
| `Qty. to Receive (Base)` | Decimal |  | Teslim alınacak miktar (temel birimde) | 5418 |
| `Qty. Rcd. Not Invoiced (Base)` | Decimal |  | Alınıp faturalanmayan miktar (temel birimde) | 5458 |
| `Qty. Received (Base)` | Decimal |  | Teslim alınan miktar (temel birimde) | 5460 |
| `Qty. Invoiced (Base)` | Decimal |  | Faturalanan miktar (temel birimde) | 5461 |
| `FA Posting Date` | Date |  | Duran varlık kayıt tarihi | 5600 |
| `FA Posting Type` | Enum |  | Duran varlık kayıt türü (0 boş, 1 Edinme maliyeti, 2 Bakım, 4 Değer artışı) | 5601 |
| `Depreciation Book Code` | Code | 10 | Amortisman defteri kodu | 5602 |
| `Salvage Value` | Decimal |  | Hurda değeri | 5603 |
| `Depr. until FA Posting Date` | Boolean |  | Kayıt tarihine kadar amortisman ayır | 5605 |
| `Depr. Acquisition Cost` | Boolean |  | Edinme maliyetine amortisman ayır | 5606 |
| `Maintenance Code` | Code | 10 | Bakım kodu | 5609 |
| `Insurance No.` | Code | 20 | Sigorta poliçesi numarası | 5610 |
| `Budgeted FA No.` | Code | 20 | Bütçelenen duran varlık numarası | 5611 |
| `Duplicate in Depreciation Book` | Code | 10 | Kopyalanacak amortisman defteri | 5612 |
| `Use Duplication List` | Boolean |  | Kopyalama listesini kullan | 5613 |
| `Responsibility Center` | Code | 10 | Sorumluluk merkezi | 5700 |
| `Item Category Code` | Code | 20 | Stok kategorisi kodu | 5709 |
| `Nonstock` | Boolean |  | Katalog ürünü | 5710 |
| `Purchasing Code` | Code | 10 | Satınalma kodu | 5711 |
| `Special Order` | Boolean |  | Özel sipariş | 5713 |
| `Special Order Sales No.` | Code | 20 | Özel siparişin satış numarası | 5714 |
| `Special Order Sales Line No.` | Integer |  | Özel siparişin satış satır numarası | 5715 |
| `Item Reference No.` | Code | 50 | Ürün referans numarası | 5725 |
| `Item Reference Unit of Measure` | Code | 10 | Ürün referansının ölçü birimi | 5726 |
| `Item Reference Type` | Enum |  | Ürün referansı türü (0 boş, 1 Müşteri, 2 Satıcı, 3 Barkod) | 5727 |
| `Item Reference Type No.` | Code | 30 | Ürün referansı türünün numarası | 5728 |
| `Completely Received` | Boolean |  | Tamamı teslim alındı | 5752 |
| `Requested Receipt Date` | Date |  | İstenen teslim alma tarihi | 5790 |
| `Promised Receipt Date` | Date |  | Söz verilen teslim alma tarihi | 5791 |
| `Lead Time Calculation` | DateFormula |  | Tedarik süresi formülü | 5792 |
| `Inbound Whse. Handling Time` | DateFormula |  | Depo giriş hazırlık süresi | 5793 |
| `Planned Receipt Date` | Date |  | Planlanan teslim alma tarihi | 5794 |
| `Order Date` | Date |  | Sipariş tarihi | 5795 |
| `Allow Item Charge Assignment` | Boolean |  | Ek maliyet atamasına izin ver | 5800 |
| `Return Qty. to Ship` | Decimal |  | Sevk edilecek iade miktarı | 5803 |
| `Return Qty. to Ship (Base)` | Decimal |  | Sevk edilecek iade miktarı (temel birimde) | 5804 |
| `Return Qty. Shipped Not Invd.` | Decimal |  | Sevk edilip faturalanmayan iade miktarı | 5805 |
| `Ret. Qty. Shpd Not Invd.(Base)` | Decimal |  | Sevk edilip faturalanmayan iade miktarı (temel birimde) | 5806 |
| `Return Shpd. Not Invd.` | Decimal |  | Sevk edilip faturalanmayan iade tutarı | 5807 |
| `Return Shpd. Not Invd. (LCY)` | Decimal |  | Sevk edilip faturalanmayan iade tutarı, yerel para biriminde | 5808 |
| `Return Qty. Shipped` | Decimal |  | Sevk edilen iade miktarı | 5809 |
| `Return Qty. Shipped (Base)` | Decimal |  | Sevk edilen iade miktarı (temel birimde) | 5810 |
| `Non-Deductible VAT %` | Decimal |  | İndirilemeyen KDV oranı (%) | 6200 |
| `Non-Deductible VAT Base` | Decimal |  | İndirilemeyen KDV matrahı | 6201 |
| `Non-Deductible VAT Amount` | Decimal |  | İndirilemeyen KDV tutarı | 6202 |
| `Non-Deductible VAT Diff.` | Decimal |  | İndirilemeyen KDV farkı | 6203 |
| `Return Shipment No.` | Code | 20 | İade sevkiyatı numarası | 6600 |
| `Return Shipment Line No.` | Integer |  | İade sevkiyatı satır numarası | 6601 |
| `Return Reason Code` | Code | 10 | İade nedeni kodu | 6608 |
| `Price Calculation Method` | Enum |  | Fiyat hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7000 |
| `No. of Fixed Asset Cards` | Integer |  | Oluşturulacak duran varlık kartı sayısı | 12100 |
| `Overhead Rate` | Decimal |  | Genel gider oranı | 99000755 |
| `MPS Order` | Boolean |  | Ana üretim planı siparişi | 99000756 |
| `Planning Flexibility` | Enum |  | Planlama esnekliği (0 Sınırsız, 1 Yok) | 99000757 |
| `Safety Lead Time` | DateFormula |  | Güvenlik süresi | 99000758 |
| `Spend Request No.` | Code | 20 | Harcama talebi numarası | 147 |
| `Spend Request Close` | Boolean |  | Harcama talebini kapat | 148 |
| `Prod. Order No.` | Code | 20 | Üretim emri numarası | 5401 |
| `Routing No.` | Code | 20 | Rota numarası | 99000750 |
| `Operation No.` | Code | 10 | Operasyon numarası | 99000751 |
| `Work Center No.` | Code | 20 | İş merkezi numarası | 99000752 |
| `Finished` | Boolean |  | Bitti | 99000753 |
| `Prod. Order Line No.` | Integer |  | Üretim emri satır numarası | 99000754 |
| `Routing Reference No.` | Integer |  | Rota referans numarası | 99000759 |
| `Subc. Prod. Order No.` | Code | 20 | Üretim emri numarası (fason); Subcontracting eklentisi | 20543 |
| `Subc. Prod. Order Line No.` | Integer |  | Üretim emri satır numarası (fason); Subcontracting eklentisi | 20544 |
| `Subc. Routing No.` | Code | 20 | Rota numarası (fason); Subcontracting eklentisi | 20545 |
| `Subc. Rtng Reference No.` | Integer |  | Rota referans numarası (fason); Subcontracting eklentisi | 20546 |
| `Subc. Operation No.` | Code | 10 | Fason operasyon numarası; Subcontracting eklentisi | 20547 |
| `Subc. Work Center No.` | Code | 20 | Fason iş merkezi numarası; Subcontracting eklentisi | 20548 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Buy-from Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Document No.` | [`Purchase Header Archive`](#purchase-header-archive) | No. ile eşleşir; Document Type = Document Type; Version No. = Version No. |
| `No.` | [`Standard Text`](20-genel.md#standard-text) | Code ile eşleşir; Type = boş iken |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Type = G/L Account iken |
| `No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Type = Item iken |
| `No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir; Type = Fixed Asset iken |
| `No.` | [`Item Charge`](08-stok.md#item-charge) | No. ile eşleşir; Type = Charge (Item) iken |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Posting Group` | [`Inventory Posting Group`](08-stok.md#inventory-posting-group) | Code ile eşleşir; Type = Item iken |
| `Posting Group` | [`FA Posting Group`](13-duran-varlik.md#fa-posting-group) | Code ile eşleşir; Type = Fixed Asset iken |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | No. ile eşleşir |
| `Pay-to Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Sales Order No.` | [`Sales Header`](05-satis.md#sales-header) | No. ile eşleşir; Drop Shipment = true iken |
| `Sales Order Line No.` | [`Sales Line`](05-satis.md#sales-line) | Line No. ile eşleşir; Document No. = Sales Order No.; Drop Shipment = true iken |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Code ile eşleşir |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Code ile eşleşir |
| `Attached to Line No.` | [`Purchase Line Archive`](#purchase-line-archive) | Line No. ile eşleşir; Document Type = Document Type; Document No. = Document No.; Doc. No. Occurrence = Doc. No. Occurrence; Version No. = Version No. |
| `Entry Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Code ile eşleşir |
| `Area` | [`Area`](20-genel.md#area) | Code ile eşleşir |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Code ile eşleşir |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Code ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Blanket Order No.` | [`Purchase Header`](#purchase-header) | No. ile eşleşir |
| `Blanket Order Line No.` | [`Purchase Line`](#purchase-line) | Line No. ile eşleşir; Document No. = Blanket Order No. |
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
| `Maintenance Code` | [`Maintenance`](13-duran-varlik.md#maintenance) | Code ile eşleşir |
| `Insurance No.` | [`Insurance`](13-duran-varlik.md#insurance) | No. ile eşleşir |
| `Budgeted FA No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir |
| `Duplicate in Depreciation Book` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Code ile eşleşir |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Item Category Code` | [`Item Category`](08-stok.md#item-category) | Code ile eşleşir |
| `Purchasing Code` | [`Purchasing`](08-stok.md#purchasing) | Code ile eşleşir |
| `Special Order Sales No.` | [`Sales Header`](05-satis.md#sales-header) | No. ile eşleşir; Special Order = true iken |
| `Special Order Sales Line No.` | [`Sales Line`](05-satis.md#sales-line) | Line No. ile eşleşir; Document No. = Special Order Sales No.; Special Order = true iken |
| `Item Reference Unit of Measure` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Return Reason Code` | [`Return Reason`](20-genel.md#return-reason) | Code ile eşleşir |
| `Spend Request No.` | [`Spend Request`](01-finans.md#spend-request) | No. ile eşleşir |
| `Prod. Order No.` | [`Production Order`](10-uretim.md#production-order) | No. ile eşleşir |
| `Routing No.` | [`Routing Header`](10-uretim.md#routing-header) | No. ile eşleşir |
| `Operation No.` | [`Prod. Order Routing Line`](10-uretim.md#prod-order-routing-line) | Operation No. ile eşleşir; Prod. Order No. = Prod. Order No.; Routing No. = Routing No. |
| `Work Center No.` | [`Work Center`](10-uretim.md#work-center) | No. ile eşleşir |
| `Prod. Order Line No.` | [`Prod. Order Line`](10-uretim.md#prod-order-line) | Line No. ile eşleşir; Prod. Order No. = Prod. Order No. |
| `Subc. Prod. Order No.` | [`Production Order`](10-uretim.md#production-order) | No. ile eşleşir |
| `Subc. Prod. Order Line No.` | [`Prod. Order Line`](10-uretim.md#prod-order-line) | Line No. ile eşleşir; Prod. Order No. = Subc. Prod. Order No. |
| `Subc. Routing No.` | [`Routing Header`](10-uretim.md#routing-header) | No. ile eşleşir |
| `Subc. Operation No.` | [`Prod. Order Routing Line`](10-uretim.md#prod-order-routing-line) | Operation No. ile eşleşir; Prod. Order No. = Prod. Order No.; Routing No. = Subc. Routing No.; Routing Reference No. = Subc. Rtng Reference No. |
| `Subc. Work Center No.` | [`Work Center`](10-uretim.md#work-center) | No. ile eşleşir |

## Purch. Comment Line

Satınalma belgelerinin yorumları

> Tablo numarası 43. SQL adı: Business Central'da `[ŞİRKET ADI$Purch_ Comment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Purch_ Comment Line]`.

**Birincil anahtar:** `Document Type`, `No.`, `Document Line No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document Type` | Enum |  | Belge türü (0 Teklif, 1 Sipariş, 2 Fatura, 3 Alacak dekontu, 4 Çerçeve sipariş, 5 İade siparişi, 6 Mal girişi, 7 Kaydedilmiş fatura, 8 Kaydedilmiş alacak dekontu, 9 Kaydedilmiş iade sevkiyatı) | 1 |
| `No.` | Code | 20 | Numara | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Date` | Date |  | Tarih | 4 |
| `Code` | Code | 10 | Kod | 5 |
| `Comment` | Text | 80 | Yorum | 6 |
| `Document Line No.` | Integer |  | Belge satır numarası | 7 |

## Item Charge Assignment (Purch)

Satınalmada ek maliyetlerin (navlun, gümrük) satırlara dağıtımı

> Tablo numarası 5805. SQL adı: Business Central'da `[ŞİRKET ADI$Item Charge Assignment (Purch)$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Item Charge Assignment (Purch)]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`.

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
| `Applies-to Doc. Type` | Enum |  | Kapatılacak belge türü (0 Teklif, 1 Sipariş, 2 Fatura, 3 Alacak dekontu, 4 Çerçeve sipariş, 5 İade siparişi, 6 Mal girişi, 7 Transfer girişi, 8 İade sevkiyatı, 9 Satış sevkiyatı, 10 İade girişi) | 12 |
| `Applies-to Doc. No.` | Code | 20 | Kapatılacak belge numarası | 13 |
| `Applies-to Doc. Line No.` | Integer |  | Atanan belgenin satır numarası | 14 |
| `Applies-to Doc. Line Amount` | Decimal |  | Atanan belge satırının tutarı | 15 |
| `Qty. to Handle` | Decimal |  | İşlenecek miktar | 16 |
| `Amount to Handle` | Decimal |  | İşlenecek tutar | 17 |
| `CO2e per Unit` | Decimal |  | Birim başına CO2 eşdeğeri; Sustainability eklentisi | 6210 |
| `CO2e to Assign` | Decimal |  | Atanacak CO2 eşdeğeri; Sustainability eklentisi | 6211 |
| `CO2e to Handle` | Decimal |  | İşlenecek CO2 eşdeğeri; Sustainability eklentisi | 6212 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Document No.` | [`Purchase Header`](#purchase-header) | No. ile eşleşir; Document Type = Document Type |
| `Document Line No.` | [`Purchase Line`](#purchase-line) | Line No. ile eşleşir; Document Type = Document Type; Document No. = Document No. |
| `Item Charge No.` | [`Item Charge`](08-stok.md#item-charge) | No. ile eşleşir |
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Applies-to Doc. No.` | [`Purchase Header`](#purchase-header) | No. ile eşleşir; Applies-to Doc. Type = Order iken |
| `Applies-to Doc. No.` | [`Purch. Rcpt. Header`](#purch-rcpt-header) | No. ile eşleşir; Applies-to Doc. Type = Receipt iken |
| `Applies-to Doc. No.` | [`Return Shipment Header`](#return-shipment-header) | No. ile eşleşir; Applies-to Doc. Type = Return Shipment iken |
| `Applies-to Doc. Line No.` | [`Purchase Line`](#purchase-line) | Line No. ile eşleşir; Document No. = Applies-to Doc. No.; Applies-to Doc. Type = Order iken |
| `Applies-to Doc. Line No.` | [`Purch. Rcpt. Line`](#purch-rcpt-line) | Line No. ile eşleşir; Document No. = Applies-to Doc. No.; Applies-to Doc. Type = Receipt iken |
| `Applies-to Doc. Line No.` | [`Return Shipment Line`](#return-shipment-line) | Line No. ile eşleşir; Document No. = Applies-to Doc. No.; Applies-to Doc. Type = Return Shipment iken |

## Over-Receipt Code

Siparişten fazla teslim alma kuralları

> Tablo numarası 8510. SQL adı: Business Central'da `[ŞİRKET ADI$Over-Receipt Code$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Over-Receipt Code]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Default` | Boolean |  | Varsayılan | 3 |
| `Over-Receipt Tolerance %` | Decimal |  | Fazla teslim alma toleransı (%) | 4 |
| `Required Approval` | Boolean |  | Onay gerekli | 5 |

## Standard Purchase Code

Tekrar kullanılan satınalma satırı kümeleri

> Tablo numarası 173. SQL adı: Business Central'da `[ŞİRKET ADI$Standard Purchase Code$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Standard Purchase Code]`.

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

## Standard Purchase Line

Tekrar kullanılan satınalma satırları

> Tablo numarası 174. SQL adı: Business Central'da `[ŞİRKET ADI$Standard Purchase Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Standard Purchase Line]`.

**Birincil anahtar:** `Standard Purchase Code`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Standard Purchase Code` | Code | 10 | Standart satınalma kodu | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Type` | Enum |  | Tür (0 boş, 1 Ana hesap, 2 Stok, 3 Kaynak, 4 Duran varlık, 5 Ek maliyet, 10 Dağıtım hesabı) | 3 |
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
| `Standard Purchase Code` | [`Standard Purchase Code`](#standard-purchase-code) | Code ile eşleşir |
| `No.` | [`Standard Text`](20-genel.md#standard-text) | Code ile eşleşir; Type = boş iken |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Type = G/L Account iken |
| `No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Type = Item iken |
| `No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir; Type = Fixed Asset iken |
| `No.` | [`Item Charge`](08-stok.md#item-charge) | No. ile eşleşir; Type = Charge (Item) iken |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir; Type = Resource iken |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Unit of Measure Code` | [`Resource Unit of Measure`](12-proje-kaynak.md#resource-unit-of-measure) | Code ile eşleşir; Resource No. = No.; Type = Resource iken |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |

## Standard Vendor Purchase Code

Satıcılara bağlanan standart satınalma kümeleri

> Tablo numarası 175. SQL adı: Business Central'da `[ŞİRKET ADI$Standard Vendor Purchase Code$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Standard Vendor Purchase Code]`.

**Birincil anahtar:** `Vendor No.`, `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Vendor No.` | Code | 20 | Satıcı numarası | 1 |
| `Code` | Code | 10 | Kod | 2 |
| `Description` | Text | 100 | Açıklama | 3 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 13 |
| `Insert Rec. Lines On Quotes` | Option |  | Teklife yinelenen satır ekleme (0 Elle, 1 Otomatik, 2 Her zaman sor) | 15 |
| `Insert Rec. Lines On Orders` | Option |  | Siparişe yinelenen satır ekleme (0 Elle, 1 Otomatik, 2 Her zaman sor) | 16 |
| `Insert Rec. Lines On Invoices` | Option |  | Faturaya yinelenen satır ekleme (0 Elle, 1 Otomatik, 2 Her zaman sor) | 17 |
| `Insert Rec. Lines On Cr. Memos` | Option |  | Alacak dekontuna yinelenen satır ekleme (0 Elle, 1 Otomatik, 2 Her zaman sor) | 18 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Code` | [`Standard Purchase Code`](#standard-purchase-code) | Code ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |

## Purchase Prepayment %

Satınalmada ön ödeme oranları

> Tablo numarası 460. SQL adı: Business Central'da `[ŞİRKET ADI$Purchase Prepayment _$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Purchase Prepayment _]`.

**Birincil anahtar:** `Item No.`, `Vendor No.`, `Starting Date`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Item No.` | Code | 20 | Stok numarası | 1 |
| `Vendor No.` | Code | 20 | Satıcı numarası | 2 |
| `Starting Date` | Date |  | Başlangıç tarihi | 3 |
| `Ending Date` | Date |  | Bitiş tarihi | 4 |
| `Prepayment %` | Decimal |  | Ön ödeme (avans) oranı (%) | 5 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |

## Purchases & Payables Setup

Satınalma ve borç kurulumu (tek satır)

> Tablo numarası 312. SQL adı: Business Central'da `[ŞİRKET ADI$Purchases & Payables Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Purchases & Payables Setup]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Withholding Tax `$c31ee575-3fc7-4388-98ee-d75aa2fc5f87`.

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Code | 10 | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `Discount Posting` | Option |  | İskonto kaydı kuralı (0 İskonto yok, 1 Fatura iskontoları, 2 Satır iskontoları, 3 Bütün iskontolar) | 2 |
| `Receipt on Invoice` | Boolean |  | Faturayla mal girişi yap | 6 |
| `Invoice Rounding` | Boolean |  | Fatura yuvarlama | 7 |
| `Ext. Doc. No. Mandatory` | Boolean |  | Dış belge numarası zorunlu | 8 |
| `Vendor Nos.` | Code | 20 | Satıcı numara serisi | 9 |
| `Quote Nos.` | Code | 20 | Teklif numara serisi | 10 |
| `Order Nos.` | Code | 20 | Sipariş numara serisi | 11 |
| `Invoice Nos.` | Code | 20 | Fatura numara serisi | 12 |
| `Posted Invoice Nos.` | Code | 20 | Kaydedilmiş fatura numara serisi | 13 |
| `Credit Memo Nos.` | Code | 20 | Alacak dekontu numara serisi | 14 |
| `Posted Credit Memo Nos.` | Code | 20 | Kaydedilmiş alacak dekontu numara serisi | 15 |
| `Posted Receipt Nos.` | Code | 20 | Kaydedilmiş mal girişi numara serisi | 16 |
| `Posted Self-Billing Inv. Nos.` | Code | 20 | Kendi kendine faturalama kayıt numara serisi | 17 |
| `Blanket Order Nos.` | Code | 20 | Çerçeve sipariş numara serisi | 19 |
| `Calc. Inv. Discount` | Boolean |  | Fatura iskontosunu kendiliğinden hesapla | 20 |
| `Appln. between Currencies` | Option |  | Para birimleri arası kapama kuralı (0 Yok, 1 Avro bölgesi, 2 Hepsi) | 21 |
| `Copy Comments Blanket to Order` | Boolean |  | Yorumları çerçeve siparişten siparişe kopyala | 22 |
| `Copy Comments Order to Invoice` | Boolean |  | Yorumları siparişten faturaya kopyala | 23 |
| `Copy Comments Order to Receipt` | Boolean |  | Yorumları siparişten mal girişine kopyala | 24 |
| `Allow VAT Difference` | Boolean |  | KDV farkına izin ver | 25 |
| `Calc. Inv. Disc. per VAT ID` | Boolean |  | Fatura iskontosunu KDV tanımlayıcısına göre hesapla | 26 |
| `Posted Prepmt. Inv. Nos.` | Code | 20 | Kaydedilmiş ön ödeme faturası numara serisi | 27 |
| `Posted Prepmt. Cr. Memo Nos.` | Code | 20 | Kaydedilmiş ön ödeme dekontu numara serisi | 28 |
| `Check Prepmt. when Posting` | Boolean |  | Kayıtta ön ödemeyi denetle | 29 |
| `Prepmt. Auto Update Frequency` | Option |  | Ön ödeme durumu güncelleme sıklığı (0 Hiçbir zaman, 1 Günlük, 2 Haftalık) | 33 |
| `Default Posting Date` | Enum |  | Varsayılan kayıt tarihi (0 Çalışma tarihi, 1 Tarih yok) | 35 |
| `Default Qty. to Receive` | Option |  | Varsayılan teslim alma miktarı (0 Kalan, 1 Boş) | 36 |
| `Post with Job Queue` | Boolean |  | İş kuyruğuyla kaydet | 38 |
| `Job Queue Category Code` | Code | 10 | İş kuyruğu kategorisi kodu | 39 |
| `Job Queue Priority for Post` | Integer |  | Kaydetme işinin önceliği | 40 |
| `Post & Print with Job Queue` | Boolean |  | İş kuyruğuyla kaydet ve yazdır | 41 |
| `Job Q. Prio. for Post & Print` | Integer |  | Kaydet ve yazdır işinin önceliği | 42 |
| `Notify On Success` | Boolean |  | Başarıda bildir | 43 |
| `Allow Document Deletion Before` | Date |  | Bu tarihten önceki belgelerin silinmesine izin | 46 |
| `Report Output Type` | Enum |  | Rapor çıktı türü (0 PDF, 3 Yazdır) | 47 |
| `Document Default Line Type` | Enum |  | Belgede varsayılan satır türü (0 boş, 1 Ana hesap, 2 Stok, 3 Kaynak, 4 Duran varlık, 5 Ek maliyet, 10 Dağıtım hesabı) | 49 |
| `Default G/L Account Quantity` | Boolean |  | Ana hesap satırında miktar 1 gelsin | 51 |
| `Archive Quotes` | Option |  | Teklifleri arşivle (0 Hiçbir zaman, 1 Soru, 2 Her zaman) | 52 |
| `Archive Orders` | Boolean |  | Siparişleri arşivle | 53 |
| `Archive Blanket Orders` | Boolean |  | Çerçeve siparişleri arşivle | 54 |
| `Archive Return Orders` | Boolean |  | İade siparişlerini arşivle | 55 |
| `Ignore Updated Addresses` | Boolean |  | Kart adresindeki değişiklikleri belgeye sorma | 56 |
| `Create Item from Item No.` | Boolean |  | Stok numarası yazılınca kart oluştur; kaldırılacak | 57 |
| `Copy Vendor Name to Entries` | Boolean |  | Satıcı adını hareketlere kopyala | 58 |
| `Copy Inv. No. To Pmt. Ref.` | Boolean |  | Fatura numarasını ödeme referansına kopyala | 59 |
| `Disable Search by Name` | Boolean |  | Ada göre aramayı kapat | 160 |
| `Allow Multiple Posting Groups` | Boolean |  | Birden çok muhasebe grubuna izin ver | 175 |
| `Check Multiple Posting Groups` | Enum |  | Birden çok muhasebe grubunu denetle | 176 |
| `P. Invoice Template Name` | Code | 10 | Alış faturası günlük şablonu | 200 |
| `P. Cr. Memo Template Name` | Code | 10 | Alış alacak dekontu günlük şablonu | 201 |
| `P. Prep. Inv. Template Name` | Code | 10 | Ön ödeme alış faturası günlük şablonu | 202 |
| `P. Prep. Cr.Memo Template Name` | Code | 10 | Ön ödeme alış dekontu günlük şablonu | 203 |
| `IC Purch. Invoice Templ. Name` | Code | 10 | Şirketler arası alış faturası günlük şablonu | 204 |
| `IC Purch. Cr. Memo Templ. Name` | Code | 10 | Şirketler arası alış dekontu günlük şablonu | 205 |
| `Copy Line Descr. to G/L Entry` | Boolean |  | Satır açıklamasını muhasebe kaydına kopyala | 210 |
| `Debit Acc. for Non-Item Lines` | Code | 20 | Stok dışı satırların borç hesabı | 1217 |
| `Credit Acc. for Non-Item Lines` | Code | 20 | Stok dışı satırların alacak hesabı | 1218 |
| `Auto Post Non-Invt. via Whse.` | Enum |  | Stok dışı satırları depo belgesiyle kaydet (0 Yok, 1 Ekli/atanmış, 2 Hepsi) | 5775 |
| `Posted Return Shpt. Nos.` | Code | 20 | Kaydedilmiş iade sevkiyatı numara serisi | 5800 |
| `Copy Cmts Ret.Ord. to Ret.Shpt` | Boolean |  | Yorumları iade siparişinden iade sevkiyatına kopyala | 5801 |
| `Copy Cmts Ret.Ord. to Cr. Memo` | Boolean |  | Yorumları iade siparişinden dekonta kopyala | 5802 |
| `Return Order Nos.` | Code | 20 | İade siparişi numara serisi | 6600 |
| `Return Shipment on Credit Memo` | Boolean |  | Alacak dekontu kaydında iade sevkiyatı oluştur | 6601 |
| `Exact Cost Reversing Mandatory` | Boolean |  | Aynı maliyetle ters kayıt zorunlu | 6602 |
| `Price Calculation Method` | Enum |  | Fiyat hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7000 |
| `Price List Nos.` | Code | 20 | Fiyat listesi numara serisi | 7001 |
| `Allow Editing Active Price` | Boolean |  | Etkin fiyatların düzenlenmesine izin ver | 7002 |
| `Default Price List Code` | Code | 20 | Varsayılan fiyat listesi kodu | 7003 |
| `Link Doc. Date To Posting Date` | Boolean |  | Belge tarihini kayıt tarihine bağla | 7004 |
| `Posting Date Check on Posting` | Boolean |  | Kayıtta kayıt tarihini doğrulat | 10500 |
| `Check Doc. Total Amounts` | Boolean |  | Belge toplamlarını denetle | 11320 |
| `Wthldg. Tax Certificate Nos.` | Code | 20 | Stopaj belgesi numara serisi; Withholding Tax eklentisi | 6784 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Vendor Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Quote Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Order Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Invoice Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Posted Invoice Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Credit Memo Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Posted Credit Memo Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Posted Receipt Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Posted Self-Billing Inv. Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Blanket Order Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Posted Prepmt. Inv. Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Posted Prepmt. Cr. Memo Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Job Queue Category Code` | [`Job Queue Category`](21-sistem.md#job-queue-category) | Code ile eşleşir |
| `P. Invoice Template Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Name ile eşleşir |
| `P. Cr. Memo Template Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Name ile eşleşir |
| `P. Prep. Inv. Template Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Name ile eşleşir |
| `P. Prep. Cr.Memo Template Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Name ile eşleşir |
| `IC Purch. Invoice Templ. Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Name ile eşleşir |
| `IC Purch. Cr. Memo Templ. Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Name ile eşleşir |
| `Debit Acc. for Non-Item Lines` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Credit Acc. for Non-Item Lines` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Posted Return Shpt. Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Return Order Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Price List Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Default Price List Code` | [`Price List Header`](07-fiyat.md#price-list-header) | Code ile eşleşir |
| `Wthldg. Tax Certificate Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |

## Purch. Comment Line Archive

Arşivlenen satınalma belgelerinin yorumları

> Tablo numarası 5125. SQL adı: Business Central'da `[ŞİRKET ADI$Purch_ Comment Line Archive$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Purch_ Comment Line Archive]`.

**Birincil anahtar:** `Document Type`, `No.`, `Doc. No. Occurrence`, `Version No.`, `Document Line No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document Type` | Enum |  | Belge türü (0 Teklif, 1 Sipariş, 2 Fatura, 3 Alacak dekontu, 4 Çerçeve sipariş, 5 İade siparişi, 6 Mal girişi, 7 Kaydedilmiş fatura, 8 Kaydedilmiş alacak dekontu, 9 Kaydedilmiş iade sevkiyatı) | 1 |
| `No.` | Code | 20 | Numara | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Date` | Date |  | Tarih | 4 |
| `Code` | Code | 10 | Kod | 5 |
| `Comment` | Text | 80 | Yorum | 6 |
| `Document Line No.` | Integer |  | Belge satır numarası | 7 |
| `Doc. No. Occurrence` | Integer |  | Belge numarasının kaçıncı kullanımı | 8 |
| `Version No.` | Integer |  | Sürüm numarası | 9 |
