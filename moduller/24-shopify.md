# Shopify Bağlantısı Modülü

[← Ana sayfa](../README.md) · 56 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`Shpfy Shop`](#shpfy-shop) | Bağlı Shopify mağazaları ve eşitleme ayarları | 97 |
| [`Shpfy Synchronization Info`](#shpfy-synchronization-info) | Eşitleme türüne göre son eşitleme zamanı | 3 |
| [`Shpfy Tag`](#shpfy-tag) | Ürün, müşteri ve siparişlerin etiketleri | 3 |
| [`Shpfy Catalog`](#shpfy-catalog) | Shopify katalogları (B2B ve pazar fiyatları) | 19 |
| [`Shpfy Market Catalog Relation`](#shpfy-market-catalog-relation) | Katalogların bağlı olduğu pazarlar | 5 |
| [`Shpfy Company`](#shpfy-company) | Shopify kurumsal müşterileri (B2B şirketler) | 14 |
| [`Shpfy Company Location`](#shpfy-company-location) | Kurumsal müşterinin lokasyonları | 20 |
| [`Shpfy Customer`](#shpfy-customer) | Shopify müşterileri | 18 |
| [`Shpfy Customer Address`](#shpfy-customer-address) | Shopify müşterilerinin adresleri | 17 |
| [`Shpfy Customer Template`](#shpfy-customer-template) | Ülkeye göre yeni müşteri şablonu | 4 |
| [`Shpfy Tax Area`](#shpfy-tax-area) | Ülke ve bölgeye göre vergi bölgesi eşlemesi | 6 |
| [`Shpfy Doc. Link To Doc.`](#shpfy-doc-link-to-doc) | Shopify belgesi ile Business Central belgesinin bağı | 4 |
| [`Shpfy Gift Card`](#shpfy-gift-card) | Shopify hediye kartları | 5 |
| [`Shpfy Shop Inventory`](#shpfy-shop-inventory) | Shopify ve Business Central stok karşılaştırması | 10 |
| [`Shpfy Shop Location`](#shpfy-shop-location) | Shopify lokasyonları ve eşlenen depolar | 13 |
| [`Shpfy Invoice Header`](#shpfy-invoice-header) | Shopify'a gönderilen faturaların siparişleri | 1 |
| [`Shpfy Log Entry`](#shpfy-log-entry) | Shopify API isteklerinin günlüğü | 16 |
| [`Shpfy Skipped Record`](#shpfy-skipped-record) | Eşitlemede atlanan kayıtlar | 7 |
| [`Shpfy Metafield`](#shpfy-metafield) | Shopify ek alanları (metafield) | 9 |
| [`Shpfy FulFillment Order Header`](#shpfy-fulfillment-order-header) | Shopify teslimat emri başlıkları | 10 |
| [`Shpfy FulFillment Order Line`](#shpfy-fulfillment-order-line) | Shopify teslimat emri satırları | 12 |
| [`Shpfy Fulfillment Line`](#shpfy-fulfillment-line) | Shopify teslimat satırları | 6 |
| [`Shpfy Order Fulfillment`](#shpfy-order-fulfillment) | Shopify siparişlerinin teslimatları ve kargo takibi | 19 |
| [`Shpfy Refund Header`](#shpfy-refund-header) | Shopify geri ödeme başlıkları | 24 |
| [`Shpfy Refund Line`](#shpfy-refund-line) | Shopify geri ödeme satırları | 20 |
| [`Shpfy Refund Shipping Line`](#shpfy-refund-shipping-line) | Geri ödenen kargo ücretleri | 7 |
| [`Shpfy Return Header`](#shpfy-return-header) | Shopify iade başlıkları | 15 |
| [`Shpfy Return Line`](#shpfy-return-line) | Shopify iade satırları | 24 |
| [`Shpfy Order Risk`](#shpfy-order-risk) | Shopify'ın sipariş için risk değerlendirmesi | 6 |
| [`Shpfy Order Attribute`](#shpfy-order-attribute) | Sipariş öznitelikleri | 3 |
| [`Shpfy Order Disc.Appl.`](#shpfy-order-discappl) | Siparişe uygulanan iskontolar | 9 |
| [`Shpfy Order Header`](#shpfy-order-header) | Shopify sipariş başlıkları | 134 |
| [`Shpfy Order Line`](#shpfy-order-line) | Shopify sipariş satırları | 24 |
| [`Shpfy Order Line Attribute`](#shpfy-order-line-attribute) | Sipariş satırı öznitelikleri | 4 |
| [`Shpfy Order Payment Gateway`](#shpfy-order-payment-gateway) | Siparişte kullanılan ödeme geçitleri | 2 |
| [`Shpfy Order Tax Line`](#shpfy-order-tax-line) | Siparişin vergi satırları | 8 |
| [`Shpfy Orders to Import`](#shpfy-orders-to-import) | İçe alınmayı bekleyen siparişler | 33 |
| [`Shpfy Dispute`](#shpfy-dispute) | Shopify Payments ödeme itirazları | 12 |
| [`Shpfy Payment Terms`](#shpfy-payment-terms) | Shopify ödeme koşullarının eşlemesi | 8 |
| [`Shpfy Payment Transaction`](#shpfy-payment-transaction) | Shopify Payments hesap hareketleri | 15 |
| [`Shpfy Payout`](#shpfy-payout) | Shopify'ın banka hesabına yaptığı aktarımlar | 17 |
| [`Shpfy Inventory Item`](#shpfy-inventory-item) | Shopify stok öğeleri (maliyet, menşe, GTİP) | 12 |
| [`Shpfy Product`](#shpfy-product) | Shopify ürünleri | 24 |
| [`Shpfy Product Collection`](#shpfy-product-collection) | Shopify ürün koleksiyonları | 5 |
| [`Shpfy Sales Channel`](#shpfy-sales-channel) | Shopify satış kanalları | 5 |
| [`Shpfy Shop Collection Map`](#shpfy-shop-collection-map) | Koleksiyon ile stok grubu eşlemesi | 9 |
| [`Shpfy Variant`](#shpfy-variant) | Shopify ürün varyantları | 35 |
| [`Shpfy Order Shipping Charges`](#shpfy-order-shipping-charges) | Siparişin kargo ücretleri | 10 |
| [`Shpfy Shipment Method Mapping`](#shpfy-shipment-method-mapping) | Shopify kargo yöntemi ile teslim şeklinin eşlemesi | 7 |
| [`Shpfy Staff Member`](#shpfy-staff-member) | Shopify mağaza çalışanları ve eşlenen satış temsilcileri | 14 |
| [`Shpfy Credit Card Company`](#shpfy-credit-card-company) | Ödemelerde görülen kredi kartı şirketleri | 1 |
| [`Shpfy Order Transaction`](#shpfy-order-transaction) | Siparişin ödeme işlemleri | 35 |
| [`Shpfy Payment Method Mapping`](#shpfy-payment-method-mapping) | Shopify ödeme geçidi ile ödeme yönteminin eşlemesi | 5 |
| [`Shpfy Transaction Gateway`](#shpfy-transaction-gateway) | Ödemelerde görülen ödeme geçitleri | 1 |
| [`Shpfy Language`](#shpfy-language) | Mağazada açık diller | 4 |
| [`Shpfy Translation`](#shpfy-translation) | Ürün metinlerinin çevirileri | 6 |

## Shpfy Shop

Bağlı Shopify mağazaları ve eşitleme ayarları

> Tablo numarası 30102. SQL adı: `[ŞİRKET ADI$Shpfy Shop$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Shopify URL` | Text | 250 | Mağaza adresi | 2 |
| `Enabled` | Boolean |  | Etkin | 3 |
| `Customer Price Group` | Code | 10 | Müşteri fiyat grubu | 6 |
| `Customer Discount Group` | Code | 20 | Müşteri iskonto grubu | 7 |
| `Shipping Charges Account` | Code | 20 | Kargo ücreti hesabı | 8 |
| `Language Code` | Code | 10 | Dil kodu | 9 |
| `Sync Item` | Option |  | Stok kartlarını hangi yönde eşitle (0 boş, 1 Shopify'a, 2 Shopify'dan) | 10 |
| `Sync Item Images` | Option |  | Resimleri hangi yönde eşitle (0 Kapalı, 1 Shopify'a, 2 Shopify'dan) | 12 |
| `Sync Item Extended Text` | Boolean |  | Ek metinleri gönder | 13 |
| `Sync Item Attributes` | Boolean |  | Stok özelliklerini gönder | 14 |
| `Sync Item Marketing Text` | Boolean |  | Pazarlama metnini gönder | 15 |
| `Auto Create Orders` | Boolean |  | Satış siparişini kendiliğinden oluştur | 21 |
| `Auto Create Unknown Items` | Boolean |  | Bilinmeyen stoku kendiliğinden oluştur | 22 |
| `Auto Create Unknown Customers` | Boolean |  | Bilinmeyen müşteriyi kendiliğinden oluştur | 23 |
| `Product Collection` | Option |  | Ürün koleksiyonu (0 boş, 1 Vergi grubu, 2 KDV ürün muhasebe grubu) | 25 |
| `Shopify Order No. on Doc. Line` | Boolean |  | Shopify sipariş numarasını belge satırına yaz | 27 |
| `Customer Import From Shopify` | Enum |  | Shopify'dan müşteri alma kuralı (0 Yok, 1 Siparişle birlikte, 2 Bütün müşteriler) | 28 |
| `Shopify Can Update Customer` | Boolean |  | Shopify müşteri kartını değiştirebilir | 30 |
| `Can Update Shopify Customer` | Boolean |  | Shopify'daki müşteri güncellenebilir | 31 |
| `Name Source` | Enum |  | Ad alanının kaynağı (0 Şirket adı, 1 Ad ve soyad, 2 Soyad ve ad, 3 Yok) | 32 |
| `Name 2 Source` | Enum |  | Adın devamının kaynağı (0 Şirket adı, 1 Ad ve soyad, 2 Soyad ve ad, 3 Yok) | 33 |
| `Contact Source` | Enum |  | İlgili kişi alanının kaynağı (0 Şirket adı, 1 Ad ve soyad, 2 Soyad ve ad, 3 Yok) | 34 |
| `County Source` | Enum |  | Bölge/eyalet alanının kaynağı (0 Kod, 1 Ad) | 35 |
| `Default Customer No.` | Code | 20 | Varsayılan müşteri numarası | 36 |
| `UoM as Variant` | Boolean |  | Ölçü birimi varyant olarak gitsin | 37 |
| `Option Name for UoM` | Text | 50 | Ölçü birimi seçeneğinin adı | 38 |
| `Shopify Can Update Items` | Boolean |  | Shopify stok kartını değiştirebilir | 39 |
| `Can Update Shopify Products` | Boolean |  | Shopify'daki ürün güncellenebilir | 40 |
| `Variant Prefix` | Code | 5 | Varyant ön eki | 41 |
| `Inventory Tracked` | Boolean |  | Shopify stok takibi yapsın | 42 |
| `Default Inventory Policy` | Enum |  | Stok bitince satış kuralı (0 Satışı durdur, 1 Devam) | 43 |
| `Allow Background Syncs` | Boolean |  | Arka planda eşitlemeye izin ver | 44 |
| `Tip Account` | Code | 20 | Bahşiş hesabı | 47 |
| `Sold Gift Card Account` | Code | 20 | Satılan hediye kartı hesabı | 48 |
| `Customer Mapping Type` | Enum |  | Müşteri eşleştirme yöntemi (0 E-posta veya telefonla, 1 Fatura bilgisiyle, 2 Her zaman varsayılan müşteri) | 49 |
| `Status for Created Products` | Enum |  | Yeni ürünün durumu (0 Etkin, 1 Taslak, 2 Listelenmeyen) | 50 |
| `Action for Removed Products` | Enum |  | Silinen veya bloke ürün için işlem (0 Bir şey yapma, 1 Arşive al, 2 Taslağa al) | 51 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 52 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 53 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 54 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 55 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi | 56 |
| `VAT Country/Region Code` | Code | 10 | KDV ülke/bölge kodu | 57 |
| `Customer Posting Group` | Code | 20 | Müşteri muhasebe grubu | 58 |
| `Prices Including VAT` | Boolean |  | Fiyatlar KDV dahil | 59 |
| `Auto Release Sales Orders` | Boolean |  | Satış siparişini kendiliğinden serbest bırak | 60 |
| `Allow Line Disc.` | Boolean |  | Satır iskontosuna izin ver | 61 |
| `Customer Templ. Code` | Code | 20 | Müşteri şablonu kodu | 62 |
| `Item Templ. Code` | Code | 20 | Stok şablonu kodu | 63 |
| `Return and Refund Process` | Enum |  | İade ve geri ödemenin işlenme biçimi (0 boş, 1 Yalnızca içe aktar, 3 Satış belgesini kendiliğinden oluştur) | 70 |
| `Return Location` | Code | 10 | İade lokasyonu | 73 |
| `Refund Acc. non-restock Items` | Code | 20 | Stoka dönmeyen ürünün iade hesabı | 75 |
| `Refund Account` | Code | 20 | Geri ödeme hesabı | 76 |
| `SKU Mapping` | Enum |  | SKU alanının karşılığı (0 boş, 1 Stok numarası, 2 Varyant kodu, 3 Stok numarası + varyant kodu, 4 Satıcının ürün numarası, 5 Barkod) | 104 |
| `SKU Field Separator` | Code | 10 | SKU alanı ayırıcısı | 105 |
| `Tax Area Priority` | Enum |  | Vergi bölgesi öncelik sırası (0 Vergisiz, 1 Sevk, sipariş, fatura adresi, 2 Sevk, fatura, sipariş adresi, 3 Sipariş, sevk, fatura adresi, 4 Sipariş, fatura, sevk adresi, 5 Fatura, sipariş, sevk adresi, 6 Fatura, sevk, sipariş adresi) | 106 |
| `Allow Outgoing Requests` | Boolean |  | Shopify'a veri göndermeye izin ver | 107 |
| `Order Created Webhooks` | Boolean |  | Yeni sipariş bildirimi (webhook) açık | 108 |
| `Order Created Webhook User` | Code | 50 | Yeni sipariş bildirimini çalıştıran kullanıcı | 109 |
| `Fulfillment Service Activated` | Boolean |  | Teslimat hizmeti etkin | 110 |
| `Order Created Webhook User Id` | Guid |  | Yeni sipariş bildirimi kullanıcısının kimliği | 111 |
| `Order Created Webhook Id` | Text | 500 | Yeni sipariş bildiriminin kimliği | 112 |
| `Logging Mode` | Enum |  | Günlük tutma düzeyi (0 Yalnızca hata, 1 Hepsi, 2 Kapalı) | 113 |
| `Bulk Operation Webhook User Id` | Guid |  | Toplu işlem bildirimi kullanıcısının kimliği | 114 |
| `Bulk Operation Webhook Id` | Text | 500 | Toplu işlem bildiriminin kimliği | 115 |
| `Sync Prices` | Boolean |  | Fiyatları ürünle birlikte eşitle | 116 |
| `B2B Enabled` | Boolean |  | Kurumsal satış (B2B) açık; kaldırılacak | 117 |
| `Can Update Shopify Companies` | Boolean |  | Shopify'daki şirket güncellenebilir | 118 |
| `Default Contact Permission` | Enum |  | Yeni ilgili kişinin varsayılan yetkisi (0 Yetki yok, 1 Yalnızca sipariş, 2 Konum yöneticisi) | 119 |
| `Auto Create Catalog` | Boolean |  | Kataloğu kendiliğinden oluştur | 120 |
| `Company Import From Shopify` | Enum |  | Shopify'dan şirket alma kuralı (0 Yok, 1 Siparişle birlikte, 2 Bütün firmalar) | 121 |
| `Shopify Can Update Companies` | Boolean |  | Shopify şirket bilgisini değiştirebilir | 122 |
| `Auto Create Unknown Companies` | Boolean |  | Bilinmeyen şirketi kendiliğinden oluştur | 123 |
| `Send Shipping Confirmation` | Boolean |  | Müşteriye sevkiyat bildirimi gönder | 124 |
| `Default Company No.` | Code | 20 | Varsayılan şirket numarası | 125 |
| `Company Mapping Type` | Enum |  | Şirket eşleştirme yöntemi (0 E-posta veya telefonla, 2 Her zaman varsayılan firma, 3 Vergi numarasıyla) | 126 |
| `Return Location Priority` | Enum |  | İade lokasyonu önceliği (0 Varsayılan iade lokasyonu, 1 Önce özgün, sonra varsayılan lokasyon) | 128 |
| `Weight Unit` | Enum |  | Ağırlık birimi (0 boş, 1 Gram, 2 Kilogram, 3 Ons, 4 Libre) | 129 |
| `Product Metafields To Shopify` | Boolean |  | Ürün ek alanlarını gönder | 130 |
| `Customer Metafields To Shopify` | Boolean |  | Müşteri ek alanlarını gönder | 131 |
| `Company Metafields To Shopify` | Boolean |  | Şirket ek alanlarını gönder | 132 |
| `Order Attributes To Shopify` | Boolean |  | Sipariş özniteliklerini gönder | 133 |
| `Shpfy Comp. Tax Id Mapping` | Enum |  | Şirket vergi numarasının eşlendiği alan (0 Sicil numarası, 1 Vergi numarası) | 134 |
| `Currency Handling` | Enum |  | Belgede kullanılacak para birimi (0 Mağaza para birimi, 1 Müşteriye gösterilen para birimi) | 135 |
| `Use Shopify Order No.` | Boolean |  | Belge numarası Shopify sipariş numarası olsun | 136 |
| `Process Returns As` | Enum |  | İadenin dönüşeceği belge (0 Teklif, 1 Sipariş, 2 Fatura, 3 Alacak dekontu, 4 Çerçeve sipariş, 5 İade siparişi) | 137 |
| `Shop Id` | Integer |  | Mağaza kimliği | 200 |
| `Items Mapped to Products` | Boolean |  | Ürünle eşlenmiş stok var; kaldırılacak | 201 |
| `Posted Invoice Sync` | Boolean |  | Kaydedilmiş faturaları gönder | 202 |
| `Cash Roundings Account` | Code | 20 | Nakit yuvarlama hesabı | 203 |
| `Archive Processed Orders` | Boolean |  | İşlenen siparişi Shopify'da arşivle | 204 |
| `Create Invoices From Orders` | Boolean |  | Siparişten fatura oluşturulabilir | 205 |
| `Fulfillment Service Updated` | Boolean |  | Teslimat hizmeti güncellendi; kaldırılacak | 206 |
| `Advanced Shopify Plan` | Boolean |  | Gelişmiş Shopify planı | 207 |
| `Find Mapping by Barcode` | Boolean |  | Eşlemeyi barkodla ara | 208 |
| `Sync HS Code and Country` | Boolean |  | GTİP ve menşe ülkeyi eşitle | 209 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Code ile eşleşir |
| `Customer Discount Group` | [`Customer Discount Group`](07-fiyat.md#customer-discount-group) | Code ile eşleşir |
| `Shipping Charges Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |
| `Default Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Tip Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Sold Gift Card Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `VAT Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Customer Posting Group` | [`Customer Posting Group`](02-musteri.md#customer-posting-group) | Code ile eşleşir |
| `Customer Templ. Code` | [`Customer Templ.`](02-musteri.md#customer-templ) | Code ile eşleşir |
| `Item Templ. Code` | [`Item Templ.`](08-stok.md#item-templ) | Code ile eşleşir |
| `Return Location` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Refund Acc. non-restock Items` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Refund Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Order Created Webhook User` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Order Created Webhook User Id` | [`User`](30-platform.md#user) | User Security ID ile eşleşir |
| `Bulk Operation Webhook User Id` | [`User`](30-platform.md#user) | User Security ID ile eşleşir |
| `Default Company No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Cash Roundings Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |

## Shpfy Synchronization Info

Eşitleme türüne göre son eşitleme zamanı

> Tablo numarası 30103. SQL adı: `[ŞİRKET ADI$Shpfy Synchronization Info$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Shop Code`, `Synchronization Type`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Shop Code` | Code | 20 | Mağaza kodu | 1 |
| `Synchronization Type` | Enum |  | Eşitleme türü (0 Tanımsız, 1 Ürünler, 2 Siparişler, 3 Müşteriler, 4 Şirketler) | 2 |
| `Last Sync Time` | DateTime |  | Son eşitleme zamanı | 3 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Shop Code` | [`Shpfy Shop`](#shpfy-shop) | Code ile eşleşir |

## Shpfy Tag

Ürün, müşteri ve siparişlerin etiketleri

> Tablo numarası 30104. SQL adı: `[ŞİRKET ADI$Shpfy Tag$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Parent Id`, `Tag`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Parent Table No.` | Integer |  | Üst kaydın tablo numarası | 1 |
| `Parent Id` | BigInteger |  | Üst kaydın Shopify kimliği | 2 |
| `Tag` | Text | 255 | Etiket | 3 |

## Shpfy Catalog

Shopify katalogları (B2B ve pazar fiyatları)

> Tablo numarası 30152. SQL adı: `[ŞİRKET ADI$Shpfy Catalog$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Id`, `Company SystemId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Id` | BigInteger |  | Shopify kimliği | 1 |
| `Company SystemId` | Guid |  | Firma kaydının SystemId değeri | 2 |
| `Company Name` | Text | 500 | Firma adı; FlowField, SQL'de yok, kaynağı Shpfy Company | 3 |
| `Name` | Text | 500 | Ad | 4 |
| `Shop Code` | Code | 20 | Mağaza kodu | 5 |
| `Customer Price Group` | Code | 10 | Müşteri fiyat grubu | 6 |
| `Customer Discount Group` | Code | 20 | Müşteri iskonto grubu | 7 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 8 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 9 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 10 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi | 11 |
| `VAT Country/Region Code` | Code | 10 | KDV ülke/bölge kodu | 12 |
| `Customer Posting Group` | Code | 20 | Müşteri muhasebe grubu | 13 |
| `Prices Including VAT` | Boolean |  | Fiyatlar KDV dahil | 14 |
| `Allow Line Disc.` | Boolean |  | Satır iskontosuna izin ver | 15 |
| `Sync Prices` | Boolean |  | Fiyatları ürünle birlikte eşitle | 16 |
| `Customer No.` | Code | 20 | Müşteri numarası | 17 |
| `Catalog Type` | Enum |  | Katalog türü (0 boş, 1 Şirket, 2 Pazar) | 18 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 19 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Shop Code` | [`Shpfy Shop`](#shpfy-shop) | Code ile eşleşir |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Code ile eşleşir |
| `Customer Discount Group` | [`Customer Discount Group`](07-fiyat.md#customer-discount-group) | Code ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `VAT Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Customer Posting Group` | [`Customer Posting Group`](02-musteri.md#customer-posting-group) | Code ile eşleşir |
| `Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |

## Shpfy Market Catalog Relation

Katalogların bağlı olduğu pazarlar

> Tablo numarası 30400. SQL adı: `[ŞİRKET ADI$Shpfy Market Catalog Relation$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Market Id`, `Catalog Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Market Id` | BigInteger |  | Pazar kimliği | 1 |
| `Catalog Id` | BigInteger |  | Katalog kimliği | 2 |
| `Shop Code` | Code | 20 | Mağaza kodu | 3 |
| `Market Name` | Text | 500 | Pazar adı | 4 |
| `Catalog Title` | Text | 500 | Katalog başlığı | 5 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Shop Code` | [`Shpfy Shop`](#shpfy-shop) | Code ile eşleşir |

## Shpfy Company

Shopify kurumsal müşterileri (B2B şirketler)

> Tablo numarası 30150. SQL adı: `[ŞİRKET ADI$Shpfy Company$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Id` | BigInteger |  | Shopify kimliği | 1 |
| `Name` | Text | 500 | Ad | 2 |
| `Note` | Blob |  | Not | 3 |
| `Created At` | DateTime |  | Oluşturma zamanı | 4 |
| `Updated At` | DateTime |  | Shopify'daki son güncelleme zamanı | 5 |
| `Last Updated by BC` | DateTime |  | Business Central'ın son güncelleme zamanı | 6 |
| `Customer SystemId` | Guid |  | Müşteri kartının SystemId değeri | 7 |
| `Customer No.` | Code | 20 | Müşteri numarası; FlowField, SQL'de yok, kaynağı Customer | 8 |
| `Shop Id` | Integer |  | Mağaza kimliği | 9 |
| `Shop Code` | Code | 20 | Mağaza kodu | 10 |
| `Main Contact Customer Id` | BigInteger |  | Ana ilgili kişinin müşteri kimliği | 11 |
| `Main Contact Id` | BigInteger |  | Ana ilgili kişinin kimliği | 12 |
| `Location Id` | BigInteger |  | Shopify lokasyon kimliği | 13 |
| `External Id` | Text | 500 | Dış tanımlayıcı | 14 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Shop Code` | [`Shpfy Shop`](#shpfy-shop) | Code ile eşleşir |
| `Main Contact Customer Id` | [`Shpfy Customer`](#shpfy-customer) | Id ile eşleşir |

## Shpfy Company Location

Kurumsal müşterinin lokasyonları

> Tablo numarası 30151. SQL adı: `[ŞİRKET ADI$Shpfy Company Location$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Id` | BigInteger |  | Shopify kimliği | 1 |
| `Company SystemId` | Guid |  | Şirket kaydının SystemId değeri | 2 |
| `Address` | Text | 100 | Adres | 3 |
| `Address 2` | Text | 100 | Adresin devamı | 4 |
| `Zip` | Code | 20 | Posta kodu | 5 |
| `City` | Text | 50 | İl/ilçe | 6 |
| `Country/Region Code` | Code | 2 | Ülke/bölge kodu | 7 |
| `Phone No.` | Text | 30 | Telefon | 8 |
| `Name` | Text | 100 | Ad | 9 |
| `Province Code` | Code | 10 | Bölge/eyalet kodu | 10 |
| `Province Name` | Text | 50 | Bölge/eyalet adı | 11 |
| `Tax Registration Id` | Text | 150 | Vergi kayıt numarası | 12 |
| `Recipient` | Text | 100 | Teslim alacak kişi | 13 |
| `Default` | Boolean |  | Varsayılan | 14 |
| `Shpfy Payment Terms Id` | BigInteger |  | Shopify ödeme koşulu kimliği | 15 |
| `Company Name` | Text | 500 | Firma adı; FlowField, SQL'de yok, kaynağı Shpfy Company | 16 |
| `Shpfy Payment Term` | Text | 150 | Shopify ödeme koşulu; FlowField, SQL'de yok, kaynağı Shpfy Payment Terms | 17 |
| `Sell-to Customer No.` | Code | 20 | Siparişi veren müşteri numarası | 18 |
| `Bill-to Customer No.` | Code | 20 | Fatura kesilen müşteri numarası | 19 |
| `Customer Id` | Guid |  | Müşteri kaydının SystemId değeri | 20 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |

## Shpfy Customer

Shopify müşterileri

> Tablo numarası 30105. SQL adı: `[ŞİRKET ADI$Shpfy Customer$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Id` | BigInteger |  | Shopify kimliği | 1 |
| `First Name` | Text | 100 | Ad | 2 |
| `Last Name` | Text | 100 | Soyadı | 3 |
| `Email` | Text | 100 | E-posta | 4 |
| `Phone No.` | Text | 30 | Telefon | 5 |
| `Accepts Marketing` | Boolean |  | Pazarlama iletilerini kabul ediyor | 6 |
| `Accepts Marketing Update At` | DateTime |  | Pazarlama onayının güncellenme zamanı | 7 |
| `ISO Currency Code` | Code | 3 | ISO para birimi kodu | 8 |
| `Tax Exempt` | Boolean |  | Vergiden muaf | 9 |
| `Verified Email` | Boolean |  | E-postası doğrulandı | 10 |
| `State` | Enum |  | Durum (0 Kapalı, 1 Davet edildi, 2 Açık, 3 Reddetti) | 11 |
| `Note` | Blob |  | Not | 12 |
| `Created At` | DateTime |  | Oluşturma zamanı | 13 |
| `Updated At` | DateTime |  | Shopify'daki son güncelleme zamanı | 14 |
| `Last Updated by BC` | DateTime |  | Business Central'ın son güncelleme zamanı | 15 |
| `Customer SystemId` | Guid |  | Müşteri kartının SystemId değeri | 101 |
| `Customer No.` | Code | 20 | Müşteri numarası; FlowField, SQL'de yok, kaynağı Customer | 102 |
| `Shop Id` | Integer |  | Mağaza kimliği | 103 |

## Shpfy Customer Address

Shopify müşterilerinin adresleri

> Tablo numarası 30106. SQL adı: `[ŞİRKET ADI$Shpfy Customer Address$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Id` | BigInteger |  | Shopify kimliği | 1 |
| `Customer Id` | BigInteger |  | Shopify müşteri kimliği | 2 |
| `Company` | Text | 100 | Firma | 3 |
| `First Name` | Text | 50 | Ad | 4 |
| `Last Name` | Text | 50 | Soyadı | 5 |
| `Address 1` | Text | 100 | Adres | 6 |
| `Address 2` | Text | 100 | Adresin devamı | 7 |
| `Zip` | Code | 20 | Posta kodu | 8 |
| `City` | Text | 50 | İl/ilçe | 9 |
| `Country/Region Code` | Code | 2 | Ülke/bölge kodu | 10 |
| `Country/Region Name` | Text | 50 | Ülke/bölge adı | 11 |
| `Province Code` | Code | 10 | Bölge/eyalet kodu | 12 |
| `Province Name` | Text | 50 | Bölge/eyalet adı | 13 |
| `Phone` | Text | 30 | Telefon | 14 |
| `Default` | Boolean |  | Varsayılan | 15 |
| `CustomerSystemId` | Guid |  | Müşteri kartının SystemId değeri | 102 |
| `Customer No.` | Code | 20 | Müşteri numarası; FlowField, SQL'de yok, kaynağı Customer | 103 |

## Shpfy Customer Template

Ülkeye göre yeni müşteri şablonu

> Tablo numarası 30107. SQL adı: `[ŞİRKET ADI$Shpfy Customer Template$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Shop Code`, `Country/Region Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Shop Code` | Code | 20 | Mağaza kodu | 1 |
| `Country/Region Code` | Code | 20 | Ülke/bölge kodu | 2 |
| `Default Customer No.` | Code | 20 | Varsayılan müşteri numarası | 4 |
| `Customer Templ. Code` | Code | 20 | Müşteri şablonu kodu | 5 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Shop Code` | [`Shpfy Shop`](#shpfy-shop) | Code ile eşleşir |
| `Default Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Customer Templ. Code` | [`Customer Templ.`](02-musteri.md#customer-templ) | Code ile eşleşir |

## Shpfy Tax Area

Ülke ve bölgeye göre vergi bölgesi eşlemesi

> Tablo numarası 30109. SQL adı: `[ŞİRKET ADI$Shpfy Tax Area$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Country/Region Code`, `County`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Country/Region Code` | Code | 20 | Ülke/bölge kodu | 1 |
| `County` | Text | 50 | Bölge/eyalet | 2 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 3 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi | 4 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 5 |
| `County Code` | Code | 10 | Bölge/eyalet kodu | 6 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |

## Shpfy Doc. Link To Doc.

Shopify belgesi ile Business Central belgesinin bağı

> Tablo numarası 30146. SQL adı: `[ŞİRKET ADI$Shpfy Doc_ Link To Doc_$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Shopify Document Type`, `Shopify Document Id`, `Document Type`, `Document No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Shopify Document Type` | Enum |  | Shopify belge türü (0 boş, 1 Shopify siparişi, 2 Shopify iadesi, 3 Shopify geri ödemesi) | 1 |
| `Shopify Document Id` | BigInteger |  | Shopify belge kimliği | 2 |
| `Document Type` | Enum |  | Belge türü (0 boş, 1 Satış siparişi, 2 Satış faturası, 3 Satış iade siparişi, 4 Satış alacak dekontu, 5 Kaydedilmiş satış sevkiyatı, 6 Kaydedilmiş iade girişi, 7 Kaydedilmiş satış faturası, 8 Kaydedilmiş satış alacak dekontu) | 3 |
| `Document No.` | Code | 20 | Belge numarası | 4 |

## Shpfy Gift Card

Shopify hediye kartları

> Tablo numarası 30110. SQL adı: `[ŞİRKET ADI$Shpfy Gift Card$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Id` | BigInteger |  | Shopify kimliği | 1 |
| `Last Characters` | Text | 4 | Kart numarasının son karakterleri | 2 |
| `Amount` | Decimal |  | Tutar | 3 |
| `Order Line Id` | BigInteger |  | Shopify sipariş satırı kimliği | 4 |
| `Known Used Amount` | Decimal |  | Bilinen kullanılan tutar; FlowField, SQL'de yok, kaynağı Shpfy Order Transaction | 101 |

## Shpfy Shop Inventory

Shopify ve Business Central stok karşılaştırması

> Tablo numarası 30112. SQL adı: `[ŞİRKET ADI$Shpfy Shop Inventory$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Shop Code`, `Product Id`, `Variant Id`, `Location Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Shop Code` | Code | 20 | Mağaza kodu | 1 |
| `Product Id` | BigInteger |  | Shopify ürün kimliği | 2 |
| `Variant Id` | BigInteger |  | Shopify varyant kimliği | 3 |
| `Location Id` | BigInteger |  | Shopify lokasyon kimliği | 4 |
| `Inventory Item Id` | BigInteger |  | Stok öğesi kimliği | 5 |
| `Shopify Stock` | Integer |  | Shopify'daki stok | 6 |
| `Stock` | Integer |  | Business Central'daki stok | 7 |
| `Last Synced On` | DateTime |  | Son eşitlenme zamanı | 8 |
| `Last Calculated On` | DateTime |  | Son hesaplama zamanı | 9 |
| `Location Name` | Text | 250 | Lokasyon adı; FlowField, SQL'de yok, kaynağı Shpfy Shop Location | 10 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Shop Code` | [`Shpfy Shop`](#shpfy-shop) | Code ile eşleşir |

## Shpfy Shop Location

Shopify lokasyonları ve eşlenen depolar

> Tablo numarası 30113. SQL adı: `[ŞİRKET ADI$Shpfy Shop Location$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Shop Code`, `Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Shop Code` | Code | 20 | Mağaza kodu | 1 |
| `Id` | BigInteger |  | Shopify kimliği | 2 |
| `Version` | Biginteger |  | Shopify sürüm değeri | 3 |
| `Name` | Text | 50 | Ad | 4 |
| `Location Filter` | Text | 250 | Lokasyon süzgeci | 5 |
| `Default Location Code` | Code | 20 | Varsayılan lokasyon kodu | 6 |
| `Active` | Boolean |  | Etkin | 8 |
| `Is Primary` | Boolean |  | Ana lokasyon | 9 |
| `Stock Calculation` | Enum |  | Stok hesaplama yöntemi (0 Kapalı, 1 Bugünkü öngörülen kullanılabilir stok, 2 Serbest stok (rezerve olmayan)) | 10 |
| `Is Fulfillment Service` | Boolean |  | Teslimat hizmeti lokasyonu | 11 |
| `Default Product Location` | Boolean |  | Ürünlerin varsayılan lokasyonu | 12 |
| `Fulfillment Service Id` | BigInteger |  | Teslimat hizmetinin kimliği | 13 |
| `Fulfillment Srv. Callback Url` | Text | 500 | Teslimat hizmetinin geri çağrı adresi | 14 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Shop Code` | [`Shpfy Shop`](#shpfy-shop) | Code ile eşleşir |
| `Location Filter` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Default Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |

## Shpfy Invoice Header

Shopify'a gönderilen faturaların siparişleri

> Tablo numarası 30161. SQL adı: `[ŞİRKET ADI$Shpfy Invoice Header$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Shopify Order Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Shopify Order Id` | BigInteger |  | Shopify sipariş kimliği | 1 |

## Shpfy Log Entry

Shopify API isteklerinin günlüğü

> Tablo numarası 30115. SQL adı: `[ŞİRKET ADI$Shpfy Log Entry$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | BigInteger |  | Kayıt numarası | 1 |
| `Date and Time` | DateTime |  | Tarih ve saat | 2 |
| `Time` | Time |  | Saat | 3 |
| `User ID` | Code | 50 | Kullanıcı | 4 |
| `Request` | Blob |  | Gönderilen istek | 6 |
| `Response` | Blob |  | Shopify yanıtı | 7 |
| `Status Code` | Code | 10 | Durum kodu | 8 |
| `Status Description` | Text | 500 | Durum açıklaması | 9 |
| `URL` | Text | 500 | Web adresi | 10 |
| `Method` | Text | 30 | HTTP yöntemi | 11 |
| `Has Error` | Boolean |  | Hata var | 12 |
| `Request Preview` | Text | 50 | İsteğin önizlemesi | 14 |
| `Response Preview` | Text | 50 | Yanıtın önizlemesi | 15 |
| `Retry Count` | Integer |  | Deneme sayısı | 16 |
| `Query Cost` | Integer |  | Sorgu maliyeti | 17 |
| `Shpfy Request Id` | Text | 100 | Shopify istek kimliği | 18 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |

## Shpfy Skipped Record

Eşitlemede atlanan kayıtlar

> Tablo numarası 30159. SQL adı: `[ŞİRKET ADI$Shpfy Skipped Record$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Shopify Id` | BigInteger |  | Shopify kimliği | 2 |
| `Table Id` | Integer |  | Tablo numarası | 3 |
| `Table Name` | Text | 250 | Tablo adı | 4 |
| `Record ID` | RecordId |  | Kaydın RecordID değeri | 5 |
| `Description` | Text | 250 | Açıklama | 6 |
| `Skipped Reason` | Text | 250 | Atlanma nedeni | 7 |

## Shpfy Metafield

Shopify ek alanları (metafield)

> Tablo numarası 30101. SQL adı: `[ŞİRKET ADI$Shpfy Metafield$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Id` | BigInteger |  | Shopify kimliği | 1 |
| `Namespace` | Text | 255 | Ad alanı | 2 |
| `Owner Id` | BigInteger |  | Ait olduğu kaydın kimliği | 4 |
| `Name` | Text | 64 | Ad | 5 |
| `Value` | Text | 2048 | Değer | 7 |
| `Type` | Enum |  | Tür | 8 |
| `Last Updated by BC` | DateTime |  | Business Central'ın son güncelleme zamanı | 9 |
| `Owner Type` | Enum |  | Ait olduğu kaydın türü (0 Müşteri, 1 Ürün, 2 Varyant, 3 Şirket) | 10 |
| `Parent Table No.` | Integer |  | Üst kaydın tablo numarası | 101 |

## Shpfy FulFillment Order Header

Shopify teslimat emri başlıkları

> Tablo numarası 30143. SQL adı: `[ŞİRKET ADI$Shpfy FulFillment Order Header$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Shopify Fulfillment Order Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Shopify Fulfillment Order Id` | BigInteger |  | Teslimat emri kimliği | 1 |
| `Shopify Order Id` | BigInteger |  | Shopify sipariş kimliği | 2 |
| `Status` | Text | 50 | Durum | 3 |
| `Shop Id` | Integer |  | Mağaza kimliği | 4 |
| `Shop Code` | Code | 20 | Mağaza kodu | 5 |
| `Shopify Location Id` | BigInteger |  | Shopify lokasyon kimliği | 6 |
| `Updated At` | DateTime |  | Shopify'daki son güncelleme zamanı | 7 |
| `Shopify Order No.` | Text | 50 | Shopify sipariş numarası; FlowField, SQL'de yok, kaynağı Shpfy Order Header | 8 |
| `Delivery Method Type` | Enum |  | Teslim yöntemi (0 boş, 1 Yerel, 2 Yok, 3 Teslim alma, 4 Mağazadan, 5 Kargo, 6 Teslim noktası) | 9 |
| `Request Status` | Enum |  | İstek durumu (0 boş, 1 Kabul edildi, 2 İptal kabul edildi, 3 İptal reddedildi, 4 İptal istendi, 5 Kapandı, 6 Reddedildi, 7 Gönderildi, 8 Gönderilmedi) | 10 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Shop Code` | [`Shpfy Shop`](#shpfy-shop) | Code ile eşleşir |

## Shpfy FulFillment Order Line

Shopify teslimat emri satırları

> Tablo numarası 30144. SQL adı: `[ŞİRKET ADI$Shpfy FulFillment Order Line$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Shopify Fulfillment Order Id`, `Shopify Fulfillm. Ord. Line Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Shopify Fulfillment Order Id` | BigInteger |  | Teslimat emri kimliği | 1 |
| `Shopify Fulfillm. Ord. Line Id` | BigInteger |  | Teslimat emri satırı kimliği | 2 |
| `Shopify Location Id` | BigInteger |  | Shopify lokasyon kimliği | 3 |
| `Shopify Order Id` | BigInteger |  | Shopify sipariş kimliği | 4 |
| `Shopify Product Id` | BigInteger |  | Shopify ürün kimliği | 5 |
| `Total Quantity` | Integer |  | Toplam miktar | 6 |
| `Remaining Quantity` | Integer |  | Kalan miktar | 7 |
| `Quantity to Fulfill` | Decimal |  | Teslim edilecek miktar | 8 |
| `Shopify Variant Id` | BigInteger |  | Shopify varyant kimliği | 9 |
| `Delivery Method Type` | Enum |  | Teslim yöntemi (0 boş, 1 Yerel, 2 Yok, 3 Teslim alma, 4 Mağazadan, 5 Kargo, 6 Teslim noktası) | 10 |
| `Fulfillment Status` | Text | 50 | Teslimat durumu | 11 |
| `Line Item Id` | BigInteger |  | Sipariş satırı kimliği | 12 |

## Shpfy Fulfillment Line

Shopify teslimat satırları

> Tablo numarası 30139. SQL adı: `[ŞİRKET ADI$Shpfy Fulfillment Line$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Fulfillment Line Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Fulfillment Line Id` | BigInteger |  | Teslimat satırı kimliği | 1 |
| `Fulfillment Id` | BigInteger |  | Teslimat kimliği | 2 |
| `Order Id` | BigInteger |  | Shopify sipariş kimliği | 3 |
| `Order Line Id` | BigInteger |  | Shopify sipariş satırı kimliği | 4 |
| `Quantity` | Integer |  | Miktar | 5 |
| `Is Gift Card` | Boolean |  | Hediye kartı mı | 6 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Fulfillment Id` | [`Shpfy Order Fulfillment`](#shpfy-order-fulfillment) | Shopify Fulfillment Id ile eşleşir |
| `Order Id` | [`Shpfy Order Header`](#shpfy-order-header) | Shopify Order Id ile eşleşir |
| `Order Line Id` | [`Shpfy Order Line`](#shpfy-order-line) | Line Id ile eşleşir; Shopify Order Id = Order Id |

## Shpfy Order Fulfillment

Shopify siparişlerinin teslimatları ve kargo takibi

> Tablo numarası 30111. SQL adı: `[ŞİRKET ADI$Shpfy Order Fulfillment$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Shopify Fulfillment Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Shopify Fulfillment Id` | BigInteger |  | Teslimat kimliği | 1 |
| `Shopify Order Id` | BigInteger |  | Shopify sipariş kimliği | 2 |
| `Created At` | DateTime |  | Oluşturma zamanı | 3 |
| `Updated At` | DateTime |  | Shopify'daki son güncelleme zamanı | 4 |
| `Tracking Number` | Text | 30 | Kargo takip numarası | 5 |
| `Tracking URL` | Text | 250 | Kargo takip adresi | 6 |
| `Status` | Enum |  | Durum (0 boş, 1 Bekliyor, 2 Açık, 3 Başarılı, 4 İptal edildi, 5 Hata, 6 Başarısız) | 7 |
| `Tracking Company` | Text | 50 | Kargo şirketi | 8 |
| `Name` | Code | 20 | Ad | 9 |
| `Notify Customer` | Boolean |  | Müşteriye bildirildi | 10 |
| `Test Case` | Boolean |  | Deneme kaydı | 11 |
| `Authorization` | Code | 20 | Yetkilendirme kodu | 12 |
| `Service` | Text | 30 | Kargo hizmeti | 13 |
| `Shipment Status` | Enum |  | Sevkiyat durumu (0 boş, 1 Etiket yazdırıldı, 2 Etiket alındı, 3 Teslim alınabilir, 4 Onaylandı, 5 Yolda, 6 Dağıtımda, 7 Teslim edildi, 8 Başarısız, 9 Teslim denendi) | 14 |
| `Tracking Numbers` | Text | 250 | Bütün takip numaraları | 15 |
| `Tracking URLs` | Text | 2048 | Bütün takip adresleri | 16 |
| `Tracking Companies` | Text | 2048 | Bütün kargo şirketleri | 17 |
| `Contains Gift Cards` | Boolean |  | Hediye kartı içeriyor; FlowField, SQL'de yok, kaynağı Shpfy Fulfillment Line | 18 |
| `Delivered At` | DateTime |  | Teslim zamanı | 19 |

## Shpfy Refund Header

Shopify geri ödeme başlıkları

> Tablo numarası 30142. SQL adı: `[ŞİRKET ADI$Shpfy Refund Header$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Refund Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Refund Id` | BigInteger |  | Geri ödeme kimliği | 1 |
| `Order Id` | BigInteger |  | Shopify sipariş kimliği | 2 |
| `Created At` | DateTime |  | Oluşturma zamanı | 3 |
| `Updated At` | DateTime |  | Shopify'daki son güncelleme zamanı | 4 |
| `Return Id` | BigInteger |  | İade kimliği | 5 |
| `Total Refunded Amount` | Decimal |  | Geri ödenen toplam tutar | 6 |
| `Pres. Tot. Refunded Amount` | Decimal |  | Geri ödenen toplam tutar, müşteriye gösterilen para biriminde | 7 |
| `Note` | Blob |  | Not | 8 |
| `Shop Code` | Code | 20 | Mağaza kodu | 9 |
| `Has Processing Error` | Boolean |  | İşleme hatası var | 50 |
| `Last Error Description` | Blob |  | Son hata açıklaması | 51 |
| `Last Error Call Stack` | Blob |  | Son hatanın çağrı yığını | 52 |
| `Sell-to Customer No.` | Code | 20 | Siparişi veren müşteri numarası; FlowField, SQL'de yok, kaynağı Shpfy Order Header | 101 |
| `Bill-to Customer No.` | Code | 20 | Fatura kesilen müşteri numarası; FlowField, SQL'de yok, kaynağı Shpfy Order Header | 102 |
| `Sell-to Customer Name` | Text | 50 | Sipariş müşterisi: müşteri adı; FlowField, SQL'de yok, kaynağı Shpfy Order Header | 103 |
| `Bill-to Customer Name` | Text | 50 | Fatura müşterisi: müşteri adı; FlowField, SQL'de yok, kaynağı Shpfy Order Header | 104 |
| `Shopify Order No.` | Text | 50 | Shopify sipariş numarası; FlowField, SQL'de yok, kaynağı Shpfy Order Header | 105 |
| `Return No.` | Text | 30 | İade numarası; FlowField, SQL'de yok, kaynağı Shpfy Return Header | 106 |
| `Is Processed` | Boolean |  | İşlendi; FlowField, SQL'de yok, kaynağı Shpfy Doc. Link To Doc. | 107 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 108 |
| `Presentment Currency Code` | Code | 10 | Müşteriye gösterilen para birimi | 109 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu; FlowField, SQL'de yok, kaynağı Shpfy Order Header | 110 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi; FlowField, SQL'de yok, kaynağı Shpfy Order Header | 111 |
| `Tax Exempt` | Boolean |  | Vergiden muaf; FlowField, SQL'de yok, kaynağı Shpfy Order Header | 112 |

## Shpfy Refund Line

Shopify geri ödeme satırları

> Tablo numarası 30145. SQL adı: `[ŞİRKET ADI$Shpfy Refund Line$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Refund Id`, `Refund Line Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Refund Line Id` | BigInteger |  | Geri ödeme satırı kimliği | 1 |
| `Refund Id` | BigInteger |  | Geri ödeme kimliği | 2 |
| `Order Line Id` | BigInteger |  | Shopify sipariş satırı kimliği | 3 |
| `Quantity` | Integer |  | Miktar | 4 |
| `Restock Type` | Enum |  | Stoka dönüş türü (0 boş, 1 İptal, 2 Eski yöntemle stoka alma, 3 Stoka alma, 4 İade) | 5 |
| `Restocked` | Boolean |  | Stoka döndü | 6 |
| `Amount` | Decimal |  | Tutar | 7 |
| `Presentment Amount` | Decimal |  | Tutar, müşteriye gösterilen para biriminde | 8 |
| `Subtotal Amount` | Decimal |  | Ara toplam | 9 |
| `Presentment Subtotal Amount` | Decimal |  | Ara toplam, müşteriye gösterilen para biriminde | 10 |
| `Total Tax Amount` | Decimal |  | Toplam vergi tutarı | 11 |
| `Presentment Total Tax Amount` | Decimal |  | Toplam vergi tutarı, müşteriye gösterilen para biriminde | 12 |
| `Can Create Credit Memo` | Boolean |  | Alacak dekontu oluşturulabilir | 13 |
| `Is Exchange Item` | Boolean |  | Değişim ürünü mü | 14 |
| `Item No.` | Code | 20 | Stok numarası; FlowField, SQL'de yok, kaynağı Shpfy Order Line | 101 |
| `Description` | Text | 100 | Açıklama; FlowField, SQL'de yok, kaynağı Shpfy Order Line | 102 |
| `Variant Code` | Code | 10 | Varyant kodu; FlowField, SQL'de yok, kaynağı Shpfy Order Line | 103 |
| `Gift Card` | Boolean |  | Hediye kartı; FlowField, SQL'de yok, kaynağı Shpfy Order Line | 104 |
| `Location Id` | BigInteger |  | Shopify lokasyon kimliği | 105 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu; FlowField, SQL'de yok, kaynağı Shpfy Order Line | 106 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Refund Id` | [`Shpfy Refund Header`](#shpfy-refund-header) | Refund Id ile eşleşir |
| `Order Line Id` | [`Shpfy Order Line`](#shpfy-order-line) | Line Id ile eşleşir |

## Shpfy Refund Shipping Line

Geri ödenen kargo ücretleri

> Tablo numarası 30162. SQL adı: `[ŞİRKET ADI$Shpfy Refund Shipping Line$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Refund Id`, `Refund Shipping Line Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Refund Shipping Line Id` | BigInteger |  | İade edilen kargo satırı kimliği | 1 |
| `Refund Id` | BigInteger |  | Geri ödeme kimliği | 2 |
| `Title` | Text | 1024 | Başlık | 3 |
| `Subtotal Amount` | Decimal |  | Ara toplam | 4 |
| `Presentment Subtotal Amount` | Decimal |  | Ara toplam, müşteriye gösterilen para biriminde | 5 |
| `Tax Amount` | Decimal |  | Vergi tutarı | 6 |
| `Presentment Tax Amount` | Decimal |  | Vergi tutarı, müşteriye gösterilen para biriminde | 7 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Refund Id` | [`Shpfy Refund Header`](#shpfy-refund-header) | Refund Id ile eşleşir |

## Shpfy Return Header

Shopify iade başlıkları

> Tablo numarası 30147. SQL adı: `[ŞİRKET ADI$Shpfy Return Header$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Return Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Return Id` | BigInteger |  | İade kimliği | 1 |
| `Order Id` | BigInteger |  | Shopify sipariş kimliği | 2 |
| `Return No.` | Text | 30 | İade numarası | 3 |
| `Status` | Enum |  | Durum (0 İptal edildi, 1 Kapandı, 2 Reddetti, 3 Açık, 4 İstendi) | 4 |
| `Total Quantity` | Integer |  | Toplam miktar | 5 |
| `Decline Reason` | Enum |  | Ret nedeni (0 boş, 1 İadesiz satış, 2 Diğer, 3 İade süresi doldu) | 6 |
| `Decline Note` | Blob |  | Ret notu | 7 |
| `Shop Code` | Code | 20 | Mağaza kodu | 8 |
| `Discounted Total Amount` | Decimal |  | İskontolu toplam tutar; FlowField, SQL'de yok, kaynağı Shpfy Return Line | 12 |
| `Presentment Disc. Total Amt.` | Decimal |  | İskontolu toplam tutar, müşteriye gösterilen para biriminde; FlowField, SQL'de yok, kaynağı Shpfy Return Line | 13 |
| `Sell-to Customer No.` | Code | 20 | Siparişi veren müşteri numarası; FlowField, SQL'de yok, kaynağı Shpfy Order Header | 101 |
| `Bill-to Customer No.` | Code | 20 | Fatura kesilen müşteri numarası; FlowField, SQL'de yok, kaynağı Shpfy Order Header | 102 |
| `Sell-to Customer Name` | Text | 50 | Sipariş müşterisi: müşteri adı; FlowField, SQL'de yok, kaynağı Shpfy Order Header | 103 |
| `Bill-to Customer Name` | Text | 50 | Fatura müşterisi: müşteri adı; FlowField, SQL'de yok, kaynağı Shpfy Order Header | 104 |
| `Shopify Order No.` | Text | 50 | Shopify sipariş numarası; FlowField, SQL'de yok, kaynağı Shpfy Order Header | 105 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Order Id` | [`Shpfy Order Header`](#shpfy-order-header) | Shopify Order Id ile eşleşir |

## Shpfy Return Line

Shopify iade satırları

> Tablo numarası 30141. SQL adı: `[ŞİRKET ADI$Shpfy Return Line$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Return Line Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Return Line Id` | BigInteger |  | İade satırı kimliği | 1 |
| `Return Id` | BigInteger |  | İade kimliği | 2 |
| `Fulfillment Line Id` | BigInteger |  | Teslimat satırı kimliği | 3 |
| `Order Line Id` | BigInteger |  | Shopify sipariş satırı kimliği | 4 |
| `Quantity` | Integer |  | Miktar | 5 |
| `Return Reason` | Enum |  | İade nedeni (0 boş, 1 Renk, 2 Arızalı, 3 Tanıma uymuyor, 4 Diğer, 5 Beden büyük, 6 Beden küçük, 7 Tarz, 8 Bilinmiyor, 9 İstenmiyor, 10 Yanlış ürün) | 6 |
| `Return Reason Note` | Blob |  | İade nedeni notu | 7 |
| `Refundable Quantity` | Integer |  | Geri ödenebilir miktar | 8 |
| `Refunded Quantity` | Integer |  | Geri ödenen miktar | 9 |
| `Weight Unit` | Code | 20 | Ağırlık birimi | 10 |
| `Weight` | Decimal |  | Ağırlık | 11 |
| `Discounted Total Amount` | Decimal |  | İskontolu toplam tutar | 12 |
| `Presentment Disc. Total Amt.` | Decimal |  | İskontolu toplam tutar, müşteriye gösterilen para biriminde | 13 |
| `Customer Note` | Blob |  | Müşterinin notu | 14 |
| `Type` | Enum |  | Tür (0 Varsayılan, 1 Doğrulanmamış) | 15 |
| `Unit Price` | Decimal |  | Birim satış fiyatı | 16 |
| `Unit Price Currency` | Code | 10 | Birim fiyatın para birimi | 17 |
| `Return Reason Name` | Text | 100 | İade nedeninin adı | 18 |
| `Return Reason Handle` | Text | 100 | İade nedeninin Shopify kodu | 19 |
| `Item No.` | Code | 20 | Stok numarası; FlowField, SQL'de yok, kaynağı Shpfy Order Line | 101 |
| `Description` | Text | 100 | Açıklama; FlowField, SQL'de yok, kaynağı Shpfy Order Line | 102 |
| `Variant Code` | Code | 10 | Varyant kodu; FlowField, SQL'de yok, kaynağı Shpfy Order Line | 103 |
| `Location Id` | BigInteger |  | Shopify lokasyon kimliği | 104 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu; FlowField, SQL'de yok, kaynağı Shpfy Order Line | 105 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Return Id` | [`Shpfy Return Header`](#shpfy-return-header) | Return Id ile eşleşir |
| `Fulfillment Line Id` | [`Shpfy Fulfillment Line`](#shpfy-fulfillment-line) | Fulfillment Line Id ile eşleşir |
| `Order Line Id` | [`Shpfy Order Line`](#shpfy-order-line) | Line Id ile eşleşir |

## Shpfy Order Risk

Shopify'ın sipariş için risk değerlendirmesi

> Tablo numarası 30123. SQL adı: `[ŞİRKET ADI$Shpfy Order Risk$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Order Id`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Order Id` | BigInteger |  | Shopify sipariş kimliği | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Level` | Enum |  | Düzey (0 boş, 1 Düşük, 2 Orta, 3 Yüksek, 4 Bekliyor, 5 Yok) | 3 |
| `Message` | Text | 512 | İleti | 4 |
| `Provider` | Text | 512 | Değerlendirmeyi yapan | 6 |
| `Sentiment` | Enum |  | Değerlendirme (0 boş, 1 Olumsuz, 2 Nötr, 3 Olumlu) | 7 |

## Shpfy Order Attribute

Sipariş öznitelikleri

> Tablo numarası 30116. SQL adı: `[ŞİRKET ADI$Shpfy Order Attribute$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Order Id`, `Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Order Id` | BigInteger |  | Shopify sipariş kimliği | 1 |
| `Key` | Text | 100 | Öznitelik adı | 2 |
| `Attribute Value` | Text | 2048 | Öznitelik değeri | 4 |

## Shpfy Order Disc.Appl.

Siparişe uygulanan iskontolar

> Tablo numarası 30117. SQL adı: `[ŞİRKET ADI$Shpfy Order Disc_Appl_$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Order Id`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Order Id` | BigInteger |  | Shopify sipariş kimliği | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Type` | Text | 50 | Tür | 3 |
| `Code` | Text | 50 | Kod | 4 |
| `Allocation Method` | Enum |  | İskonto dağıtım yöntemi (0 Bütün satırlara dağıtılır, 1 Her satıra, 2 Tek satıra, 99 Bilinmiyor) | 5 |
| `Target Selection` | Enum |  | İskontonun uygulandığı satırlar (0 Hepsi, 1 Hak kazananlar, 3 Açıkça seçilenler, 99 Bilinmiyor) | 6 |
| `Target Type` | Enum |  | İskontonun uygulandığı öğe (2 Ürün satırı, 3 Kargo satırı, 99 Bilinmiyor) | 7 |
| `Value Type` | Enum |  | Değer türü (3 Sabit tutar, 4 Yüzde, 99 Bilinmiyor) | 8 |
| `Value` | Decimal |  | Değer | 9 |

## Shpfy Order Header

Shopify sipariş başlıkları

> Tablo numarası 30118. SQL adı: `[ŞİRKET ADI$Shpfy Order Header$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Shopify Order Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Shopify Order Id` | BigInteger |  | Shopify sipariş kimliği | 1 |
| `Email` | Text | 80 | E-posta | 2 |
| `Sell-to Address` | Text | 100 | Sipariş müşterisi: adres | 5 |
| `Sell-to Address 2` | Text | 100 | Sipariş müşterisi: adresin devamı | 6 |
| `Sell-to City` | Text | 50 | Sipariş müşterisi: il/ilçe | 7 |
| `Sell-to Post Code` | Text | 50 | Sipariş müşterisi: posta kodu | 8 |
| `Sell-to Country/Region Code` | Code | 20 | Sipariş müşterisi: ülke/bölge kodu | 9 |
| `Sell-to Country/Region Name` | Text | 50 | Sipariş müşterisi: ülke/bölge adı | 10 |
| `Phone No.` | Text | 50 | Telefon | 11 |
| `Gateway` | Text | 50 | Ödeme geçidi | 13 |
| `Sell-to First Name` | Text | 50 | Sipariş müşterisi: ad | 14 |
| `Sell-to Last Name` | Text | 50 | Sipariş müşterisi: soyadı | 15 |
| `Fully Paid` | Boolean |  | Tamamı ödendi | 22 |
| `Processing Method` | Enum |  | İşleme yöntemi (0 Ödeme sayfası, 1 Doğrudan, 2 Elle, 3 Dış ödeme sayfası, 4 Hızlı ödeme, 5 Ücretsiz, 99 Bilinmiyor) | 23 |
| `Checkout Id` | BigInteger |  | Ödeme adımı (checkout) kimliği | 24 |
| `Total Tip Received` | Decimal |  | Alınan toplam bahşiş | 26 |
| `Ship-to First Name` | Text | 50 | Sevk adresi: ad | 48 |
| `Ship-to Last Name` | Text | 50 | Sevk adresi: soyadı | 49 |
| `Ship-to Name` | Text | 50 | Sevk adresi: ad | 50 |
| `Ship-to Address` | Text | 100 | Sevk adresi: adres | 51 |
| `Ship-to Address 2` | Text | 100 | Sevk adresi: adresin devamı | 52 |
| `Ship-to City` | Text | 50 | Sevk adresi: il/ilçe | 53 |
| `Ship-to Post Code` | Text | 50 | Sevk adresi: posta kodu | 54 |
| `Ship-to Country/Region Code` | Code | 20 | Sevk adresi: ülke/bölge kodu | 55 |
| `Ship-to Country/Region Name` | Text | 50 | Sevk adresi: ülke/bölge adı | 56 |
| `Ship-to Latitude` | Decimal |  | Sevk adresi: enlem | 57 |
| `Ship-to Longitude` | Decimal |  | Sevk adresi: boylam | 58 |
| `Bill-to Name` | Text | 50 | Fatura müşterisi: ad | 60 |
| `Bill-to Address` | Text | 100 | Fatura müşterisi: adres | 61 |
| `Bill-to Address 2` | Text | 100 | Fatura müşterisi: adresin devamı | 62 |
| `Bill-to City` | Text | 50 | Fatura müşterisi: il/ilçe | 63 |
| `Bill-to Post Code` | Text | 50 | Fatura müşterisi: posta kodu | 64 |
| `Bill-to Country/Region Code` | Code | 20 | Fatura müşterisi: ülke/bölge kodu | 65 |
| `Bill-to Country/Region Name` | Text | 50 | Fatura müşterisi: ülke/bölge adı | 66 |
| `Test` | Boolean |  | Deneme ortamı | 67 |
| `Total Amount` | Decimal |  | Toplam tutar | 68 |
| `Subtotal Amount` | Decimal |  | Ara toplam | 69 |
| `Total Weight` | Decimal |  | Toplam ağırlık | 70 |
| `VAT Amount` | Decimal |  | KDV tutarı | 71 |
| `VAT Included` | Boolean |  | Fiyatlar KDV dahil | 72 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 73 |
| `Financial Status` | Enum |  | Ödeme durumu (0 boş, 1 Bekliyor, 2 Provizyon alındı, 3 Kısmen ödendi, 4 Ödendi, 5 Kısmen geri ödendi, 6 Geri ödendi, 7 İptal edildi, 8 Süresi doldu, 99 Bilinmiyor) | 74 |
| `Confirmed` | Boolean |  | Onaylandı | 75 |
| `Discount Amount` | Decimal |  | İskonto tutarı | 76 |
| `Total Items Amount` | Decimal |  | Ürünlerin toplam tutarı | 77 |
| `Fulfillment Status` | Enum |  | Teslimat durumu (0 boş, 2 Gönderildi, 3 Sürüyor, 4 Açık, 5 Gönderim bekliyor, 6 Stoka alındı, 7 Gönderilmedi, 8 Kısmen gönderildi, 9 Beklemede, 10 Zamanlandı, 11 İstek reddedildi) | 78 |
| `Cancelled At` | DateTime |  | İptal zamanı | 80 |
| `Cancel Reason` | Enum |  | İptal nedeni (0 boş, 1 Müşteri, 2 Dolandırıcılık, 3 Stok, 4 Diğer, 5 Personel, 6 Reddetti, 99 Bilinmiyor) | 81 |
| `Closed At` | DateTime |  | Kapanma zamanı | 82 |
| `Bill-to First Name` | Text | 50 | Fatura müşterisi: ad | 83 |
| `Bill-to Lastname` | Text | 50 | Fatura müşterisi: soyadı | 84 |
| `Processed At` | DateTime |  | İşlenme zamanı | 87 |
| `Shopify Order No.` | Text | 50 | Shopify sipariş numarası | 89 |
| `Order Status URL` | Text | 250 | Sipariş durumu bağlantısı | 90 |
| `Created At` | DateTime |  | Oluşturma zamanı | 91 |
| `Source Name` | Code | 20 | Siparişin geldiği kaynak | 92 |
| `Updated At` | DateTime |  | Shopify'daki son güncelleme zamanı | 93 |
| `Shipping Charges Amount` | Decimal |  | Kargo ücreti tutarı | 94 |
| `Document Date` | Date |  | Belge tarihi | 95 |
| `Sell-to County` | Text | 30 | Sipariş müşterisi: bölge/eyalet | 96 |
| `Bill-to County` | Text | 30 | Fatura müşterisi: bölge/eyalet | 97 |
| `Ship-to County` | Text | 30 | Sevk adresi: bölge/eyalet | 98 |
| `Customer Id` | BigInteger |  | Shopify müşteri kimliği | 99 |
| `Closed` | Boolean |  | Kapandı | 100 |
| `Channel Name` | Text | 100 | Satış kanalı adı | 102 |
| `App Name` | Text | 100 | Siparişi oluşturan uygulamanın adı | 103 |
| `Presentment Currency Code` | Code | 10 | Müşteriye gösterilen para birimi | 104 |
| `Unpaid` | Boolean |  | Ödenmedi | 105 |
| `Discount Code` | Code | 20 | İskonto kodu | 106 |
| `Discount Codes` | Text | 250 | İskonto kodları | 107 |
| `Refundable` | Boolean |  | Geri ödenebilir | 108 |
| `Presentment Total Amount` | Decimal |  | Toplam tutar, müşteriye gösterilen para biriminde | 109 |
| `Presentment Subtotal Amount` | Decimal |  | Ara toplam, müşteriye gösterilen para biriminde | 110 |
| `Presentment VAT Amount` | Decimal |  | KDV tutarı, müşteriye gösterilen para biriminde | 111 |
| `Presentment Discount Amount` | Decimal |  | İskonto tutarı, müşteriye gösterilen para biriminde | 112 |
| `Presentment Total Tip Received` | Decimal |  | Alınan toplam bahşiş, müşteriye gösterilen para biriminde | 113 |
| `Pres. Shipping Charges Amount` | Decimal |  | Kargo ücreti tutarı, müşteriye gösterilen para biriminde | 114 |
| `Edited` | Boolean |  | Sipariş sonradan değiştirildi | 115 |
| `Return Status` | Enum |  | İade durumu (0 boş, 1 İnceleme bitti, 2 Sürüyor, 3 İade yok, 4 İade edildi, 5 İade başarısız, 6 İade istendi) | 116 |
| `Company Id` | BigInteger |  | Shopify firma kimliği | 117 |
| `Company Main Contact Id` | BigInteger |  | Şirketin ana ilgili kişisinin kimliği | 118 |
| `Company Main Contact Email` | Text | 100 | Şirketin ana ilgili kişisinin e-postası | 119 |
| `Company Main Contact Phone No.` | Text | 50 | Şirketin ana ilgili kişisinin telefonu | 120 |
| `Company Main Contact Cust. Id` | BigInteger |  | Şirketin ana ilgili kişisinin müşteri kimliği | 121 |
| `B2B` | Boolean |  | Kurumsal sipariş (B2B) | 122 |
| `Current Total Amount` | Decimal |  | Güncel toplam tutar | 123 |
| `Current Total Items Quantity` | Integer |  | Güncel toplam ürün miktarı | 124 |
| `Line Items Redundancy Code` | Integer |  | Satırların denetim kodu | 125 |
| `PO Number` | Text | 512 | Müşterinin sipariş (PO) numarası | 126 |
| `Company Location Id` | BigInteger |  | Shopify firma konumu kimliği | 127 |
| `High Risk` | Boolean |  | Yüksek riskli; FlowField, SQL'de yok, kaynağı Shpfy Order Risk | 128 |
| `Due Date` | Date |  | Vade tarihi | 129 |
| `Pres. Payment Rounding Amount` | Decimal |  | Ödeme yuvarlama tutarı, müşteriye gösterilen para biriminde | 130 |
| `Payment Rounding Amount` | Decimal |  | Ödeme yuvarlama tutarı | 131 |
| `Pres. Refund Rounding Amount` | Decimal |  | Geri ödeme yuvarlama tutarı, müşteriye gösterilen para biriminde | 132 |
| `Refund Rounding Amount` | Decimal |  | Geri ödeme yuvarlama tutarı | 133 |
| `Channel Liable Taxes` | Boolean |  | Vergiden satış kanalı sorumlu; FlowField, SQL'de yok, kaynağı Shpfy Order Tax Line | 134 |
| `Use Shopify Order No.` | Boolean |  | Belge numarası Shopify sipariş numarası olsun | 135 |
| `Shop Code` | Code | 20 | Mağaza kodu | 500 |
| `Customer Templ. Code` | Code | 20 | Müşteri şablonu kodu | 502 |
| `Total Quantity of Items` | Decimal |  | Toplam ürün miktarı; FlowField, SQL'de yok, kaynağı Shpfy Order Line | 601 |
| `Number of Lines` | Integer |  | Satır sayısı; FlowField, SQL'de yok, kaynağı Shpfy Order Line | 602 |
| `Sell-to Customer No.` | Code | 20 | Siparişi veren müşteri numarası | 1000 |
| `Sales Order No.` | Code | 20 | Satış siparişi numarası | 1001 |
| `Has Error` | Boolean |  | Hata var | 1002 |
| `Error Message` | Text | 2048 | Hata iletisi | 1003 |
| `Processed` | Boolean |  | İşlendi | 1004 |
| `Sell-to Customer Name` | Text | 50 | Sipariş müşterisi: müşteri adı | 1005 |
| `Sales Invoice No.` | Code | 20 | Satış faturası numarası | 1006 |
| `Work Description` | Blob |  | İş açıklaması | 1007 |
| `Sell-to Customer Name 2` | Text | 50 | Sipariş müşterisi: müşteri adının devamı | 1008 |
| `Ship-to Name 2` | Text | 50 | Sevk adresi: adın devamı | 1009 |
| `Bill-to Name 2` | Text | 50 | Fatura müşterisi: adın devamı | 1010 |
| `Bill-to Customer No.` | Code | 20 | Fatura kesilen müşteri numarası | 1011 |
| `Shipping Method Code` | Code | 10 | Kargo yöntemi kodu | 1012 |
| `Payment Method Code` | Code | 10 | Ödeme yöntemi kodu | 1013 |
| `Sell-to Contact Name` | Text | 100 | Sipariş müşterisi: ilgili kişi adı | 1014 |
| `Bill-to Contact Name` | Text | 100 | Fatura müşterisi: ilgili kişi adı | 1015 |
| `Ship-to Contact Name` | Text | 100 | Sevk adresi: ilgili kişi adı | 1016 |
| `Sell-to Contact No.` | Code | 20 | Siparişi veren ilgili kişi numarası | 1017 |
| `Bill-to Contact No.` | Code | 20 | Fatura kesilen ilgili kişi numarası | 1018 |
| `Ship-to Contact No.` | Code | 20 | Sevk adresi: ilgili kişi numarası | 1019 |
| `Has Order State Error` | Boolean |  | Sipariş durumunda uyuşmazlık var | 1020 |
| `Shipping Agent Code` | Code | 10 | Nakliyeci kodu | 1021 |
| `Shipping Agent Service Code` | Code | 10 | Nakliyeci hizmet kodu | 1022 |
| `Retail Location Id` | BigInteger |  | Mağaza (fiziksel) kimliği | 1023 |
| `Retail Location Name` | Text | 250 | Mağaza (fiziksel) adı | 1024 |
| `Payment Terms Type` | Code | 20 | Ödeme koşulu türü | 1030 |
| `Payment Terms Name` | Text | 50 | Ödeme koşulu adı | 1040 |
| `Salesperson Code` | Code | 20 | Satış temsilcisi kodu | 1050 |
| `Processed Currency Handling` | Enum |  | İşlenirken kullanılan para birimi seçeneği (0 Mağaza para birimi, 1 Müşteriye gösterilen para birimi) | 1060 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 1070 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi | 1080 |
| `Tax Exempt` | Boolean |  | Vergiden muaf | 1090 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Shop Code` | [`Shpfy Shop`](#shpfy-shop) | Code ile eşleşir |
| `Customer Templ. Code` | [`Customer Templ.`](02-musteri.md#customer-templ) | Code ile eşleşir |
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Sales Order No.` | [`Sales Header`](05-satis.md#sales-header) | No. ile eşleşir |
| `Sales Invoice No.` | [`Sales Header`](05-satis.md#sales-header) | No. ile eşleşir |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Shipping Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Code ile eşleşir |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Code ile eşleşir |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Code ile eşleşir |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Code ile eşleşir; Shipping Agent Code = Shipping Agent Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |

## Shpfy Order Line

Shopify sipariş satırları

> Tablo numarası 30119. SQL adı: `[ŞİRKET ADI$Shpfy Order Line$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Shopify Order Id`, `Line Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Shopify Order Id` | BigInteger |  | Shopify sipariş kimliği | 1 |
| `Line Id` | BigInteger |  | Shopify satır kimliği | 2 |
| `Shopify Product Id` | BigInteger |  | Shopify ürün kimliği | 3 |
| `Description` | Text | 100 | Açıklama | 4 |
| `Quantity` | Decimal |  | Miktar | 5 |
| `Unit Price` | Decimal |  | Birim satış fiyatı | 6 |
| `Discount Amount` | Decimal |  | İskonto tutarı | 7 |
| `Shopify Variant Id` | BigInteger |  | Shopify varyant kimliği | 8 |
| `Variant Description` | Text | 50 | Varyant açıklaması | 9 |
| `Fulfillment Service` | Text | 100 | Teslimat hizmeti | 11 |
| `Taxable` | Boolean |  | Vergiye tabi | 12 |
| `Gift Card` | Boolean |  | Hediye kartı | 13 |
| `Product Exists` | Boolean |  | Ürün Shopify'da duruyor | 14 |
| `Fulfillable Quantity` | Decimal |  | Teslim edilebilir miktar | 15 |
| `Tip` | Boolean |  | Bahşiş satırı | 16 |
| `Location Id` | BigInteger |  | Shopify lokasyon kimliği | 17 |
| `Presentment Unit Price` | Decimal |  | Birim satış fiyatı, müşteriye gösterilen para biriminde | 18 |
| `Presentment Discount Amount` | Decimal |  | İskonto tutarı, müşteriye gösterilen para biriminde | 19 |
| `Delivery Method Type` | Enum |  | Teslim yöntemi (0 boş, 1 Yerel, 2 Yok, 3 Teslim alma, 4 Mağazadan, 5 Kargo, 6 Teslim noktası) | 20 |
| `Weight` | Decimal |  | Ağırlık | 21 |
| `Is Exchange Item` | Boolean |  | Değişim ürünü mü | 22 |
| `Item No.` | Code | 20 | Stok numarası | 1000 |
| `Variant Code` | Code | 10 | Varyant kodu | 1001 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 1002 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |

## Shpfy Order Line Attribute

Sipariş satırı öznitelikleri

> Tablo numarası 30149. SQL adı: `[ŞİRKET ADI$Shpfy Order Line Attribute$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Order Id`, `Order Line Id`, `Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Order Id` | BigInteger |  | Shopify sipariş kimliği | 1 |
| `Order Line Id` | Guid |  | Sipariş satır kaydının SystemId değeri | 2 |
| `Key` | Text | 100 | Öznitelik adı | 3 |
| `Value` | Text | 250 | Değer | 4 |

## Shpfy Order Payment Gateway

Siparişte kullanılan ödeme geçitleri

> Tablo numarası 30120. SQL adı: `[ŞİRKET ADI$Shpfy Order Payment Gateway$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Order Id`, `Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Order Id` | BigInteger |  | Shopify sipariş kimliği | 1 |
| `Name` | Code | 50 | Ad | 2 |

## Shpfy Order Tax Line

Siparişin vergi satırları

> Tablo numarası 30122. SQL adı: `[ŞİRKET ADI$Shpfy Order Tax Line$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Parent Id`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Parent Id` | BigInteger |  | Üst kaydın Shopify kimliği | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Title` | Code | 100 | Vergi adı | 3 |
| `Rate` | Decimal |  | Vergi oranı (kesir) | 4 |
| `Amount` | Decimal |  | Tutar | 5 |
| `Presentment Amount` | Decimal |  | Tutar, müşteriye gösterilen para biriminde | 7 |
| `Rate %` | Decimal |  | Vergi oranı (%) | 8 |
| `Channel Liable` | Boolean |  | Satış kanalı sorumlu | 9 |

## Shpfy Orders to Import

İçe alınmayı bekleyen siparişler

> Tablo numarası 30121. SQL adı: `[ŞİRKET ADI$Shpfy Orders to Import$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Shop Id` | Integer |  | Mağaza kimliği | 2 |
| `Shop Code` | Code | 20 | Mağaza kodu | 3 |
| `Id` | BigInteger |  | Shopify kimliği | 4 |
| `Order No.` | Text | 50 | Sipariş numarası | 5 |
| `Created At` | DateTime |  | Oluşturma zamanı | 6 |
| `Updated At` | DateTime |  | Shopify'daki son güncelleme zamanı | 7 |
| `Test` | Boolean |  | Deneme ortamı | 8 |
| `Confirmed` | Boolean |  | Onaylandı | 9 |
| `Fully Paid` | Boolean |  | Tamamı ödendi | 10 |
| `Unpaid` | Boolean |  | Ödenmedi | 11 |
| `Financial Status` | Enum |  | Ödeme durumu (0 boş, 1 Bekliyor, 2 Provizyon alındı, 3 Kısmen ödendi, 4 Ödendi, 5 Kısmen geri ödendi, 6 Geri ödendi, 7 İptal edildi, 8 Süresi doldu, 99 Bilinmiyor) | 13 |
| `Fulfillment Status` | Enum |  | Teslimat durumu (0 boş, 2 Gönderildi, 3 Sürüyor, 4 Açık, 5 Gönderim bekliyor, 6 Stoka alındı, 7 Gönderilmedi, 8 Kısmen gönderildi, 9 Beklemede, 10 Zamanlandı, 11 İstek reddedildi) | 14 |
| `Order Amount` | Decimal |  | Sipariş tutarı | 15 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 16 |
| `Total Quantity of Items` | Integer |  | Toplam ürün miktarı | 17 |
| `Number of Order Lines` | Integer |  | Sipariş satırı sayısı | 18 |
| `Tags` | Text | 2048 | Etiketler | 19 |
| `Attribute Key Filter` | Text | 100 | Öznitelik adı süzgeci; FlowFilter, SQL'de yok | 20 |
| `Attribute Key Exists` | Boolean |  | Öznitelik var; FlowField, SQL'de yok, kaynağı Shpfy Order Attribute | 21 |
| `Channel Name` | Text | 100 | Satış kanalı adı | 22 |
| `Purchasing Entity` | Enum |  | Satın alan taraf (0 boş, 1 Müşteri, 2 Şirket) | 23 |
| `High Risk` | Boolean |  | Yüksek riskli | 24 |
| `Sell-to Country/Region Code` | Code | 20 | Sipariş müşterisi: ülke/bölge kodu | 25 |
| `Ship-to Country/Region Code` | Code | 20 | Sevk adresi: ülke/bölge kodu | 26 |
| `Bill-to Country/Region Code` | Code | 20 | Fatura müşterisi: ülke/bölge kodu | 27 |
| `VAT Amount` | Decimal |  | KDV tutarı | 28 |
| `Presentment VAT Amount` | Decimal |  | KDV tutarı, müşteriye gösterilen para biriminde | 29 |
| `Channel Liable Taxes` | Boolean |  | Vergiden satış kanalı sorumlu | 30 |
| `Import Action` | Enum |  | İçe alma işlemi (0 Yeni, 1 Güncelle) | 100 |
| `Has Error` | Boolean |  | Hata var | 102 |
| `Error Message` | Blob |  | Hata iletisi | 103 |
| `Error Call Stack` | Blob |  | Hata çağrı yığını | 104 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Shop Code` | [`Shpfy Shop`](#shpfy-shop) | Code ile eşleşir; Shop Id = Shop Id |
| `Channel Name` | [`Shpfy Sales Channel`](#shpfy-sales-channel) | Name ile eşleşir; Shop Code = Shop Code |

## Shpfy Dispute

Shopify Payments ödeme itirazları

> Tablo numarası 30155. SQL adı: `[ŞİRKET ADI$Shpfy Dispute$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Id` | BigInteger |  | Shopify kimliği | 1 |
| `Source Order Id` | BigInteger |  | İtiraz edilen siparişin kimliği | 2 |
| `Type` | Enum |  | Tür (0 Bilinmiyor, 1 Bilgi talebi, 2 Ters ibraz) | 3 |
| `Currency` | Code | 10 | Para birimi | 4 |
| `Amount` | Decimal |  | Tutar | 5 |
| `Reason` | Enum |  | Neden (0 Bilinmiyor, 1 Banka işleyemiyor, 2 Alacak işlenmedi, 3 Müşteri başlattı, 4 Borç yetkisiz, 5 Mükerrer, 6 Sahte işlem, 7 Genel, 8 Hesap bilgisi yanlış, 9 Bakiye yetersiz, 10 Ürün ulaşmadı, 11 Ürün kabul edilmedi, 12 Abonelik iptal edildi, 13 Tanınmayan işlem) | 6 |
| `Network Reason Code` | Text | 100 | Kart ağının neden kodu | 7 |
| `Status` | Enum |  | Durum (0 Bilinmiyor, 1 Yanıt gerekiyor, 2 İnceleniyor, 3 Tutar iade edildi, 4 Kabul edildi, 5 Kazanıldı, 6 Kaybedildi) | 8 |
| `Evidence Due By` | DateTime |  | Kanıt için son tarih | 9 |
| `Evidence Sent On` | DateTime |  | Kanıtın gönderilme zamanı | 10 |
| `Finalized On` | DateTime |  | Kesinleşme zamanı | 11 |
| `Shop Code` | Code | 20 | Mağaza kodu | 101 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Source Order Id` | [`Shpfy Order Header`](#shpfy-order-header) | Shopify Order Id ile eşleşir |
| `Shop Code` | [`Shpfy Shop`](#shpfy-shop) | Code ile eşleşir |

## Shpfy Payment Terms

Shopify ödeme koşullarının eşlemesi

> Tablo numarası 30158. SQL adı: `[ŞİRKET ADI$Shpfy Payment Terms$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Shop Code`, `Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Shop Code` | Code | 20 | Mağaza kodu | 1 |
| `Id` | BigInteger |  | Shopify kimliği | 2 |
| `Name` | Text | 50 | Ad | 20 |
| `Due In Days` | Integer |  | Vade (gün) | 30 |
| `Description` | Text | 50 | Açıklama | 40 |
| `Type` | Code | 20 | Tür | 50 |
| `Is Primary` | Boolean |  | Ana lokasyon | 60 |
| `Payment Terms Code` | Code | 10 | Ödeme koşulu kodu | 70 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Shop Code` | [`Shpfy Shop`](#shpfy-shop) | Code ile eşleşir |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Code ile eşleşir |

## Shpfy Payment Transaction

Shopify Payments hesap hareketleri

> Tablo numarası 30124. SQL adı: `[ŞİRKET ADI$Shpfy Payment Transaction$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Id` | BigInteger |  | Shopify kimliği | 1 |
| `Type` | Enum |  | Tür | 2 |
| `Test` | Boolean |  | Deneme ortamı | 3 |
| `Payout Id` | BigInteger |  | Aktarım (payout) kimliği | 4 |
| `Currency` | Code | 10 | Para birimi | 5 |
| `Amount` | Decimal |  | Tutar | 6 |
| `Fee` | Decimal |  | Kesilen ücret | 7 |
| `Net Amount` | Decimal |  | Net tutar | 8 |
| `Source Id` | BigInteger |  | Kaynak kaydın Shopify kimliği | 9 |
| `Source Type` | Enum |  | Kaynak türü | 10 |
| `Source Order Transaction Id` | BigInteger |  | Kaynak ödeme işleminin kimliği | 11 |
| `Source Order Id` | BigInteger |  | İtiraz edilen siparişin kimliği | 12 |
| `Processed At` | DateTime |  | İşlenme zamanı | 13 |
| `Shop Code` | Code | 20 | Mağaza kodu | 101 |
| `Invoice No.` | Code | 20 | Fatura numarası; FlowField, SQL'de yok, kaynağı Sales Invoice Header | 102 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Shop Code` | [`Shpfy Shop`](#shpfy-shop) | Code ile eşleşir |

## Shpfy Payout

Shopify'ın banka hesabına yaptığı aktarımlar

> Tablo numarası 30125. SQL adı: `[ŞİRKET ADI$Shpfy Payout$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Id` | BigInteger |  | Shopify kimliği | 1 |
| `Status` | Enum |  | Durum (0 Bilinmiyor, 1 Zamanlandı, 2 Yolda, 3 Ödendi, 4 Başarısız, 5 İptal edildi) | 2 |
| `Date` | Date |  | Tarih | 3 |
| `Currency` | Code | 10 | Para birimi | 4 |
| `Amount` | Decimal |  | Tutar | 5 |
| `Adjustments Fee Amount` | Decimal |  | Düzeltmelerin ücreti | 6 |
| `Adjustments Gross Amount` | Decimal |  | Düzeltmelerin brüt tutarı | 7 |
| `Charges Fee Amount` | Decimal |  | Tahsilatların ücreti | 8 |
| `Charges Gross Amount` | Decimal |  | Tahsilatların brüt tutarı | 9 |
| `Refunds Fee Amount` | Decimal |  | Geri ödemelerin ücreti | 10 |
| `Refunds Gross Amount` | Decimal |  | Geri ödemelerin brüt tutarı | 11 |
| `Reserved Funds Fee Amount` | Decimal |  | Ayrılan tutarın ücreti | 12 |
| `Reserved Funds Gross Amount` | Decimal |  | Ayrılan brüt tutar | 13 |
| `Retried Payouts Fee Amount` | Decimal |  | Yeniden denenen aktarımların ücreti | 14 |
| `Retried Payouts Gross Amount` | Decimal |  | Yeniden denenen aktarımların brüt tutarı | 15 |
| `External Trace Id` | Text | 250 | Banka izleme numarası | 16 |
| `Shop Code` | Code | 20 | Mağaza kodu | 101 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Shop Code` | [`Shpfy Shop`](#shpfy-shop) | Code ile eşleşir |

## Shpfy Inventory Item

Shopify stok öğeleri (maliyet, menşe, GTİP)

> Tablo numarası 30126. SQL adı: `[ŞİRKET ADI$Shpfy Inventory Item$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Id` | BigInteger |  | Shopify kimliği | 1 |
| `Variant Id` | BigInteger |  | Shopify varyant kimliği | 2 |
| `Country/Region of Origin` | Text | 50 | Menşe ülke/bölge | 3 |
| `Create At` | DateTime |  | Oluşturma zamanı | 4 |
| `History URL` | Text | 250 | Stok geçmişi bağlantısı | 5 |
| `Province of Origin` | Text | 50 | Menşe bölge/eyalet | 6 |
| `Requires Shipping` | Boolean |  | Sevkiyat gerekir | 7 |
| `Tracked` | Boolean |  | Stoku takip ediliyor | 8 |
| `Tracked Editable` | Boolean |  | Stok takibi değiştirilebilir | 9 |
| `Tracked Reason` | Text | 100 | Stok takibinin değiştirilememe nedeni | 10 |
| `Unit Cost` | Decimal |  | Birim maliyet | 11 |
| `Updated At` | DateTime |  | Shopify'daki son güncelleme zamanı | 12 |

## Shpfy Product

Shopify ürünleri

> Tablo numarası 30127. SQL adı: `[ŞİRKET ADI$Shpfy Product$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Id` | BigInteger |  | Shopify kimliği | 1 |
| `Created At` | DateTime |  | Oluşturma zamanı | 2 |
| `Updated At` | DateTime |  | Shopify'daki son güncelleme zamanı | 3 |
| `Has Variants` | Boolean |  | Birden çok varyantı var | 4 |
| `Description` | Text | 250 | Açıklama | 5 |
| `Description as HTML` | Blob |  | HTML açıklama | 6 |
| `Preview URL` | Text | 250 | Önizleme bağlantısı | 7 |
| `URL` | Text | 250 | Web adresi | 8 |
| `Product Type` | Text | 50 | Ürün türü | 9 |
| `SEO Description` | Text | 250 | Arama motoru açıklaması | 10 |
| `SEO Title` | Text | 100 | Arama motoru başlığı | 11 |
| `Title` | Text | 100 | Ürün adı | 12 |
| `Vendor` | Text | 100 | Ürünün satıcısı (marka) | 13 |
| `Image Id` | BigInteger |  | Shopify resim (medya) kimliği | 14 |
| `Status` | Enum |  | Durum (0 Etkin, 1 Arşivlenmiş, 2 Taslak, 3 Listelenmeyen) | 15 |
| `Shop Code` | Code | 20 | Mağaza kodu | 100 |
| `Item SystemId` | Guid |  | Stok kartının SystemId değeri | 101 |
| `Last Updated by BC` | DateTime |  | Business Central'ın son güncelleme zamanı | 102 |
| `Item No.` | Code | 20 | Stok numarası; FlowField, SQL'de yok, kaynağı Item | 103 |
| `Image Hash` | Integer |  | Resmin özet değeri | 104 |
| `Tags Hash` | Integer |  | Etiketlerin özet değeri | 105 |
| `Description Html Hash` | Integer |  | Açıklamanın özet değeri | 106 |
| `Has Error` | Boolean |  | Hata var | 107 |
| `Error Message` | Text | 2048 | Hata iletisi | 108 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Shop Code` | [`Shpfy Shop`](#shpfy-shop) | Code ile eşleşir |

## Shpfy Product Collection

Shopify ürün koleksiyonları

> Tablo numarası 30163. SQL adı: `[ŞİRKET ADI$Shpfy Product Collection$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Id` | BigInteger |  | Shopify kimliği | 1 |
| `Name` | Text | 100 | Ad | 2 |
| `Shop Code` | Code | 20 | Mağaza kodu | 3 |
| `Default` | Boolean |  | Varsayılan | 4 |
| `Item Filter` | Blob |  | Stok süzgeci | 5 |

## Shpfy Sales Channel

Shopify satış kanalları

> Tablo numarası 30160. SQL adı: `[ŞİRKET ADI$Shpfy Sales Channel$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Id` | BigInteger |  | Shopify kimliği | 1 |
| `Name` | Text | 100 | Ad | 2 |
| `Shop Code` | Code | 20 | Mağaza kodu | 3 |
| `Use for publication` | Boolean |  | Yayımlamada kullan | 4 |
| `Default` | Boolean |  | Varsayılan | 5 |

## Shpfy Shop Collection Map

Koleksiyon ile stok grubu eşlemesi

> Tablo numarası 30128. SQL adı: `[ŞİRKET ADI$Shpfy Shop Collection Map$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Id` | Integer |  | Kayıt numarası | 1 |
| `Shop Code` | Code | 20 | Mağaza kodu | 2 |
| `Product Collection` | Option |  | Ürün koleksiyonu (0 boş, 1 Vergi grubu, 2 KDV ürün muhasebe grubu) | 3 |
| `Product Group Code` | Code | 20 | Ürün grubu kodu | 4 |
| `Collection Id` | BigInteger |  | Koleksiyon kimliği | 5 |
| `Collection Name` | Text | 250 | Koleksiyon adı | 6 |
| `Default for Export` | Boolean |  | Dışa aktarmada varsayılan | 8 |
| `Version` | BigInteger |  | Shopify sürüm değeri | 9 |
| `Item Templ. Code` | Code | 20 | Stok şablonu kodu | 10 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Shop Code` | [`Shpfy Shop`](#shpfy-shop) | Code ile eşleşir |
| `Product Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Code ile eşleşir; Product Collection = Tax Group iken |
| `Product Group Code` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Code ile eşleşir; Product Collection = VAT Prod. Posting Group iken |
| `Item Templ. Code` | [`Item Templ.`](08-stok.md#item-templ) | Code ile eşleşir |

## Shpfy Variant

Shopify ürün varyantları

> Tablo numarası 30129. SQL adı: `[ŞİRKET ADI$Shpfy Variant$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Id` | BigInteger |  | Shopify kimliği | 1 |
| `Product Id` | BigInteger |  | Shopify ürün kimliği | 2 |
| `Created At` | DateTime |  | Oluşturma zamanı | 3 |
| `Updated At` | DateTime |  | Shopify'daki son güncelleme zamanı | 4 |
| `Available For Sales` | Boolean |  | Satışa açık | 5 |
| `Barcode` | Text | 50 | Barkod | 6 |
| `Compare at Price` | Decimal |  | Karşılaştırma (eski) fiyatı | 7 |
| `Display Name` | Text | 250 | Görünen ad | 8 |
| `Inventory Policy` | Enum |  | Stok bitince satış kuralı (0 Satışı durdur, 1 Devam) | 9 |
| `Position` | Integer |  | Sıra | 10 |
| `Price` | Decimal |  | Fiyat | 11 |
| `SKU` | Text | 50 | SKU (stok kodu) | 12 |
| `Tax Code` | Code | 20 | Vergi kodu; kaldırılacak | 13 |
| `Taxable` | Boolean |  | Vergiye tabi | 14 |
| `Title` | Text | 100 | Varyant adı | 15 |
| `Weight` | Decimal |  | Ağırlık | 16 |
| `Option 1 Name` | Text | 50 | 1. seçeneğin adı | 17 |
| `Option 1 Value` | Text | 50 | 1. seçeneğin değeri | 18 |
| `Option 2 Name` | Text | 50 | 2. seçeneğin adı | 19 |
| `Option 2 Value` | Text | 50 | 2. seçeneğin değeri | 20 |
| `Option 3 Name` | Text | 50 | 3. seçeneğin adı | 21 |
| `Option 3 Value` | Text | 50 | 3. seçeneğin değeri | 22 |
| `Unit Cost` | Decimal |  | Birim maliyet | 23 |
| `Image Id` | BigInteger |  | Shopify resim (medya) kimliği | 24 |
| `Shop Code` | Code | 20 | Mağaza kodu | 100 |
| `Item SystemId` | Guid |  | Stok kartının SystemId değeri | 101 |
| `Item Variant SystemId` | Guid |  | Stok varyantının SystemId değeri | 102 |
| `Last Updated by BC` | DateTime |  | Business Central'ın son güncelleme zamanı | 103 |
| `Item No.` | Code | 20 | Stok numarası; FlowField, SQL'de yok, kaynağı Item | 104 |
| `Variant Code` | Code | 10 | Varyant kodu; FlowField, SQL'de yok, kaynağı Item Variant | 105 |
| `UoM Option Id` | Integer |  | Ölçü birimi olan seçeneğin sırası | 106 |
| `Mapped By Item` | Boolean |  | Stok kartıyla eşlendi | 107 |
| `Image Hash` | Integer |  | Resmin özet değeri | 108 |
| `Tariff No.` | Code | 20 | Gümrük tarife numarası | 109 |
| `Country/Region of Origin Code` | Code | 10 | Menşe ülke/bölge kodu | 110 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Shop Code` | [`Shpfy Shop`](#shpfy-shop) | Code ile eşleşir |

## Shpfy Order Shipping Charges

Siparişin kargo ücretleri

> Tablo numarası 30130. SQL adı: `[ŞİRKET ADI$Shpfy Order Shipping Charges$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Shopify Shipping Line Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Shopify Shipping Line Id` | BigInteger |  | Shopify kargo satırı kimliği | 1 |
| `Shopify Order Id` | BigInteger |  | Shopify sipariş kimliği | 2 |
| `Title` | Text | 50 | Kargo seçeneğinin adı | 3 |
| `Amount` | Decimal |  | Tutar | 4 |
| `Source` | Code | 30 | Kaynak | 5 |
| `Code` | Code | 50 | Kod | 6 |
| `Discount Amount` | Decimal |  | İskonto tutarı | 7 |
| `Presentment Amount` | Decimal |  | Tutar, müşteriye gösterilen para biriminde | 8 |
| `Presentment Discount Amount` | Decimal |  | İskonto tutarı, müşteriye gösterilen para biriminde | 9 |
| `Code Value` | Text | 2048 | Kod değeri | 10 |

## Shpfy Shipment Method Mapping

Shopify kargo yöntemi ile teslim şeklinin eşlemesi

> Tablo numarası 30131. SQL adı: `[ŞİRKET ADI$Shpfy Shipment Method Mapping$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Shop Code`, `Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Shop Code` | Code | 20 | Mağaza kodu | 1 |
| `Name` | Text | 50 | Ad | 2 |
| `Shipment Method Code` | Code | 10 | Teslim şekli kodu | 3 |
| `Shipping Charges Type` | Enum |  | Kargo ücretinin satır türü (0 boş, 1 Ana hesap, 2 Stok, 3 Kaynak, 4 Duran varlık, 5 Ek maliyet, 10 Dağıtım hesabı, 8000 Abonelik) | 4 |
| `Shipping Charges No.` | Code | 20 | Kargo ücretinin hesap veya stok numarası | 5 |
| `Shipping Agent Code` | Code | 10 | Nakliyeci kodu | 6 |
| `Shipping Agent Service Code` | Code | 10 | Nakliyeci hizmet kodu | 7 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Shop Code` | [`Shpfy Shop`](#shpfy-shop) | Code ile eşleşir |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Code ile eşleşir |
| `Shipping Charges No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Shipping Charges Type = G/L Account iken |
| `Shipping Charges No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Shipping Charges Type = Item iken |
| `Shipping Charges No.` | [`Item Charge`](08-stok.md#item-charge) | No. ile eşleşir; Shipping Charges Type = Charge (Item) iken |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Code ile eşleşir |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Code ile eşleşir; Shipping Agent Code = Shipping Agent Code |

## Shpfy Staff Member

Shopify mağaza çalışanları ve eşlenen satış temsilcileri

> Tablo numarası 30136. SQL adı: `[ŞİRKET ADI$Shpfy Staff Member$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Shop Code`, `Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Shop Code` | Code | 20 | Mağaza kodu | 1 |
| `Id` | BigInteger |  | Shopify kimliği | 2 |
| `Account Type` | Enum |  | Hesap türü (0 boş, 1 Ortak çalışan, 2 Ortak ekip üyesi, 3 Davet edildi, 4 Davet edilen mağaza sahibi, 5 Normal, 6 İstendi, 7 Kısıtlı, 8 SAML) | 3 |
| `Active` | Boolean |  | Etkin | 4 |
| `Email` | Text | 100 | E-posta | 5 |
| `Exists` | Boolean |  | Shopify'da duruyor | 6 |
| `First Name` | Text | 100 | Ad | 7 |
| `Initials` | Text | 10 | Baş harfler | 8 |
| `Shop Owner` | Boolean |  | Mağaza sahibi | 9 |
| `Last Name` | Text | 100 | Soyadı | 10 |
| `Locale` | Text | 5 | Dil ayarı | 11 |
| `Name` | Text | 100 | Ad | 12 |
| `Phone` | Text | 20 | Telefon | 13 |
| `Salesperson Code` | Code | 20 | Satış temsilcisi kodu | 14 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Shop Code` | [`Shpfy Shop`](#shpfy-shop) | Code ile eşleşir |
| `Salesperson Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Code ile eşleşir |

## Shpfy Credit Card Company

Ödemelerde görülen kredi kartı şirketleri

> Tablo numarası 30132. SQL adı: `[ŞİRKET ADI$Shpfy Credit Card Company$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Name` | Text | 50 | Ad | 1 |

## Shpfy Order Transaction

Siparişin ödeme işlemleri

> Tablo numarası 30133. SQL adı: `[ŞİRKET ADI$Shpfy Order Transaction$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Shopify Transaction Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Shopify Transaction Id` | BigInteger |  | Shopify ödeme işlemi kimliği | 1 |
| `Shopify Order Id` | BigInteger |  | Shopify sipariş kimliği | 2 |
| `Amount` | Decimal |  | Tutar | 3 |
| `Type` | Enum |  | Tür (0 boş, 1 Provizyon, 2 Tahsilat, 3 Satış, 4 İptal, 5 Geri ödeme) | 4 |
| `Gateway` | Text | 30 | Ödeme geçidi | 5 |
| `Status` | Enum |  | Durum (0 boş, 1 Bekliyor, 2 Başarısız, 3 Başarılı, 4 Hata, 5 Yanıt bekleniyor, 6 Bilinmiyor) | 6 |
| `Message` | Text | 250 | İleti | 7 |
| `Created At` | DateTime |  | Oluşturma zamanı | 8 |
| `Test` | Boolean |  | Deneme ortamı | 9 |
| `Authorization` | Code | 50 | Yetkilendirme kodu | 10 |
| `Currency` | Code | 20 | Para birimi | 11 |
| `Presentment Currency` | Code | 20 | Müşteriye gösterilen para birimi | 12 |
| `Presentment Amount` | Decimal |  | Tutar, müşteriye gösterilen para biriminde | 13 |
| `Gift Card Id` | BigInteger |  | Hediye kartı kimliği | 14 |
| `Credit Card Bin` | Code | 10 | Kredi kartının ilk haneleri | 16 |
| `AVS Result Code` | Code | 1 | Adres doğrulama sonucu kodu | 17 |
| `CVV Result Code` | Code | 1 | Güvenlik kodu doğrulama sonucu | 18 |
| `Credit Card Number` | Text | 30 | Maskelenmiş kredi kartı numarası | 19 |
| `Credit Card Company` | Text | 50 | Kredi kartı şirketi | 20 |
| `Parent Id` | BigInteger |  | Üst kaydın Shopify kimliği | 21 |
| `Error Code` | Text | 30 | Hata kodu | 22 |
| `Payment Id` | Text | 250 | Ödeme kimliği | 23 |
| `Rounding Amount` | Decimal |  | Yuvarlama tutarı | 24 |
| `Rounding Currency` | Code | 20 | Yuvarlama para birimi | 25 |
| `Refund Id` | BigInteger |  | Geri ödeme kimliği | 26 |
| `Presentment Rounding Amount` | Decimal |  | Yuvarlama tutarı, müşteriye gösterilen para biriminde | 27 |
| `Presentment Rounding Currency` | Code | 20 | Müşteriye gösterilen yuvarlama para birimi | 28 |
| `Sales Document No.` | Code | 20 | Satış belgesi numarası; FlowField, SQL'de yok, kaynağı Sales Header | 101 |
| `Posted Invoice No.` | Code | 20 | Kaydedilmiş fatura numarası; FlowField, SQL'de yok, kaynağı Sales Invoice Header | 102 |
| `Shop Code` | Code | 20 | Mağaza kodu; FlowField, SQL'de yok, kaynağı Shpfy Order Header; kaldırılacak | 103 |
| `Payment Method` | Code | 10 | Ödeme yöntemi; FlowField, SQL'de yok, kaynağı Shpfy Payment Method Mapping | 104 |
| `Used` | Boolean |  | Kullanıldı; FlowField, SQL'de yok, kaynağı Cust. Ledger Entry | 106 |
| `Manual Payment Gateway` | Boolean |  | Elle ödeme geçidi | 107 |
| `Shop` | Code | 20 | Mağaza | 108 |
| `Shpfy Order No.` | Text | 50 | Shopify sipariş numarası; FlowField, SQL'de yok, kaynağı Shpfy Order Header | 109 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Parent Id` | [`Shpfy Order Transaction`](#shpfy-order-transaction) | Shopify Transaction Id ile eşleşir |
| `Shop` | [`Shpfy Shop`](#shpfy-shop) | Code ile eşleşir |

## Shpfy Payment Method Mapping

Shopify ödeme geçidi ile ödeme yönteminin eşlemesi

> Tablo numarası 30134. SQL adı: `[ŞİRKET ADI$Shpfy Payment Method Mapping$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Shop Code`, `Gateway`, `Credit Card Company`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Shop Code` | Code | 20 | Mağaza kodu | 1 |
| `Gateway` | Text | 30 | Ödeme geçidi | 2 |
| `Credit Card Company` | Text | 30 | Kredi kartı şirketi | 3 |
| `Payment Method Code` | Code | 10 | Ödeme yöntemi kodu | 4 |
| `Manual Payment Gateway` | Boolean |  | Elle ödeme geçidi | 6 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Shop Code` | [`Shpfy Shop`](#shpfy-shop) | Code ile eşleşir |
| `Gateway` | [`Shpfy Transaction Gateway`](#shpfy-transaction-gateway) | Name ile eşleşir |
| `Credit Card Company` | [`Shpfy Credit Card Company`](#shpfy-credit-card-company) | Name ile eşleşir |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Code ile eşleşir |

## Shpfy Transaction Gateway

Ödemelerde görülen ödeme geçitleri

> Tablo numarası 30135. SQL adı: `[ŞİRKET ADI$Shpfy Transaction Gateway$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Name` | Text | 30 | Ad | 1 |

## Shpfy Language

Mağazada açık diller

> Tablo numarası 30156. SQL adı: `[ŞİRKET ADI$Shpfy Language$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Shop Code`, `Locale`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Shop Code` | Code | 20 | Mağaza kodu | 1 |
| `Locale` | Text | 2 | Dil ayarı | 2 |
| `Sync Translations` | Boolean |  | Çevirileri eşitle | 3 |
| `Language Code` | Code | 10 | Dil kodu | 4 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Shop Code` | [`Shpfy Shop`](#shpfy-shop) | Code ile eşleşir |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |

## Shpfy Translation

Ürün metinlerinin çevirileri

> Tablo numarası 30157. SQL adı: `[ŞİRKET ADI$Shpfy Translation$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector uygulaması).

**Birincil anahtar:** `Resource Type`, `Resource ID`, `Locale`, `Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Resource Type` | Enum |  | Çevrilen öğenin türü | 1 |
| `Resource ID` | BigInteger |  | Shopify kaynak kimliği | 2 |
| `Locale` | Text | 2 | Dil ayarı | 3 |
| `Name` | Text | 100 | Ad | 4 |
| `Value` | Blob |  | Değer | 5 |
| `Transl. Content Digest` | Text | 100 | Çevrilen içeriğin özet değeri | 6 |
