# Kendi Sisteminizle Doğrulama

[← Ana sayfa](../README.md)

Rehber Business Central 29.3 kaynak kodundan çıkarıldı. Sizdeki sürüm farklıysa bazı alanlar eksik veya fazla olabilir. Kendi veritabanınızla karşılaştırmak için:

1. [semayi-listele.sql](semayi-listele.sql) sorgusunda `CRONUS` yerine şirket adınızı yazın ve SQL Server Management Studio'da çalıştırın.
2. Sonucu başlıklarıyla CSV olarak kaydedin.
3. Python 3.9 veya üstü yüklüyse karşılaştırın:

```
python dogrulama/karsilastir.py sema.csv
```

Araç NAV ve Business Central adlarını tanır, `$ext` tablosundaki alanları ana tabloya ekler. Sizde olmayan tablo ve alanları, farklı uzunluk ve anahtarları `fark-raporu.md` dosyasına yazar. FlowField ve FlowFilter alanlarını saymaz. Adları doğrular, açıklamaların doğruluğunu göstermez.

## Bulut sürümü kullanıyorsanız

- **Tek alan için:** Ekranda `Ctrl+Alt+F1` (sayfa incelemesi) tablo adını, numarasını ve alanları gösterir.
- **Bütün tablolar için:** Yönetim merkezinden alınan BACPAC dosyasını kendi SQL Server'ınıza yükleyip sorguyu orada çalıştırın.

> Sorgu kayıt içeriği okumaz ama şirket adınız ve size özel alan adları çıktıda görünür. CSV'yi herkese açık paylaşmadan önce gözden geçirin.
