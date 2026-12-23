# NAV'dan Business Central'a Neler Değişti?

[← Ana sayfa](../README.md)

Business Central, Navision'ın (NAV) devamıdır. Ana tabloların adları ve numaraları büyük ölçüde aynı kaldı: `Customer` hâlâ 18, `G/L Entry` hâlâ 17. NAV için yazılmış bir sorgunun çoğunu tablo adını değiştirerek kullanabilirsiniz.

## En önemli fark: SQL'deki tablo adı

| | NAV, Business Central 14 | Business Central 15 ve sonrası |
|---|---|---|
| Tablo adı | `[ŞİRKET ADI$Customer]` | `[ŞİRKET ADI$Customer$437dbf0e-84ff-417a-965d-ed2bb9650972]` |
| Ek alanlar | Tablonun içinde | Eklenti olarak; yeri sürüme göre değişir ([ayrıntı](tablolar.md#sqldeki-tablo-ve-alan-adları)) |
| Geliştirme dili | C/AL, tablo doğrudan değiştirilir | AL, standart tabloya eklentiyle alan eklenir |
| Bulut | Yok | Var, orada SQL erişimi yoktur |

[Arama sayfasında](https://denizcankelle.github.io/dynamics.bc.tablo.rehberi/) sürüm seçimini NAV yaparsanız hazır sorgular NAV adlarıyla gelir. NAV'da bulunmayan alanları sorgudan çıkarmanız gerekebilir.

## Değişen tablolar

| Konu | NAV | Business Central |
|---|---|---|
| Fiyat ve iskonto | `Sales Price`, `Sales Line Discount`, `Purchase Price`, `Purchase Line Discount` | [`Price List Header`](../moduller/07-fiyat.md#price-list-header) ve [`Price List Line`](../moduller/07-fiyat.md#price-list-line). Yeni yapı açılana kadar eski tablolar kullanılır |
| Barkod ve çapraz referans | `Item Cross Reference` | [`Item Reference`](../moduller/08-stok.md#item-reference) |
| Müşteri şablonu | `Customer Template` | [`Customer Templ.`](../moduller/02-musteri.md#customer-templ) |
| Satıcı, stok ve çalışan şablonu | Yapılandırma şablonları (`Config. Template Header`) | [`Vendor Templ.`](../moduller/03-satici.md#vendor-templ), [`Item Templ.`](../moduller/08-stok.md#item-templ), [`Employee Templ.`](../moduller/14-insan-kaynaklari.md#employee-templ) |
| E-posta | `SMTP Mail Setup` | [`Email Outbox`](../moduller/21-sistem.md#email-outbox), [`Sent Email`](../moduller/21-sistem.md#sent-email), [`Email Scenario`](../moduller/21-sistem.md#email-scenario) |
| Numara serileri | `No. Series` ana uygulamada | [`No. Series`](../moduller/20-genel.md#no-series) Business Foundation uygulamasında; SQL adındaki numara farklıdır |
| Boyutlar (NAV 2009 ve öncesi) | `Ledger Entry Dimension`, `Document Dimension` | NAV 2013'ten beri [`Dimension Set Entry`](../moduller/01-finans.md#dimension-set-entry) |

## Aynı kalan ama genişleyen tablolar

- **`G/L Entry`:** Yapısı aynıdır. `VAT Reporting Date`, indirilemeyen KDV tutarları, kaynak para birimi tutarları ve `Last Modified DateTime` gibi alanlar eklendi. Boyutlar `Dimension Set ID` ile okunur.
- **`Contact` ve `Contact Business Relation`:** Müşteri ile ilgili kişi arasındaki bağ yine `Contact Business Relation` tablosundadır. `Link to Table` alanına çalışan (4) eklendi. `Contact` kartındaki `Contact Business Relation` alanı ilişkinin türünü doğrudan gösterir.
- **`Customer` ve `Vendor`:** E-belge, gizlilik (`Privacy Blocked`) ve birden çok muhasebe grubu alanları eklendi.
- **`Job`:** Tablo adları aynı, ekranda adı Project oldu.
- **Hareket tabloları:** Seri ve lotun yanına paket numarası (`Package No.`) geldi.
- **Bütün tablolar:** `$systemId`, oluşturma ve değişiklik zamanı sütunları eklendi.

## Sorguyu NAV'dan taşırken

1. Tablo adının sonuna uygulama numarasını ekleyin.
2. Eklenmiş (50000 ve üstü numaralı) alanların yerini bulun: 15-22'de eklentinin tablosu, 23-28'de `$ext`, 29'da ana tablo.
3. `Item Cross Reference` ve fiyat tablolarını yenileriyle değiştirin.
4. Sonucu programın kendi raporuyla karşılaştırın.
