# Business Central Tablo Rehberi

Microsoft Dynamics 365 Business Central (eski adıyla Navision, NAV) için modüllere ayrılmış Türkçe başvuru kaynağı. 675 tablo ve 17.674 alan; numaraları, anahtarları, tipleri, açıklamaları ve ilişkileriyle burada.

> **Not:** Açıklamalar yapay zekâ yardımıyla hazırlanmıştır. Bu proje Microsoft'un resmî dokümanı değildir ve hata içerebilir. Tablolar sürüme ve yüklü eklentilere göre değişir; kullanmadan önce kendi sisteminizde kontrol edin.

**[Tablo, alan veya hazır sorgu arayın](https://denizcankelle.github.io/dynamics.bc.tablo.rehberi/)** (telefonda da çalışır). Şirket adınızı yazınca tablo adları ve sorgular ona göre oluşur.

## Hangi sürüm?

Yapı Business Central 29.3 kaynak kodundan alındı. NAV ve eski Business Central sürümlerinde ana tabloların adları ve numaraları büyük ölçüde aynıdır, SQL'deki tablo adı farklıdır: [NAV'dan Business Central'a neler değişti?](bc/nav-farklari.md)

SQL sorguları kendi sunucunuzdaki (on-premises) kurulum içindir. Bulut sürümünde veritabanına doğrudan bağlanılamaz: [API ve OData](bc/tablolar.md#bulut-saas-sürümünde-veriye-erişim).

## Modüller

| Modül | Tablo sayısı |
|---|---|
| [Finans ve Genel Muhasebe](moduller/01-finans.md) | 51 |
| [Müşteri ve Alacaklar](moduller/02-musteri.md) | 25 |
| [Satıcı ve Borçlar](moduller/03-satici.md) | 10 |
| [Banka ve Ödeme](moduller/04-banka-odeme.md) | 24 |
| [Satış](moduller/05-satis.md) | 20 |
| [Satınalma](moduller/06-satinalma.md) | 20 |
| [Fiyat ve İskonto](moduller/07-fiyat.md) | 12 |
| [Stok](moduller/08-stok.md) | 72 |
| [Depo Yönetimi](moduller/09-depo.md) | 49 |
| [Üretim ve Montaj](moduller/10-uretim.md) | 42 |
| [Planlama ve Rezervasyon](moduller/11-planlama.md) | 13 |
| [Proje ve Kaynak](moduller/12-proje-kaynak.md) | 35 |
| [Duran Varlık](moduller/13-duran-varlik.md) | 27 |
| [İnsan Kaynakları](moduller/14-insan-kaynaklari.md) | 24 |
| [Servis](moduller/15-servis.md) | 48 |
| [CRM ve İlişki Yönetimi](moduller/16-crm.md) | 42 |
| [KDV ve Vergi](moduller/17-kdv-vergi.md) | 23 |
| [Maliyet Muhasebesi ve Nakit Akışı](moduller/18-maliyet-nakit.md) | 20 |
| [Şirketler Arası İşlemler ve Konsolidasyon](moduller/19-sirketler-arasi.md) | 22 |
| [Genel Tanımlar ve Kurulum](moduller/20-genel.md) | 35 |
| [Sistem, Onay ve Entegrasyon](moduller/21-sistem.md) | 54 |
| [Elektronik Belge](moduller/22-e-belge.md) | 7 |

Ana tablolar bütün alanlarıyla yer alır. 27 kurulum ve sistem tablosunda öne çıkan alanlar listelenir; bu tabloların sayfasında toplam alan sayısı yazar.

## Diğer dosyalar

- [Bütün tabloların listesi](https://denizcankelle.github.io/dynamics.bc.tablo.rehberi/tablolar.html): her tablo için ayrı sayfa
- [Hızlı başlangıç: en çok kullanılan tablolar, SQL adları ve kod listeleri](bc/tablolar.md)
- [NAV'dan Business Central'a neler değişti?](bc/nav-farklari.md)
- [Hazır raporlar](bc/raporlar/README.md): yaşlandırma, açık kalemler, mizan, stok, açık siparişler, aylık satış, en çok satanlar, hareketsiz stok, KDV, boyut raporu
- [Tablo ilişki şeması](bc/iliski-semasi.md)
- [Sık yapılan hatalar](bc/sik-yapilan-hatalar.md): FlowField, işaretler, boş tarih, birim, para birimi
- [Kendi sisteminizle doğrulama](dogrulama/README.md)
- [Sürüm ve değişiklikler](DEGISIKLIKLER.md)

Diğer programların rehberleri, ortak arama ve tablo karşılıkları: [ERP Tablo Rehberi](https://denizcankelle.github.io/erp.tablo.rehberi/)

## Okuma notları

- Tablo ve alan adları programdaki adlardır. SQL'de `.`, `/`, `%`, `'` gibi karakterler `_` olur: `No.` yerine `No_`. Her tablonun SQL adı kendi sayfasında yazar.
- **"FlowField, SQL'de yok"** yazan alan ekranda görünür ama hesaplanır, SQL'de sütunu yoktur. "Kaynağı" hesaplandığı tablodur. **FlowFilter** alanları yalnızca süzgeçtir.
- Enum ve Option alanları SQL'de sayıdır; anlamları açıklamada parantez içinde veya [kod listelerinde](bc/tablolar.md#kod-listeleri) yazar.
- "Yerel para birimi" kaynakta `LCY`, "ek raporlama para birimi" `ACY` olarak geçer. Yalnızca "Tutar" yazan alan çoğunlukla belgenin para birimindedir.
- "Temel birim" stok kartındaki ana ölçü birimidir, kaynakta `(Base)` ile gösterilir.
- "Muhasebe grubu" `Posting Group`, "günlük" `Journal`, "alacak dekontu" `Credit Memo` (iade faturası), "lokasyon" `Location` (depo) karşılığıdır.
- Tablo adındaki "Archive" arşivlenen, "Posted" veya "Registered" kaydedilmiş belgeyi gösterir.
- Ülkeye özel tablo ve alanlar, iş ortağı eklentileri ve geçici (Temporary) tablolar rehberde yoktur.
- Örnek sorgular yalnızca okuma yapar.

## Kaynaklar

- [microsoft/BCApps](https://github.com/microsoft/BCApps), MIT: `releases/29.x` dalı (`d5194e5c`). Tablo ve alan adları, numaralar, tipler, birincil anahtarlar, ilişkiler, FlowField kaynakları ve seçenek değerleri buradan bir betikle çıkarıldı. Türkçe açıklamalar bu rehber için yazıldı, kaynaktan açıklama metni alınmadı.
- SQL adları, `$ext` tablosu, veri tipleri ve bulut erişimi için [Microsoft Learn](https://learn.microsoft.com/dynamics365/business-central/) ve genel web araması.

## Katkı

Eksik veya hatalı bir açıklama görürseniz [düzeltme formunu](https://github.com/denizcankelle/dynamics.bc.tablo.rehberi/issues/new?template=aciklama-duzeltme.yml) doldurun ya da Pull Request açın. Gerçek şirket verisi, şifre veya bağlantı bilgisi paylaşmayın; Microsoft dokümanından metin kopyalamayın. Modül sayfalarını veya raporları değiştirdikten sonra `python arac/veri_uret.py`, `python arac/sayfa_uret.py` ve `python arac/denetle.py` komutlarını sırayla çalıştırın; aynı denetim GitHub'da da kendiliğinden yapılır. Değişikliği [DEGISIKLIKLER.md](DEGISIKLIKLER.md) dosyasına yazın.

## Lisans

[Apache 2.0](LICENSE). Bildirimler [NOTICE](NOTICE) dosyasındadır.

Microsoft, Dynamics 365, Business Central ve Dynamics NAV, Microsoft Corporation'ın markalarıdır. Bu proje Microsoft ile bağlantılı değildir.
